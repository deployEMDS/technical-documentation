## [2.2.2.1] Data product publication: Publication - Deploy/config usage control functions

### Stack: protoEMDS Final Stack (EDC-based)

### Statement of assessment

#### Environment

This section identifies the technical context in which the protoEMDS Final Stack assessment is performed.

| Field | Value |
| --- | --- |
| Assessment context | Integration phase assessment of the EMDS final technical infrastructure |
| Result perspective | `protoemds_final_stack` |
| Stack under assessment | protoEMDS Final Stack (EDC-based) |
| KPI1 area | Policy management |
| Existing test ID | [2.2.2.1](test.md) |
| Level | Technical |
| ISO/IEC 25010 mapping | Security, Maintainability |
| Owner (tentative) | Daniel Ortega - Eurecat |
| Reviewer | Sílvia - NTT Data |
| Deployment model assessed |  On-premise and managed with Docker Compose |
| Target environment | On-premise |
| EDC version / release | EDC 0.10.0. |
| Connector deployment reference | Customized bundle based on EDC 0.10.0. Management API v3 and v3.1alpha were exercised. |
| Assessment evidence | [Passing run log](evidence/20261211T111308Z-policy-publication-7a2d16ef-ac62-426a-adaa-0556c8812cd6/run.log) |

The assessment is completed using the deployment model for which evidence is available. The CaaS deployment model was not assessed.

#### Tested quality metric and method

This result reuses the existing stack-agnostic test definition in `test.md` and adds a protoEMDS Final Stack integration-assessment perspective.

It does not replace the historical stack-specific result files, such as `result_edc_vc.md` or `result_fiware.md`.

The quality metric, expected output and comparative criteria remain those defined by the original test. This result file should only capture the evidence and assessment outcome for the selected protoEMDS Final Stack deployment.

#### Test-specific assessment scope

Assess the completeness of the administrative interface (either API or GUI) so that it covers the most needed use cases for the deployment of usage policies: 

1. Upload a new policy
2. Assign a policy to a sharing agreement
3. Delete a policy
4. Re-use an uploaded policy
5. Persist uploaded policies.
6. (Optional) Bind a policy with a custom enforcement function

#### Expected Output

See `test.md` for the complete expected output and comparative criteria for this test.

### Results

#### Assessment

All five required administrative actions passed. The optional evaluator-binding check also passed. In this assessment, assigning a policy to a “sharing agreement” means creating an EDC **contract definition** with the policy ID in `contractPolicyId`. The definition also needs an access policy ID and an asset selector. A negotiated contract agreement is a separate resource created later by negotiation. The harness uses synthetic asset IDs so its definitions cannot match existing datasets. [Historical EDC method](result_edc_vc.md) · [Contract definition request](evidence/20261211T111308Z-policy-publication-7a2d16ef-ac62-426a-adaa-0556c8812cd6/definition-a.request.json)

The upload creates three policies: an access policy for both definitions, a usage policy that requires `ajBarcelona eq "true"`, and an unreferenced policy reserved for the deletion check. The optional check refers to the deployed `AjBarcelonaCredentialEvaluationFunction` through the `ajBarcelona` operand. Validation confirms a known binding and the plan shows the function selected for contract negotiation. This is an administrative check of how a policy refers to an existing evaluator. It does not execute negotiation or test accept and deny decisions. [Usage policy request](evidence/20261211T111308Z-policy-publication-7a2d16ef-ac62-426a-adaa-0556c8812cd6/usage.request.json) · [Validation result](evidence/20261211T111308Z-policy-publication-7a2d16ef-ac62-426a-adaa-0556c8812cd6/07-validate-usage.response.json) · [Evaluation plan](evidence/20261211T111308Z-policy-publication-7a2d16ef-ac62-426a-adaa-0556c8812cd6/08-plan-known-function.response.json)

The persistence check restarts only `provider-controlplane`. The snapshots verify the same container ID, a new process start time, and healthy status after the restart. All three policies were read back with the same definition IDs, creation timestamps and policy contents. EDC generates a fresh nested `policy["@id"]` when serializing each ODRL Set. The first run compared that field and stopped after a false mismatch. The passing run excludes only that generated field and retains the original API responses in the evidence. 

See these files:
- [Before restart](evidence/20261211T111308Z-policy-publication-7a2d16ef-ac62-426a-adaa-0556c8812cd6/provider-before-restart.txt) 
- [After restart](evidence/20261211T111308Z-policy-publication-7a2d16ef-ac62-426a-adaa-0556c8812cd6/provider-after-restart.txt)
- [Usage response before](evidence/20261211T111308Z-policy-publication-7a2d16ef-ac62-426a-adaa-0556c8812cd6/05-usage-before-restart.response.json)
- [Usage response after](evidence/20261211T111308Z-policy-publication-7a2d16ef-ac62-426a-adaa-0556c8812cd6/14-usage-after-restart.response.json) 
- [Initial run log](evidence/20261211T111308Z-policy-publication-7a2d16ef-ac62-426a-adaa-0556c8812cd6/run.log) 

