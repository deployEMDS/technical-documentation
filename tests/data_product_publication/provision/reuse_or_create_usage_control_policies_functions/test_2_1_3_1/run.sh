#!/usr/bin/env bash
# Live assessment of the provider's policy administration API for test 2.1.3.1.
# In this test, a sharing agreement means an editable EDC contract definition.
# The eight assessment actions are numbered below in test.md order, even when
# the requests run in a different order to satisfy dependencies.

# Stop on unhandled errors (-e), unset variables (-u), or a failed pipeline
# component (pipefail). Restrict new evidence files and directories to this user.
set -euo pipefail
umask 077

# Locate the script independently of the caller's working directory. Load the
# local provider settings, require both API values with `:`, and check the port.
test_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
source "$test_dir/../../bundle/provider/.env"
: "${PROVIDER_API_AUTH_KEY:?Missing provider Management API key}"
: "${PROVIDER_CONTROLPLANE_MANAGEMENT_PORT:?Missing provider Management API port}"
[[ $PROVIDER_CONTROLPLANE_MANAGEMENT_PORT =~ ^[0-9]+$ ]]

# JSON-LD uses EDC terms for the API resources and ODRL terms for policy rules.
# Prefix every test object with a fresh UUID so repeat runs use distinct records.
namespace=https://w3id.org/edc/v0.0.1/ns/
odrl=http://www.w3.org/ns/odrl/2/
api_url="http://127.0.0.1:$PROVIDER_CONTROLPLANE_MANAGEMENT_PORT/api/management"
run_id="policy-assessment-$(uuidgen | tr '[:upper:]' '[:lower:]')"

# The first argument can override the default UTC-timestamped evidence path.
# Create any parents with `mkdir -p`, then require a fresh directory so an old
# run's evidence cannot be overwritten. Later file paths are relative to it.
evidence_dir=${1:-"$test_dir/evidence/$(date -u +%Y%m%dT%H%M%SZ)-$run_id"}
mkdir -p "$(dirname "$evidence_dir")"
mkdir "$evidence_dir"
cd "$evidence_dir"
printf 'Evidence directory: %s\n' "$PWD"

access_id="$run_id-access"
usage_id="$run_id-usage"
unknown_id="$run_id-unknown"
first_id="$run_id-contract-a"
second_id="$run_id-contract-b"
policy_route=v3/policydefinitions
contract_route=v3/contractdefinitions

# Send a request directly to localhost with the provider's API key. `shift 3`
# leaves any extra curl arguments in "$@", such as --data-binary @file.json.
# curl saves only the response body to the evidence file and prints the HTTP
# status separately. HTTP errors are left for request() to classify.
http() {
    local method=$1 route=$2 output=$3
    shift 3
    curl --noproxy '*' --silent --show-error --connect-timeout 4 --max-time 10 \
        --request "$method" --header "X-Api-Key: $PROVIDER_API_AUTH_KEY" \
        --header 'Content-Type: application/json' --output "$output" \
        --write-out '%{http_code}' "$@" "$api_url/$route"
}

# `tee -a` shows each message and appends it to the transcript.
log() { printf '%s\n' "$*" | tee -a run.log; }

# Name each response after the test step. Treat a network failure separately
# from an HTTP status mismatch. Expected 409 and 404 responses count as passes.
request() {
    local label=$1 method=$2 route=$3 expected=$4 status
    shift 4
    if ! status=$(http "$method" "$route" "$label.response.json" "$@"); then
        log "FAIL $label $method /$route: transport error ($status)"
        exit 1
    fi
    if [[ $status != "$expected" ]]; then
        log "FAIL $label $method /$route: HTTP $status, expected $expected"
        exit 1
    fi
    log "PASS $label $method /$route: HTTP $status"
}

# Check selected JSON fields in a response already saved by request(). jq -e
# turns false, null or a missing result into failure. Silence the jq output
# because the response file and the PASS/FAIL line are the retained evidence.
check() {
    local label=$1 predicate=$2
    shift 2
    if ! jq -e "$@" "$predicate" "$label.response.json" >/dev/null; then
        log "FAIL $label: response content assertion"
        exit 1
    fi
    log "PASS $label: response content assertion"
}

