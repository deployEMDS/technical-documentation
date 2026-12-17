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
| Owner | Rosen (Sofia's Pilot) |
| Reviewer | Wilhelm (Fraunhofer) |
| Owner (on-premise, TML) | Antero Fernandes (TML) |
| Deployment model assessed | CaaS / IONOS-managed deployment; on-premise (TML) |
| Target environment | IONOS-managed Kubernetes pilot for the Sofia exchange |
| EDC version / release | Eclipse EDC 0.10.0; connector build `9916cc5` |
| Connector deployment reference | `deployEMDS-k8s-deployment`, branch `prepare-prod`, commit `846e5f1d7a388e664fe9e4942e553021752d63c6` |
| On-premise environment | TML production namespaces `deployemds-provider` and `deployemds-consumer` (Kubernetes managed with Rancher); `emds-edc-connector` control plane build `2428e79`; `emds-edc-connector-ui` build `15b794c`; `deployEMDS-k8s-deployment` branch `main`, commit `841b96e`; tested on 2026-12-17 (UTC) against the EMEL connector, with a reference run on 2026-12-15 |
| Assessment evidence | [`images/evidence-manifest.md`](./images/evidence-manifest.md) |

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

![GATE Institute requests an HTTP push under the negotiated agreement](./images/figure-14-http-push-request.jpg)

![Consumer-side transfer history records the pedestrian network transfer as completed](./images/figure-15-consumer-transfer-history.jpg)

![The receiving environment displays the delivered GeoJSON FeatureCollection](./images/figure-16-received-geojson.jpg)

![Jaeger trace for the GATE Institute contract-negotiation exchange](./images/figure-17-jaeger-negotiation-trace.jpg)

The evidence demonstrates a completed negotiation and exchange chain. The proposed assessment is Full Coverage: the agreement, transfer request, completed transfer state, receiving-side payload, and negotiation trace are all present. The trace does not independently enumerate every state-machine transition for every possible negative path.

#### Deployment model assessed

| Deployment model | Status | Evidence | Consolidated assessment |
| --- | --- | --- | --- |
| CaaS / IONOS-managed deployment | Assessed | [`D2.6 Chapter 3 and Figures 14-17`](./images/evidence-manifest.md) | The Sofia exchange used the IONOS-managed Kubernetes environment and reached agreement, transfer completion, and independent payload receipt. |
| On-premise deployment | Assessed | [On-premise results (TML)](#on-premise-results-tml) | The negotiation with the EMEL connector went through all states and finished with the agreement finalized on the TML consumer connector. The test was run against an external connector (EMEL). |

#### On-premise results (TML)

**On-premise assessment: Successful.**

The test was run against an external connector: the provider connector of EMEL (`did:web:31.70.100.130`), a different organization. The TML consumer connector (`did:web:tml-emds.tmlmobilidade.pt`) fetched the EMEL catalog and requested a contract for the dataset `emel-leve-evcharging`, using the offer published by EMEL. The negotiation was run on 2026-12-17.

States observed on the TML consumer connector (Management API, polled during the negotiation):

| Time (UTC) | Consumer negotiation state |
| --- | --- |
| 17:18:08.587 | `REQUESTING` |
| 17:18:09.055 | `REQUESTED` |
| 17:18:10.036 | `AGREED` |
| 17:18:10.756 | `VERIFYING` |
| 17:18:10.990 | `VERIFIED` |
| 17:18:11.940 | `FINALIZED` |

The negotiation took about 3.5 seconds. The sequence is the DSP negotiation state machine: `REQUESTED` → `AGREED` → `VERIFYING` → `VERIFIED` → `FINALIZED`.

DSP messages exchanged between the two control planes (from the OpenTelemetry trace of the TML consumer connector):

| Time (UTC) | From → To | DSP endpoint |
| --- | --- | --- |
| 17:18:08.663 | TML consumer → EMEL provider | `POST /api/dsp/negotiations/request` |
| 17:18:09.785 | EMEL provider → TML consumer | `POST /api/dsp/negotiations/{id}/agreement` |
| 17:18:10.735 | TML consumer → EMEL provider | `POST /api/dsp/negotiations/{id}/agreement/verification` |
| 17:18:11.822 | EMEL provider → TML consumer | `POST /api/dsp/negotiations/{id}/events` |

| Item | Value |
| --- | --- |
| Counterparty (provider) | `did:web:31.70.100.130` (EMEL) |
| Dataset | `emel-leve-evcharging` |
| Consumer negotiation ID | `e72e2efa-da3e-4d0f-9e4b-3554d214f491` |
| Provider negotiation ID (in the DSP URL) | `9f890927-f1d7-46b8-b4c0-46a0c5f3d00c` |
| Contract agreement ID | `215309a1-f1bd-4484-aa80-6c4a85b30bef` |
| Contract signed (UTC) | 2026-12-17 17:18:09 |
| Final state (consumer) | `FINALIZED` |

The state of the negotiation record held by EMEL was not observed, because the EMEL Management API is not accessible from TML. The consumer received the final `events` message from EMEL, which is what moves the consumer to `FINALIZED`.

##### Reference: negotiation between the two TML connectors

The same state sequence was observed between the TML consumer and the TML provider connector (`did:web:provider-emds.tmlmobilidade.pt`), dataset `carris-metropolitana-stops`, on 2026-12-15, in about 2.5 seconds (`REQUESTED` 17:44:04.617, `AGREED` 17:44:05.614, `VERIFYING` 17:44:06.393, `VERIFIED` 17:44:06.587, `FINALIZED` 17:44:06.801). In that case the provider record was also checked and was `FINALIZED` (provider negotiation `15dbb01c-0a58-4bff-b170-148b3469f832`, agreement `0962f03d-8422-4928-a09f-8656a04bc2b5`).

#### Measured results

| **Criteria** | Measured KPI | Evidence | Notes |
| --- | ---: | --- | --- |
| **No Coverage:** The solution fails to implement any negotiation flow for the data sharing agreement. | Not selected | [`D2.6 Chapter 3`](./images/evidence-manifest.md) | The completed agreement and exchange contradict this level. |
| **Minimal Coverage:** The solution meets up to 25% of the technical requirements, with significant parts of the negotiation state machine missing. | Not selected | [`Figure 17`](./images/figure-17-jaeger-negotiation-trace.jpg) | The pilot evidence goes beyond a basic or partial negotiation. |
| **Partial Coverage:** The solution satisfies approximately 50% of the technical requirements, with several key elements missing or incomplete. | Not selected | [`Figures 14-17`](./images/evidence-manifest.md) | Agreement, transfer request, completion, payload receipt, and tracing are present. |
| **Significant Coverage:** The solution implements the negotiation flow well, with only minor elements or details needing refinement. | Not selected | [`Figures 14-17`](./images/evidence-manifest.md) | The evidence supports the highest level rather than only substantial coverage. |
| **Full Coverage:** The solution fully meets all technical requirements and implements the negotiation flow with all elements thoroughly addressed and tested. | 4 | [`Figures 14-17`](./images/evidence-manifest.md) | The negotiated agreement led to transfer completion and independent receiving-side payload evidence. |

**Functional suitability quality metric: 4**
**Overall score: 4**
**On-premise (TML) result: 4**


#### Notes

This result introduces a protoEMDS Final Stack perspective for the existing test `4.2.1.1` under the KPI1 area **Sharing agreement**.

This result is part of the integration phase assessment of the current EMDS final technical infrastructure. It is not a repetition of the historical Phase 1 / Phase 2 stack-comparison campaign.

The `4.2.1.6` TLS and negotiation evidence is referenced only as platform context and is not used to score the state-machine criterion for this test.

The screenshot names are sanitized from the embedded D2.6 Chapter 3 evidence and contain no repository secrets or bearer tokens.

The on-premise deployment was assessed by TML on 2026-12-17 against the EMEL connector, with a reference run on 2026-12-15 (see On-premise results (TML)). No tokens, keys or credentials are included.

Limitations of the on-premise run:


- The on-premise run (TML) was made against one external connector (EMEL) and one dataset (`emel-leve-evcharging`), on 2026-12-17. A reference run between the two TML connectors was made on 2026-12-15.
- The state of the negotiation record held by EMEL could not be observed from TML (EMEL Management API not accessible); the consumer-side states and the DSP messages are documented.
- Only the successful path was exercised on-premise. Negative paths (refusal, `TERMINATED`) were not exercised in this test; a refused negotiation is shown in test 4.2.1.3.
- The data transfer under the negotiated agreement was not part of the on-premise run for this test; the transfer evidence in this file is the CaaS (Sofia) evidence.
