## [4.2.1.1] Sharing agreement: Negotiation - Negotiating sharing agreement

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
| Existing test ID | `4.2.1.1` |
| Level | Technical |
| ISO/IEC 25010 mapping | Functional suitability, Compatibility |
| Owner (tentative) | Xavier (Eurocat) |
| Reviewer | TBD |
| Deployment model assessed | CaaS / IONOS-managed deployment |
| Target environment | IONOS-managed Kubernetes pilot for the Sofia exchange |
| EDC version / release | Eclipse EDC 0.10.0; connector build `9916cc5` |
| Connector deployment reference | `deployEMDS-k8s-deployment`, branch `prepare-prod`, commit `846e5f1d7a388e664fe9e4942e553021752d63c6` |
| Assessment evidence | [`resources-protoemds_final_stack/evidence-manifest.md`](./resources-protoemds_final_stack/evidence-manifest.md) |

The assessment uses evidence from the Sofia end-to-end pilot described in Chapter 3 of `D2.6_v0.19_DRAFT.docx`. The historical stack-specific result files remain separate from this integration assessment.

#### Tested quality metric and method

This result reuses the existing stack-agnostic test definition in `test.md` and adds a protoEMDS Final Stack integration-assessment perspective.

The quality metric is Functional Suitability. The measured outcome is whether two connectors negotiate a sharing agreement and exercise a defined exchange state machine through agreement, transfer, and receipt.

#### Test-specific assessment scope

Test completeness: Two connectors can negotiate a data sharing agreement and complete the exchange under that agreement.

#### Expected Output

The test aims to demonstrate agreement negotiation between two EDC connectors, transfer under the negotiated agreement, and independent evidence of payload receipt.

### Results

#### Assessment

**Assessment: Successful.**

In the Sofia pilot, GATE Institute resolved the discovered offer to the provider connector and both Control Planes used DSP to negotiate an agreement. GATE then started an HTTP push under that agreement, and the provider Data Plane used the supplied destination to deliver the payload.

The consumer transfer history records the pedestrian network transfer as completed. The independent receiving environment displays the delivered GeoJSON `FeatureCollection`. The Jaeger trace follows the GATE Control Plane negotiation request across the Control Plane, Identity Hub, and token-service interactions.

![GATE Institute requests an HTTP push under the negotiated agreement](./resources-protoemds_final_stack/figure-14-http-push-request.jpg)

![Consumer-side transfer history records the pedestrian network transfer as completed](./resources-protoemds_final_stack/figure-15-consumer-transfer-history.jpg)

![The receiving environment displays the delivered GeoJSON FeatureCollection](./resources-protoemds_final_stack/figure-16-received-geojson.jpg)

![Jaeger trace for the GATE Institute contract-negotiation exchange](./resources-protoemds_final_stack/figure-17-jaeger-negotiation-trace.jpg)

The evidence demonstrates a completed negotiation and exchange chain. The proposed assessment is Full Coverage: the agreement, transfer request, completed transfer state, receiving-side payload, and negotiation trace are all present. The trace does not independently enumerate every state-machine transition for every possible negative path.

#### Deployment model assessed

| Deployment model | Status | Evidence | Consolidated assessment |
| --- | --- | --- | --- |
| CaaS / IONOS-managed deployment | Assessed | [`D2.6 Chapter 3 and Figures 14-17`](./resources-protoemds_final_stack/evidence-manifest.md) | The Sofia exchange used the IONOS-managed Kubernetes environment and reached agreement, transfer completion, and independent payload receipt. |
| On-premise deployment | Not assessed | N/A | No participant-operated or locally managed result is used for this score. |

#### Measured results

| **Criteria** | Measured KPI | Evidence | Notes |
| --- | ---: | --- | --- |
| **No Coverage:** The solution fails to implement any negotiation flow for the data sharing agreement. | Not selected | [`D2.6 Chapter 3`](./resources-protoemds_final_stack/evidence-manifest.md) | The completed agreement and exchange contradict this level. |
| **Minimal Coverage:** The solution meets up to 25% of the technical requirements, with significant parts of the negotiation state machine missing. | Not selected | [`Figure 17`](./resources-protoemds_final_stack/figure-17-jaeger-negotiation-trace.jpg) | The pilot evidence goes beyond a basic or partial negotiation. |
| **Partial Coverage:** The solution satisfies approximately 50% of the technical requirements, with several key elements missing or incomplete. | Not selected | [`Figures 14-17`](./resources-protoemds_final_stack/evidence-manifest.md) | Agreement, transfer request, completion, payload receipt, and tracing are present. |
| **Significant Coverage:** The solution implements the negotiation flow well, with only minor elements or details needing refinement. | Not selected | [`Figures 14-17`](./resources-protoemds_final_stack/evidence-manifest.md) | The evidence supports the highest level rather than only substantial coverage. |
| **Full Coverage:** The solution fully meets all technical requirements and implements the negotiation flow with all elements thoroughly addressed and tested. | 4 | [`Figures 14-17`](./resources-protoemds_final_stack/evidence-manifest.md) | The negotiated agreement led to transfer completion and independent receiving-side payload evidence. |

**Functional suitability quality metric: 4**

#### Notes

This result introduces a protoEMDS Final Stack perspective for the existing test `4.2.1.1` under the KPI1 area **Sharing agreement**.

This result is part of the integration phase assessment of the current EMDS final technical infrastructure. It is not a repetition of the historical Phase 1 / Phase 2 stack-comparison campaign.

The `4.2.1.6` TLS and negotiation evidence is referenced only as platform context and is not used to score the state-machine criterion for this test.

The screenshot names are sanitized from the embedded D2.6 Chapter 3 evidence and contain no repository secrets or bearer tokens.

