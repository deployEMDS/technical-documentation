## [4.2.1.3] Sharing agreement: Negotiation - Negotiating sharing agreement

### Stack: protoEMDS Final Stack (EDC-based)

### Statement of assessment

#### Environment

This section identifies the technical context in which the protoEMDS Final Stack assessment is performed.

| Field | Value |
| --- | --- |
| Assessment context | Integration phase assessment of the EMDS final technical infrastructure |
| Result perspective | `protoemds_final_stack` |
| Stack under assessment | protoEMDS Final Stack (EDC-based) |
| KPI1 area | Sharing agreement |
| Existing test ID | `4.2.1.3` |
| Level | Technical |
| ISO/IEC 25010 mapping | Functional suitability |
| Owner (tentative) | Xavier (Eurocat) |
| Reviewer | TBD |
| Deployment model assessed | CaaS / IONOS-managed deployment |
| Target environment | IONOS-managed Kubernetes pilot for the Sofia exchange |
| EDC version / release | Eclipse EDC 0.10.0; connector build `9916cc5` |
| Connector deployment reference | `deployEMDS-k8s-deployment`, branch `prepare-prod`, commit `846e5f1d7a388e664fe9e4942e553021752d63c6` |
| Assessment evidence | [`resources-protoemds_final_stack/evidence-manifest.md`](./resources-protoemds_final_stack/evidence-manifest.md) |

The assessment uses evidence from Chapter 3 and the membership-filtering experiment in Chapter 2 of `D2.6_v0.19_DRAFT.docx`. The historical stack-specific result files remain separate from this integration assessment.

#### Tested quality metric and method

This result reuses the existing stack-agnostic test definition in `test.md` and adds a protoEMDS Final Stack integration-assessment perspective.

The quality metric is Functional Suitability. The measured outcome is whether the negotiation and contract-definition flow uses claim verification, usage policy rules, or service agreements.

#### Test-specific assessment scope

Prove that the negotiation can use:
- Claim verification
- Usage policy rules
- Service Agreements

The larger the coverage across these three categories, the higher the rank.

#### Expected Output

The assessment evaluates whether the EDC contract and negotiation configuration demonstrates claim verification, usage policy rules, and service agreements.

### Results

#### Assessment

**Assessment: Successful for Moderate Proof.**

The provider can assign an access policy to a connector-side contract definition. Figure 12 shows this configuration for the Sofia pilot. Figure 13 shows an ODRL constraint based on `DataspaceParticipantCredential.dataspaceId`.

In a separate Sofia policy exercise, the provider configured a nonmatching data-space identifier. The pilot text records that the connector evaluates the configured constraint and presented claims for the relevant catalog, negotiation, or transfer request. A separate two-connector membership-filtering experiment returned the offer for the requester whose membership claim satisfied the opposing condition.

![Provider assigns a named access policy to a connector-side contract definition](./resources-protoemds_final_stack/figure-12-provider-access-policy.jpg)

![ODRL data-space identifier constraint in the connector offer](./resources-protoemds_final_stack/figure-13-odrl-data-space-constraint.jpg)

This demonstrates both claim verification and usage policy rules. It does not demonstrate a TM Forum-style or otherwise complete Service Agreement object in the negotiated exchange, and the D2.6 text explicitly notes that a matched catalog record and attributable permit or deny result are still needed for full runtime confirmation.

The proposed assessment is Moderate Proof with a measured score of `2`: one category is demonstrated through presented claims and the second through ODRL policy rules. Service Agreement coverage remains open.

#### Deployment model assessed

| Deployment model | Status | Evidence | Consolidated assessment |
| --- | --- | --- | --- |
| CaaS / IONOS-managed deployment | Assessed | [`D2.6 Chapter 2/3 evidence`](./resources-protoemds_final_stack/evidence-manifest.md) | The managed pilot contains connector-side policy configuration and a separate membership-filtering experiment. |
| On-premise deployment | Not assessed | N/A | No participant-operated or locally managed evidence is used for this score. |

#### Measured results

| **Criteria** | Measured KPI | Evidence | Notes |
| --- | ---: | --- | --- |
| **No Proof:** The solution does not demonstrate any of the specified assets or parameters. | Not selected | [`D2.6 policy evidence`](./resources-protoemds_final_stack/evidence-manifest.md) | Claim and policy evidence is present. |
| **Limited Proof:** The solution demonstrates only one specified asset or parameter. | Not selected | [`Figure 13`](./resources-protoemds_final_stack/figure-13-odrl-data-space-constraint.jpg) | Both claim verification and ODRL policy evidence are available. |
| **Moderate Proof:** The solution demonstrates two specified assets or parameters. | 2 | [`Figures 12-13`](./resources-protoemds_final_stack/evidence-manifest.md) | Claim-based membership filtering and ODRL usage/access policy rules are demonstrated. |
| **Extensive Proof:** The solution demonstrates all three parameters with limitations. | Not selected | [`D2.6 Chapter 3`](./resources-protoemds_final_stack/evidence-manifest.md) | Service Agreement coverage is not evidenced. |
| **Comprehensive Proof:** The solution fully demonstrates all three parameters in a flexible negotiation process. | Not selected | [`D2.6 Chapter 3`](./resources-protoemds_final_stack/evidence-manifest.md) | No complete Service Agreement negotiation is shown. |

**Functional suitability quality metric: 2**

#### Notes

This result introduces a protoEMDS Final Stack perspective for the existing test `4.2.1.3` under the KPI1 area **Sharing agreement**.

This result is part of the integration phase assessment of the current EMDS final technical infrastructure. It is not a repetition of the historical Phase 1 / Phase 2 stack-comparison campaign.

The result distinguishes demonstrated policy and claim behavior from the remaining Service Agreement requirement. A later evidence submission can raise the score if it proves a complete, flexible Service Agreement negotiation.

