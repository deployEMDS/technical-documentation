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
| Owner | Rosen (Sofia's Pilot) |
| Reviewer | Wilhelm (Fraunhofer) |
| Owner (on-premise, TML) | Antero Fernandes (TML) |
| Deployment model assessed | CaaS / IONOS-managed deployment; on-premise (TML) |
| Target environment | IONOS-managed Kubernetes pilot for the Sofia exchange |
| EDC version / release | Eclipse EDC 0.10.0; connector build `9916cc5` |
| Connector deployment reference | `deployEMDS-k8s-deployment`, branch `prepare-prod`, commit `846e5f1d7a388e664fe9e4942e553021752d63c6` |
| On-premise environment | TML production namespaces `deployemds-provider` and `deployemds-consumer` (Kubernetes managed with Rancher); `emds-edc-connector` control plane build `2428e79`; `emds-edc-connector-ui` build `15b794c`; `deployEMDS-k8s-deployment` branch `main`, commit `841b96e`; tested on 2026-12-17 (UTC) against the EMEL connector, with a reference run on 2026-12-15 |
| Assessment evidence | [`images/evidence-manifest.md`](./images/evidence-manifest.md) |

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

![Provider assigns a named access policy to a connector-side contract definition](./images/figure-12-provider-access-policy.jpg)

![ODRL data-space identifier constraint in the connector offer](./images/figure-13-odrl-data-space-constraint.jpg)

This demonstrates both claim verification and usage policy rules. It does not demonstrate a TM Forum-style or otherwise complete Service Agreement object in the negotiated exchange, and the D2.6 text explicitly notes that a matched catalog record and attributable permit or deny result are still needed for full runtime confirmation.

The proposed assessment is Moderate Proof with a measured score of `2`: one category is demonstrated through presented claims and the second through ODRL policy rules. Service Agreement coverage remains open.

#### Deployment model assessed

| Deployment model | Status | Evidence | Consolidated assessment |
| --- | --- | --- | --- |
| CaaS / IONOS-managed deployment | Assessed | [`D2.6 Chapter 2/3 evidence`](./images/evidence-manifest.md) | The managed pilot contains connector-side policy configuration and a separate membership-filtering experiment. |
| On-premise deployment | Assessed | [On-premise results (TML)](#on-premise-results-tml) | Claim verification and usage policy rules are used in the negotiation, with an accepted and a refused case. Service agreements were not demonstrated. |

#### On-premise results (TML)

**On-premise assessment: Successful for Moderate Proof (two of the three categories).**

**1. Claim verification: demonstrated with an external connector (EMEL).** In a negotiation between the TML consumer (`did:web:tml-emds.tmlmobilidade.pt`) and the provider connector of EMEL (`did:web:31.70.100.130`), run on 2026-12-17, each DSP message was authenticated and the sender's credentials were verified before the receiving connector processed it. The receiver obtains a token from its security token service and queries the sender's presentation endpoint (`POST .../api/presentation/v1/participants/{did}/presentations/query`). Both directions were observed in the OpenTelemetry trace of the TML consumer connector (negotiation `e72e2efa-da3e-4d0f-9e4b-3554d214f491`, finalized):

| Time (UTC) | DSP message that triggered it | Connector verifying | Credential source queried |
| --- | --- | --- | --- |
| 17:18:08.755 | `negotiations/request` | EMEL | TML presentation endpoint |
| 17:18:09.873 | `negotiations/{id}/agreement` | TML | EMEL presentation endpoint |
| 17:18:10.824 | `negotiations/{id}/agreement/verification` | EMEL | TML presentation endpoint |
| 17:18:11.837 | `negotiations/{id}/events` | TML | EMEL presentation endpoint |

The participants hold a `DataspaceParticipantCredential` (dataspace `proto-EMDS`). The negotiation was only finalized after the credentials were accepted on both sides.

**2. Usage policy rules: demonstrated between two TML connectors.** The offers published by the EMEL connector (5 datasets) have no constraints (empty permission, prohibition and obligation lists), so no usage rule was evaluated in the negotiation with EMEL, and policies cannot be created on the EMEL connector from TML. The accepted and the refused case were therefore demonstrated with the TML provider (`did:web:provider-emds.tmlmobilidade.pt`) on 2026-12-15. Two contract policies with the same rule, differing only in the value, were published for a test asset, and the TML consumer negotiated each one. The rule compares the claim `DataspaceParticipantCredential.dataspaceId` with a value (`odrl:eq`):

| Rule value (`dataspaceId`) | Claim presented by the consumer | Negotiation states | Result |
| --- | --- | --- | --- |
| `proto-EMDS` | `proto-EMDS` | `INITIAL` → `REQUESTED` → `VERIFYING` → `FINALIZED` | Agreement finalized |
| `outro-dataspace` | `proto-EMDS` | `TERMINATED` | Refused by the provider |

For the second case the provider returned a DSP error: `Contract offer is not valid: Policy in scope contract.negotiation not fulfilled`. The refusal therefore comes from the policy rule evaluated against the claim presented in the negotiation. The test policies and contract definitions were deleted after the test.

**3. Service agreements: not demonstrated.** The existing `result_edc_vc.md` of this test records that Service Agreements (TM Forum Agreement) are not supported by the EDC architecture. No Service Agreement object was used in the negotiation.

#### Measured results

| **Criteria** | Measured KPI | Evidence | Notes |
| --- | ---: | --- | --- |
| **No Proof:** The solution does not demonstrate any of the specified assets or parameters. | Not selected | [`D2.6 policy evidence`](./images/evidence-manifest.md) | Claim and policy evidence is present. |
| **Limited Proof:** The solution demonstrates only one specified asset or parameter. | Not selected | [`Figure 13`](./images/figure-13-odrl-data-space-constraint.jpg) | Both claim verification and ODRL policy evidence are available. |
| **Moderate Proof:** The solution demonstrates two specified assets or parameters. | 2 | [`Figures 12-13`](./images/evidence-manifest.md) | Claim-based membership filtering and ODRL usage/access policy rules are demonstrated. |
| **Extensive Proof:** The solution demonstrates all three parameters with limitations. | Not selected | [`D2.6 Chapter 3`](./images/evidence-manifest.md) | Service Agreement coverage is not evidenced. |
| **Comprehensive Proof:** The solution fully demonstrates all three parameters in a flexible negotiation process. | Not selected | [`D2.6 Chapter 3`](./images/evidence-manifest.md) | No complete Service Agreement negotiation is shown. |

**Functional suitability quality metric: 2**
**Overall score: 2**
**On-premise (TML) result: 2**


#### Notes

This result introduces a protoEMDS Final Stack perspective for the existing test `4.2.1.3` under the KPI1 area **Sharing agreement**.

This result is part of the integration phase assessment of the current EMDS final technical infrastructure. It is not a repetition of the historical Phase 1 / Phase 2 stack-comparison campaign.

The result distinguishes demonstrated policy and claim behavior from the remaining Service Agreement requirement. A later evidence submission can raise the score if it proves a complete, flexible Service Agreement negotiation.

The on-premise deployment was assessed by TML on 2026-12-17 against the EMEL connector, with a reference run on 2026-12-15 (see On-premise results (TML)). No tokens, keys or credentials are included.

On-premise (TML) limitations: claim verification was observed against one external connector (EMEL, 2026-12-17). The EMEL offers have no usage constraints, so the accepted and refused policy cases were demonstrated between the two TML connectors (2026-12-15) and not with EMEL. Service Agreements are not supported by the EDC architecture and were not demonstrated.
