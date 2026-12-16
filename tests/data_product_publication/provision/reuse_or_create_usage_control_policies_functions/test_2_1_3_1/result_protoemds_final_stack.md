## [2.1.3.1] Data product publication: Provision - Reuse or create usage control policies / functions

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
| Existing test ID | [2.1.3.1](test.md)  |
| Level | Technical |
| ISO/IEC 25010 mapping | Security, Maintainability |
| Owner (tentative) | Daniel Ortega (Eurecat) |
| Reviewer | Wilhelm (Fraunhofer) |
| Deployment model assessed | On-premise and managed with Docker Compose |
| Target environment | On-premise |
| EDC version / release | EDC 0.10.0. |
| Connector deployment reference | Customized bundle based on EDC 0.10.0. Management API v3 and v3.1alpha were exercised. |
| Assessment evidence | [`evidence-manifest.md`](./images/evidence-manifest.md); [on-premise API evidence](evidence/20261211T065629Z-policy-assessment-c576397c-0c5e-4896-b68c-85485157225d); CaaS pilot UI screenshots |

The assessment is completed using the on-premise deployment model for which scored evidence is available. The CaaS UI observations provide supplementary policy-management evidence; they are not a separate scored CaaS assessment.


#### Tested quality metric and method

This result reuses the existing stack-agnostic test definition in `test.md` and adds a protoEMDS Final Stack integration-assessment perspective.

It does not replace the historical stack-specific result files, such as `result_edc_vc.md` or `result_fiware.md`.

The quality metric, expected output and comparative criteria remain those defined by the original test. This result file should only capture the evidence and assessment outcome for the selected protoEMDS Final Stack deployment.

#### Test-specific assessment scope

Assess how Usage Control Policies are deployed. Rank the result by API coverage and ease of use (i.e. avoiding multiple calls with parameter passing) by scoring the following actions

1. Create a new policy
2. Assign a usage policy to a sharing agreement
3. Delete a sharing agreement
4. Delete a usage policy
5. Update existing sharing agreement
6. Update existing usage policy
7. Extend the usage policy language
7. Create new policy enforcement functions

#### Expected Output

See `test.md` for the complete expected output and comparative criteria for this test.

### Results

#### Assessment

**Assessment: Successful with documented implementation limits.**

Six of the eight actions completed through the live Management API: create, assign, reuse, delete and update operations were exercised successfully for the policy lifecycle. Extending the language with a new constraint and implementing that constraint required runtime code. The API stored a policy containing an unregistered operand, then reported that it had no scope or function binding. The evaluation plan for the known `purpose` rule named the active `PurposeEvaluationFunction`. This demonstrates the distinction between uploading a policy and installing the code needed to evaluate it. [Known-rule plan](evidence/20261211T065629Z-policy-assessment-c576397c-0c5e-4896-b68c-85485157225d/10-plan-known-rule.response.json) · [Unregistered-rule validation](evidence/20261211T065629Z-policy-assessment-c576397c-0c5e-4896-b68c-85485157225d/12-validate-unknown-rule.response.json)

The CaaS pilot additionally shows the same policy-management capability in the connector UI. One observation shows a named access policy selected in a connector-side contract definition. Another shows the corresponding ODRL expression with the `DataspaceParticipantCredential.dataspaceId` operand and the `odrl:eq` operator.

![Ui2Connector assigns a named policy to a contract definition](./images/2.1.3.1-figure-12-policy-assignment.jpg)

![Connector offer displays an ODRL data-space identifier constraint](./images/2.1.3.1-figure-13-odrl-dataspace-constraint.jpg)

These figures demonstrate policy representation and assignment in the pilot UI. They do not independently prove the two actions that require implementation and deployment of new runtime policy code.

In this assessment, “sharing agreement” means the editable **contract definition**, following the historical EDC result. It references an access policy, a contract policy and an asset selector. A negotiated **contract agreement** is a separate resource with read and query operations in the Management API. This run covers provider-side policy administration.

#### Deployment model assessed

| Deployment model | Status | Evidence | Consolidated assessment |
| --- | --- | --- | --- |
| CaaS / IONOS-managed deployment | `Not assessed for score` | [`Pilot UI evidence`](./images/evidence-manifest.md) | Supplementary UI and policy-representation evidence; the scored test remains the on-premise Management API run. |
| On-premise deployment | `Assessed` | [Evidence](evidence/20261211T065629Z-policy-assessment-c576397c-0c5e-4896-b68c-85485157225d); [manifest](./images/evidence-manifest.md) | Six of the eight actions completed through the live Management API. |

#### Measured results