#### Deployment model assessed

| Deployment model | Status | Evidence | Consolidated assessment |
| --- | --- | --- | --- |
| CaaS / IONOS-managed deployment | `Not assessed` | `Not assessed` | `Not assessed`. |
| On-premise deployment | `Assessed` | [Evidence](evidence/20261211T065629Z-policy-assessment-c576397c-0c5e-4896-b68c-85485157225d) - See [Test definition](run.sh), logs, JSON output files  | All five required administrative actions passed. The optional evaluator-binding check also passed.|

#### Measured results

| **Assessment** | **Functional Completeness** | **Functional Correctness** | **Functional Appropriateness** | **Explanation** |
| --- | --- | --- | --- | --- |
| Upload a new policy | 4 | 4 | 4 | One POST per policy. The readback confirmed each definition ID and the usage constraint. [Usage readback](evidence/20261211T111308Z-policy-publication-7a2d16ef-ac62-426a-adaa-0556c8812cd6/05-usage-before-restart.response.json) |
| Assign a usage policy | 4 | 4 | 3 | One POST creates the definition, but the author needs both policy IDs. The GET confirmed the saved usage and access references. [Definition A](evidence/20261211T111308Z-policy-publication-7a2d16ef-ac62-426a-adaa-0556c8812cd6/11-read-definition-a.response.json) |
| Reuse an uploaded policy | 4 | 4 | 3 | A second definition references the same IDs and a different selector. The same two-reference requirement applies as for assignment. [Definition B](evidence/20261211T111308Z-policy-publication-7a2d16ef-ac62-426a-adaa-0556c8812cd6/12-read-definition-b.response.json) |
| Persist uploaded policies | 4 | 4 | 4 | Persistence is automatic with the normal upload on this deployment. The restart and readback are verification steps. All three policies survived. [Persistence transcript](evidence/20261211T111308Z-policy-publication-7a2d16ef-ac62-426a-adaa-0556c8812cd6/run.log) |
| Delete a policy | 4 | 4 | 4 | One DELETE removed the unreferenced policy. The readback returned HTTP 404. [Deletion response](evidence/20261211T111308Z-policy-publication-7a2d16ef-ac62-426a-adaa-0556c8812cd6/17-confirm-deletion.response.json) |
| **Overall** | **4.00** | **4.00** | **3.60** | Equal weight per required action |
| Bind a deployed custom function (optional) | 4 | 4 | 3 | The upload activates the binding through the operand. The author must know the registered term and the scope used for the diagnostic. [Evaluation plan](evidence/20261211T111308Z-policy-publication-7a2d16ef-ac62-426a-adaa-0556c8812cd6/08-plan-known-function.response.json) |

**Functional Suitability Quality Metric Score: 3.8667/4**  
Computed from `(4.00 + 4.00 + 3.60) / 3`. The optional action is reported separately.


### Reproduce the test

From the repository root, with the local provider running:

```bash
bash tests/test_2_2_2_1/run.sh --restart-provider
```

The flag makes the brief provider restart explicit. The test uses Docker, curl, jq and uuidgen. It reads the local provider configuration and prints a fresh evidence directory. `run.log` records HTTP statuses, assertion results and the restart. The numbered response files contain the API bodies, and the request files contain the fixture JSON. The API key is used in the request header and omitted from the evidence. An unexpected response produces a `FAIL` entry, triggers a cleanup attempt and exits nonzero. The expected 404 responses prove deletion.

The final run passed 25 HTTP assertions, seven response-content assertions, three persistence comparisons and the restart identity check. It verified that all five disposable records were removed. The historical EDC and FIWARE assessments describe their respective deployments.

#### Notes

This result introduces an **protoEMDS Final Stack** perspective for the existing test `2.2.2.1` under the KPI1 area **Policy management**.

This result should not be interpreted as part of the original Phase 1 / Phase 2 stack-comparison campaign. It is intended as an integration phase assessment of the current EMDS final technical infrastructure.

The assessment should be completed using consolidated technical evidence, such as endpoint responses, logs, screenshots, Postman/curl executions, GitHub issues, pull requests, repository references, deployment status or confirmation from the relevant component owner.

This result file was generated from the local `test.md` and, where available, the local `result_edc_vc.md` structure. EDC+VC-specific evidence, values and scores were intentionally not reused.


