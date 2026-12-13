#!/usr/bin/env bash
# Live policy publication assessment for the local Docker Compose provider.
# Stop on unhandled errors (-e), unset variables (-u), or a failed pipeline
# component (pipefail). Give only the current user access to new evidence files.
set -euo pipefail
umask 077

# The full run briefly interrupts the provider Management and DSP endpoints.
# Require an explicit restart flag. A second argument may set the evidence path.
if [[ ${1:-} != --restart-provider || $# -gt 2 ]]; then
    printf 'Usage: bash %s --restart-provider [new-evidence-directory]\n' "$0" >&2
    exit 2
fi

# Locate the provider .env relative to run.sh, regardless of where it was called.
# The : expansions require nonempty settings, and the regex checks the port's form.
test_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
source "$test_dir/../../bundle/provider/.env"
: "${PROVIDER_API_AUTH_KEY:?Missing provider Management API key}"
: "${PROVIDER_CONTROLPLANE_MANAGEMENT_PORT:?Missing provider Management API port}"
[[ $PROVIDER_CONTROLPLANE_MANAGEMENT_PORT =~ ^[0-9]+$ ]]

# v3 routes manage definitions. JSON-LD uses EDC terms for those definitions
# and ODRL terms for the permissions and constraints inside them.
container=provider-controlplane
port=$PROVIDER_CONTROLPLANE_MANAGEMENT_PORT
api_url="http://127.0.0.1:$port/api/management"
namespace=https://w3id.org/edc/v0.0.1/ns/
odrl=http://www.w3.org/ns/odrl/2/
policy_route=v3/policydefinitions
definition_route=v3/contractdefinitions

# Prefix every fixture with a fresh UUID so repeat runs use distinct records.
run_id="policy-publication-$(uuidgen | tr '[:upper:]' '[:lower:]')"
access_id="$run_id-access"
usage_id="$run_id-usage"
delete_id="$run_id-delete"
first_id="$run_id-definition-a"
second_id="$run_id-definition-b"

# Default to a UTC-timestamped directory. The first mkdir creates parents.
# The second requires a fresh directory, protecting evidence from previous runs.
# After cd, all relative request, response and log paths go into this run's folder.
evidence_dir=${2:-"$test_dir/evidence/$(date -u +%Y%m%dT%H%M%SZ)-$run_id"}
mkdir -p "$(dirname "$evidence_dir")"
mkdir "$evidence_dir"
cd "$evidence_dir"
printf 'Evidence directory: %s\n' "$PWD"

# tee -a echoes each message and appends it to the transcript. A failure exits
# nonzero so a caller can distinguish a failed test from a successful run.
log() { printf '%s\n' "$*" | tee -a run.log; }
fail() { log "FAIL $*"; exit 1; }

# Call the local API directly, bypassing proxy settings. curl writes the body
# to the requested file and prints only the HTTP code for the caller to capture.
# shift removes the named arguments, leaving extra curl flags in "$@". For a
# POST, --data-binary @file.json tells curl to send the bytes from that file.
http() {
    local method=$1 route=$2 output=$3
    shift 3
    curl --noproxy '*' --silent --show-error --connect-timeout 4 --max-time 10 \
        --request "$method" --header "X-Api-Key: $PROVIDER_API_AUTH_KEY" \
        --header 'Content-Type: application/json' --output "$output" \
        --write-out '%{http_code}' "$@" "$api_url/$route"
}

# Keep the body even on an unexpected status. A connection error and an HTTP
# mismatch are distinct failures. An expected 404 is a successful test step.
request() {
    local label=$1 method=$2 route=$3 expected=$4 status
    shift 4
    status=$(http "$method" "$route" "$label.response.json" "$@") || fail "$label: transport error ($status)"
    [[ $status == "$expected" ]] || fail "$label: HTTP $status, expected $expected"
    log "PASS $label $method /$route: HTTP $status"
}

# Check properties of a saved response, beyond the status checked by request().
# jq -e fails on false, null or no result. The JSON file retains the evidence,
# and /dev/null discards the assertion's output while preserving its exit code.
check() {
    local label=$1 predicate=$2
    shift 2
    jq -e "$@" "$predicate" "$label.response.json" >/dev/null || fail "$label: response content assertion"
    log "PASS $label: response content assertion"
}

# Limit Docker inspection output to the container ID, process start time and
# health status used in the persistence check.
container_state() {
    docker inspect --format '{{.Id}} {{.State.StartedAt}} {{.State.Health.Status}}' "$container"
}

# Confirm the container targeted by the restart publishes the tested API.
# docker port saves the mapped addresses. grep checks for the expected host
# port at the end of a line. Require a healthy provider before creating fixtures.
log "Run $run_id at $(date -u +%Y-%m-%dT%H:%M:%SZ) against $api_url"
docker port "$container" "$port/tcp" > provider-ports.txt || fail 'cannot find the provider Management API port mapping'
grep -Eq ":$port\$" provider-ports.txt || fail 'provider port does not match the test endpoint'
initial_state=$(container_state) || fail 'cannot inspect the provider Control Plane'
[[ $initial_state == *' healthy' ]] || fail 'provider Control Plane is not healthy before test'

# The EXIT trap reads the original exit status from $?. On failure, it attempts
# to remove only this run's IDs. Definitions go first to release policy references.
# It discards cleanup bodies and logs statuses, even when the API is unreachable.
cleanup_on_failure() {
    local result=$? item status
    if [[ $result == 0 ]]; then return; fi
    for item in "$definition_route/$first_id" "$definition_route/$second_id" \
        "$policy_route/$usage_id" "$policy_route/$access_id" "$policy_route/$delete_id"; do
        status=$(http DELETE "$item" /dev/null) || status=unreachable
        log "CLEANUP DELETE /$item: $status"
    done
}
trap cleanup_on_failure EXIT

# jq -n builds JSON from scratch, and --arg passes shell values as JSON strings.
# The ODRL Set permits the use action. With an operand, add an equality constraint
# such as ajBarcelona eq "true". With an empty operand, leave use unconditional.
policy() {
    jq -n --arg ns "$namespace" --arg odrl "$odrl" --arg id "$1" --arg operand "$2" --arg value "$3" '
        {"@context":{"@vocab":$ns, odrl:$odrl}, "@id":$id, "@type":"PolicyDefinition",
         policy:{"@type":"odrl:Set", "odrl:permission":[{"odrl:action":{"@id":"odrl:use"}}]}}
        | if $operand == "" then . else .policy."odrl:permission"[0]."odrl:constraint" = {
            "odrl:leftOperand":{"@id":$operand}, "odrl:operator":{"@id":"odrl:eq"}, "odrl:rightOperand":$value
          } end'
}

# A contract definition references the access policy for visibility and the
# contract policy for usage terms. Its criterion selects assets by exact ID.
definition() {
    jq -n --arg ns "$namespace" --arg id "$1" --arg access "$access_id" \
        --arg usage "$usage_id" --arg selector "$2" '
        {"@context":{"@vocab":$ns}, "@id":$id, "@type":"ContractDefinition",
         accessPolicyId:$access, contractPolicyId:$usage,
         assetsSelector:[{"@type":"Criterion", operandLeft:($ns + "id"), operator:"=", operandRight:$selector}]}'
}

# Save the exact request bodies to disk with >. Use two distinct synthetic asset
# selectors so the fixtures cannot match existing assets. The spare policy has
# no contract references, which lets the deletion step exercise one direct DELETE.
# The plan payload names the negotiation scope in which to inspect the binding.
policy "$access_id" '' '' > access.request.json
policy "$usage_id" ajBarcelona true > usage.request.json
policy "$delete_id" '' '' > delete.request.json
definition "$first_id" "$run_id-asset-a" > definition-a.request.json
definition "$second_id" "$run_id-asset-b" > definition-b.request.json
jq -n --arg ns "$namespace" '{"@context":{"@vocab":$ns}, "@type":"PolicyEvaluationPlanRequest", policyScope:"contract.negotiation"}' > plan.request.json

# For the required upload action, POST creates each policy. GET reads the record
# by ID and gives persistence a baseline. The usage reply also has to contain
# ajBarcelona and its string value "true".
request 01-upload-access POST "$policy_route" 200 --data-binary @access.request.json
request 02-upload-usage POST "$policy_route" 200 --data-binary @usage.request.json
request 03-upload-delete-fixture POST "$policy_route" 200 --data-binary @delete.request.json
request 04-access-before-restart GET "$policy_route/$access_id" 200
request 05-usage-before-restart GET "$policy_route/$usage_id" 200
request 06-delete-fixture-before-restart GET "$policy_route/$delete_id" 200
check 04-access-before-restart '."@id" == $id' --arg id "$access_id"
check 05-usage-before-restart '."@id" == $id and ([.. | strings] | index("ajBarcelona") != null and index("true") != null)' --arg id "$usage_id"
check 06-delete-fixture-before-restart '."@id" == $id' --arg id "$delete_id"

# For the optional binding action, name the deployed evaluator's operand.
# validate checks for a usable binding, so assert isValid as well as HTTP 200.
# evaluationplan checks that the Barcelona evaluator is selected and unfiltered
# for negotiation. A plan describes the binding without executing a negotiation.
request 07-validate-usage POST "v3.1alpha/policydefinitions/$usage_id/validate" 200
check 07-validate-usage '.isValid == true and (.errors | length == 0)'
request 08-plan-known-function POST "v3.1alpha/policydefinitions/$usage_id/evaluationplan" 200 --data-binary @plan.request.json
check 08-plan-known-function '[.. | objects | select(.isFiltered == false) | .functionName? | strings] | any(contains("AjBarcelonaCredentialEvaluationFunction"))'

# For assignment and reuse, POST A assigns the uploaded usage policy
# as contractPolicyId. POST B reuses it and the same access policy with another
# asset selector. Both GETs verify the definition ID, references and selector.
request 09-assign-policy POST "$definition_route" 200 --data-binary @definition-a.request.json
request 10-reuse-policy POST "$definition_route" 200 --data-binary @definition-b.request.json
request 11-read-definition-a GET "$definition_route/$first_id" 200
request 12-read-definition-b GET "$definition_route/$second_id" 200
definition_matches='."@id" == $id and .accessPolicyId == $access and .contractPolicyId == $usage and ([.assetsSelector | .. | strings] | index($asset) != null)'
check 11-read-definition-a "$definition_matches" --arg id "$first_id" --arg access "$access_id" --arg usage "$usage_id" --arg asset "$run_id-asset-a"
check 12-read-definition-b "$definition_matches" --arg id "$second_id" --arg access "$access_id" --arg usage "$usage_id" --arg asset "$run_id-asset-b"

# To test persistence, read splits the Docker snapshot into the
# ID, start time and health fields. docker restart targets only the Control Plane,
# with 15 seconds for graceful shutdown. The database and volumes stay in place.
# Poll Docker health at one-second intervals, up to 45 attempts. A stable container
# ID and a new process start time prove the intended restart before any API reads.
container_state > provider-before-restart.txt || fail 'cannot capture provider state before restart'
read -r before_id before_started before_health < provider-before-restart.txt
[[ $before_health == healthy ]] || fail 'provider became unhealthy before restart'
log "Restart $container (started $before_started)"
docker restart --time 15 "$container" > provider-restart.txt || fail 'provider restart command failed'
for attempt in {1..45}; do
    container_state > provider-after-restart.txt || fail 'cannot inspect restarted provider'
    read -r after_id after_started after_health < provider-after-restart.txt
    if [[ $after_health == healthy ]]; then break; fi
    sleep 1
done
[[ $after_health == healthy ]] || fail 'provider did not become healthy after restart'
[[ $before_id == "$after_id" && $before_started != "$after_started" ]] || fail 'container identity or restart timestamp did not match expectations'
log "PASS same provider container restarted and healthy (started $after_started)"

# Read all three policies from storage again. No upload is repeated after restart.
request 13-access-after-restart GET "$policy_route/$access_id" 200
request 14-usage-after-restart GET "$policy_route/$usage_id" 200
request 15-delete-fixture-after-restart GET "$policy_route/$delete_id" 200
same_policy() {
    # --slurpfile loads each reply into an array. Compare both arrays after
    # removing only the fresh nested @id of the ODRL Set that EDC generates on
    # serialization. The comparison still covers the definition @id, createdAt
    # and every policy rule. The original, unmodified replies stay in evidence.
    jq -en --slurpfile before "$1.response.json" --slurpfile after "$2.response.json" \
        '($before | map(del(.policy["@id"]))) == ($after | map(del(.policy["@id"])))' >/dev/null \
        || fail "$2: stored policy differs from $1 after restart"
    log "PASS $2: stored policy matches $1 before restart (excluding generated ODRL ID)"
}
same_policy 04-access-before-restart 13-access-after-restart
same_policy 05-usage-before-restart 14-usage-after-restart
same_policy 06-delete-fixture-before-restart 15-delete-fixture-after-restart

# For the required deletion action, DELETE returns 204 with no body. A GET for
# the same ID must then return 404, proving the policy is gone.
request 16-delete-unused-policy DELETE "$policy_route/$delete_id" 204
request 17-confirm-deletion GET "$policy_route/$delete_id" 404

# Remove the remaining fixtures in dependency order. These cleanup calls are
# separate from the scored deletion. Expected 404s verify that cleanup worked.
request 18-cleanup-definition-a DELETE "$definition_route/$first_id" 204
request 19-cleanup-definition-b DELETE "$definition_route/$second_id" 204
request 20-cleanup-usage-policy DELETE "$policy_route/$usage_id" 204
request 21-cleanup-access-policy DELETE "$policy_route/$access_id" 204
request 22-confirm-definition-a-gone GET "$definition_route/$first_id" 404
request 23-confirm-definition-b-gone GET "$definition_route/$second_id" 404
request 24-confirm-usage-policy-gone GET "$policy_route/$usage_id" 404
request 25-confirm-access-policy-gone GET "$policy_route/$access_id" 404
log 'PASS policy publication assessment, including optional binding and restart persistence'