# On failure, the EXIT trap tries to remove this run's fixtures. Delete contract
# definitions before their policies to clear references. The success path does
# those deletions explicitly as part of the assessment and verifies them.
cleanup_on_failure() {
    local result=$? item status
    if [[ $result == 0 ]]; then return; fi
    for item in "$contract_route/$first_id" "$contract_route/$second_id" \
        "$policy_route/$usage_id" "$policy_route/$access_id" "$policy_route/$unknown_id"; do
        status=$(http DELETE "$item" /dev/null) || status=unreachable
        log "CLEANUP DELETE /$item: $status"
    done
}
trap cleanup_on_failure EXIT

# `jq -n` builds JSON without input. `--arg` inserts shell values as JSON strings.
# All fixtures allow the ODRL action `use`. An empty operand leaves the permission
# unconditional. Otherwise add an equality constraint with a named left operand
# and a literal right operand, such as `purpose` eq `research`.
policy() {
    jq -n --arg ns "$namespace" --arg odrl "$odrl" --arg id "$1" --arg operand "$2" --arg value "$3" '
        {"@context":{"@vocab":$ns, odrl:$odrl}, "@id":$id, "@type":"PolicyDefinition",
          policy:{"@type":"odrl:Set", "odrl:permission":[{"odrl:action":{"@id":"odrl:use"}}]}}
        | if $operand == "" then . else .policy."odrl:permission"[0]."odrl:constraint" = {
            "odrl:leftOperand":{"@id":$operand}, "odrl:operator":{"@id":"odrl:eq"}, "odrl:rightOperand":$value
          } end'
}

# The access policy controls offer visibility and the contract policy provides the
# usage terms. The asset selector matches a synthetic asset ID. The script never
# creates those assets, so the definitions do not publish any real datasets.
definition() {
    jq -n --arg ns "$namespace" --arg id "$1" --arg access "$access_id" \
        --arg usage "$usage_id" --arg selector "$2" '
        {"@context":{"@vocab":$ns}, "@id":$id, "@type":"ContractDefinition",
         accessPolicyId:$access, contractPolicyId:$usage,
         assetsSelector:[{"@type":"Criterion", operandLeft:($ns + "id"), operator:"=", operandRight:$selector}]}'
}

# Write the exact request bodies to disk before sending them. The updated policy
# keeps its ID and changes only the right operand from `research` to `innovation`.
# Definition A's update keeps both policy IDs and changes only the asset selector.
# Definition B points to the same usage policy to exercise reuse and deletion.
# The unknown operand is unique to this run. The plan asks which registered
# evaluator would handle the known rule in the contract negotiation scope.
log "Run $run_id at $(date -u +%Y-%m-%dT%H:%M:%SZ) against $api_url"
policy "$access_id" '' '' > access.request.json
policy "$usage_id" purpose research > usage.request.json
policy "$usage_id" purpose innovation > usage-update.request.json
policy "$unknown_id" "urn:edc-assessment:$run_id:unregistered" research > unknown.request.json
definition "$first_id" "$run_id-asset-a" > contract-a.request.json
definition "$first_id" "$run_id-asset-a-updated" > contract-a-update.request.json
definition "$second_id" "$run_id-asset-b" > contract-b.request.json
jq -n --arg ns "$namespace" '{"@context":{"@vocab":$ns}, "@type":"PolicyEvaluationPlanRequest", policyScope:"contract.negotiation"}' > plan.request.json

# Action 1. Create a test access policy as setup, then create the usage policy.
# Only 02 performs the scored creation. 03 reads the saved ID and research value.
request 01-create-access POST "$policy_route" 200 --data-binary @access.request.json
request 02-create-usage POST "$policy_route" 200 --data-binary @usage.request.json
request 03-read-usage GET "$policy_route/$usage_id" 200
check 03-read-usage '."@id" == $id and ([.. | strings] | index("research") != null)' --arg id "$usage_id"

# Action 2. Assign by reference in one POST. 05 verifies both policy IDs.
request 04-assign POST "$contract_route" 200 --data-binary @contract-a.request.json
request 05-read-assignment GET "$contract_route/$first_id" 200
check 05-read-assignment '.accessPolicyId == $access and .contractPolicyId == $usage' --arg access "$access_id" --arg usage "$usage_id"