| Action | **Functional Completeness** | **Functional Correctness** | **Functional Appropriateness** | Explanation |
|----------------------------------------------|-----------------------------|----------------------------|--------------------------------|---------------------------------------------------------------|
| Create a policy | 4 | 4 | 4 | One POST. GET confirmed `purpose = research`. [Evidence](evidence/20261211T065629Z-policy-assessment-c576397c-0c5e-4896-b68c-85485157225d/03-read-usage.response.json) |
| Assign a usage policy to a sharing agreement | 4 | 4 | 4 | One POST with existing policy IDs. GET confirmed the saved contract policy reference. A second definition reused the same policy. [Assignment](evidence/20261211T065629Z-policy-assessment-c576397c-0c5e-4896-b68c-85485157225d/05-read-assignment.response.json) · [Reuse](evidence/20261211T065629Z-policy-assessment-c576397c-0c5e-4896-b68c-85485157225d/14-read-reuse.response.json) |
| Delete a sharing agreement | 4 | 4 | 4 | One DELETE returned 204. GET returned 404 for the same ID. [Evidence](evidence/20261211T065629Z-policy-assessment-c576397c-0c5e-4896-b68c-85485157225d/17-read-deleted-definition.response.json) |
| Delete a usage policy | 4 | 4 | 3 | The referenced policy returned 409. Two definition deletions plus one policy deletion completed the tested workflow. An unused policy took one DELETE and would score 4 for appropriateness. [Conflict](evidence/20261211T065629Z-policy-assessment-c576397c-0c5e-4896-b68c-85485157225d/15-delete-in-use.response.json) · [Evidence bundle](evidence/20261211T065629Z-policy-assessment-c576397c-0c5e-4896-b68c-85485157225d) |
| Update an existing sharing agreement | 4 | 4 | 4 | One PUT. GET confirmed that the same definition ID now had the changed asset selector. [Evidence](evidence/20261211T065629Z-policy-assessment-c576397c-0c5e-4896-b68c-85485157225d/07-read-updated-definition.response.json) |
| Update an existing usage policy | 4 | 4 | 4 | One PUT. GET confirmed `purpose = innovation` under the same ID and that the old value was gone. [Evidence](evidence/20261211T065629Z-policy-assessment-c576397c-0c5e-4896-b68c-85485157225d/09-read-updated-usage.response.json) |
| Extend the usage policy language | 1 | 1 | 1 | The API can store the new operand in a policy. Its meaning still needs a scope binding and a runtime implementation. [Evidence](evidence/20261211T065629Z-policy-assessment-c576397c-0c5e-4896-b68c-85485157225d/12-validate-unknown-rule.response.json) |
| Create new policy enforcement functions | 1 | 1 | 1 | The API can reference a deployed function through an operand and inspect its plan. Creating a function requires Java code and runtime deployment. [Plan](evidence/20261211T065629Z-policy-assessment-c576397c-0c5e-4896-b68c-85485157225d/10-plan-known-rule.response.json) |
| **Overall** | **3.25** | **3.25** | **3.125** | Equal weight per action |

**Functional Suitability Quality Metric Score: 3.2083/4**  

Computed from `(3.25 + 3.25 + 3.125) / 3`.

Following the historical result, a fully supported and verified action receives 4 for completeness and correctness. An action that combines API steps with manual implementation receives 1. Appropriateness uses the [test definition](test.md) call-count rubric. The counts cover calls required to perform each action from the stated prerequisites. Fixture setup, verification GETs and the deliberate 409 probe are evidence overhead. The rubric omits exactly four calls. No scored action in this run required four calls.

### Reproduce the test

From the repository root, with the local provider running, run:

```bash
bash tests/data_product_publication/provision/reuse_or_create_usage_control_policies_functions/test_2_1_3_1/run.sh
```

The script reads provider settings from `bundle/provider/.env` and uses `curl`, `jq` and `uuidgen`. Each run prints the path to its evidence directory. The numbered request and response JSON files contain the operation inputs, expected state and response bodies. A 204 response has an empty body. The deliberately expected 409 and 404 responses count as passes. An unexpected status or JSON assertion writes a `FAIL` entry, attempts cleanup and exits nonzero. Requests and evidence contain fixture data. The API key is used in the request header and omitted from the saved evidence.

The harness used unique IDs and selectors for nonexistent fixture assets. No existing offers or policies were altered, and the final GET checks confirmed that every fixture was removed. The historical EDC and FIWARE results remain reference material for different deployments.


#### Notes

The on-premise API responses are **Score input** for the measured `3.2083/4` result. The CaaS pilot screenshots are **Supplementary evidence** for policy representation and assignment. Negotiation-time claim and policy evaluation belongs to [test `4.2.1.3`](../../../../sharing_agreement/negotiation/negotiating_sharing_agreement/test_4_2_1_3/test.md), and runtime enforcement belongs to [test `5.2.1.1`](../../../../data_sharing/data_sharing_activities/enforce_usage_control/test_5_2_1_1/test.md).

This result introduces an **protoEMDS Final Stack** perspective for the existing test `2.1.3.1` under the KPI1 area **Policy management**.

This result should not be interpreted as part of the original Phase 1 / Phase 2 stack-comparison campaign. It is intended as an integration phase assessment of the current EMDS final technical infrastructure.

The assessment should be completed using consolidated technical evidence, such as endpoint responses, logs, screenshots, Postman/curl executions, GitHub issues, pull requests, repository references, deployment status or confirmation from the relevant component owner.

This result file was generated from the local `test.md` and, where available, the local `result_edc_vc.md` structure. EDC+VC-specific evidence, values and scores were intentionally not reused.