# Action 5. PUT the definition to the collection with its original ID in the
# body. 204 means success with no response body. 07 checks the changed selector
# and confirms the same definition still references the usage policy.
request 06-update-definition PUT "$contract_route" 204 --data-binary @contract-a-update.request.json
request 07-read-updated-definition GET "$contract_route/$first_id" 200
check 07-read-updated-definition '."@id" == $id and .contractPolicyId == $usage and ([.assetsSelector | .. | strings] | index($selector) != null)' \
    --arg id "$first_id" --arg usage "$usage_id" --arg selector "$run_id-asset-a-updated"

# Action 6. PUT the policy at its ID. Definition A still references that ID.
# 09 checks the stored terms changed. For real assets, future offers read the
# current policy by ID. Finalized agreements hold their own policy. This fixture
# exercises the admin update without negotiating an agreement or transferring data.
request 08-update-usage PUT "$policy_route/$usage_id" 204 --data-binary @usage-update.request.json
request 09-read-updated-usage GET "$policy_route/$usage_id" 200
check 09-read-updated-usage '."@id" == $id and ([.. | strings] | index("innovation") != null and index("research") == null)' --arg id "$usage_id"

# Actions 7 and 8. The plan for the known operand names the already-deployed
# PurposeEvaluationFunction. This proves a binding, without executing it. The
# function checks EQ and the shape of the right-hand value. It has no evidence
# of the consumer's actual purpose. The unknown operand can be stored, but
# validation reports it as invalid even though the diagnostic call returns 200.
# The missing binding and function require code and deployment, so both actions
# earn partial credit rather than a full API pass.
request 10-plan-known-rule POST "v3.1alpha/policydefinitions/$usage_id/evaluationplan" 200 --data-binary @plan.request.json
check 10-plan-known-rule '[.. | objects | select(.isFiltered == false) | .functionName? | strings] | any(contains("PurposeEvaluationFunction"))'
request 11-upload-unknown-rule POST "$policy_route" 200 --data-binary @unknown.request.json
request 12-validate-unknown-rule POST "v3.1alpha/policydefinitions/$unknown_id/validate" 200
check 12-validate-unknown-rule '.isValid == false and (.errors | tostring | contains($operand))' --arg operand "urn:edc-assessment:$run_id:unregistered"

# Reuse the usage policy in definition B. The two references set up the conflict
# case. The expected 409 proves that the API protects an in-use policy.
request 13-reuse POST "$contract_route" 200 --data-binary @contract-b.request.json
request 14-read-reuse GET "$contract_route/$second_id" 200
check 14-read-reuse '.contractPolicyId == $usage' --arg usage "$usage_id"
request 15-delete-in-use DELETE "$policy_route/$usage_id" 409
check 15-delete-in-use 'tostring | contains("referenced by at least one contract definition")'

# Action 3. Delete a contract definition with one DELETE and check that it is gone.
request 16-delete-definition-a DELETE "$contract_route/$first_id" 204
request 17-read-deleted-definition GET "$contract_route/$first_id" 404

# Action 4. Requests 16, 18 and 19 are the three DELETE calls needed for a
# policy with two references. Verification GETs and the deliberate conflict
# probe do not count toward the action. An unused policy takes only one DELETE.
request 18-delete-definition-b DELETE "$contract_route/$second_id" 204
request 19-delete-usage DELETE "$policy_route/$usage_id" 204
request 20-read-deleted-usage GET "$policy_route/$usage_id" 404
request 21-delete-unused-policy DELETE "$policy_route/$unknown_id" 204
request 22-read-deleted-unused-policy GET "$policy_route/$unknown_id" 404

# Remove the access-policy fixture and verify the last two objects are gone.
request 23-delete-access-fixture DELETE "$policy_route/$access_id" 204
request 24-read-deleted-definition-b GET "$contract_route/$second_id" 404
request 25-read-deleted-access-fixture GET "$policy_route/$access_id" 404
log 'PASS all HTTP and response assertions. See the assessment report for capability scores.'
