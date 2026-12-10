## [4.2.1.7] Sharing agreement: Negotiation - Negotiating sharing agreement

### Stack: protoEMDS Final Stack (EDC-based)

### Statement of assessment

#### Environment

This section identifies the technical context in which the protoEMDS Final Stack assessment is performed.

| Field | Value |
| --- | --- |
| Assessment context | Integration phase assessment of the EMDS final technical infrastructure |
| Result perspective | `protoemds_final_stack` |
| Stack under assessment | protoEMDS Final Stack (EDC-based) |
| KPI1 area | Observability / logging |
| Existing test ID | `4.2.1.7` |
| Level | Technical |
| ISO/IEC 25010 mapping | Reliability, Maintainability |
| Owner (tentative) | Carlos (i2CAT) |
| Reviewer | Carlos |
| Deployment model assessed | CaaS / IONOS-managed Kubernetes |
| Target environment | IONOS-managed Kubernetes cluster, namespaces `edc` and `observability` |
| EDC version / release | Not independently verified for this assessment |
| Connector deployment reference | GATE consumer and Sofiaplan provider connectors |
| Assessment evidence | Consumer and provider negotiation logs and Jaeger UI screenshots in `evidence/` |

The assessment is completed using the deployment model for which evidence is available. The on-premise deployment model was not assessed.

#### Tested quality metric and method

This result reuses the existing stack-agnostic test definition in `test.md` and adds a protoEMDS Final Stack integration-assessment perspective.

It does not replace the historical stack-specific result files, such as `result_edc_vc.md` or `result_fiware.md`.

The quality metric, expected output and comparative criteria remain those defined by the original test. This result file should only capture the evidence and assessment outcome for the selected protoEMDS Final Stack deployment.

#### Test-specific assessment scope

Verify that the system outputs logs detailing the sharing agreement process. Rank higher if the logs provide business information under a standard format.

The assessment covers:
- Consumer initiation of a contract negotiation.
- Provider receipt and processing of the negotiation request.
- Agreement generation and exchange.
- Agreement verification.
- Negotiation finalization.
- Traceability of protocol interactions across consumer and provider connectors.

#### Expected Output

The system should generate logs detailing the sharing agreement negotiation process, including the relevant lifecycle states and protocol messages.

The logs should provide sufficient information to trace the negotiation across the consumer and provider. Standardized business-level information in the logs is considered an additional quality criterion.

### Results

#### Assessment

Pass.

The protoEMDS Final Stack provides detailed logging of the sharing agreement negotiation lifecycle on both the consumer and provider sides.

The collected connector logs show the negotiation state transitions and protocol messages. Jaeger provides complementary distributed tracing across six services, including the agreement exchange, verification and finalization stages.

The evidence demonstrates good end-to-end traceability. However, comprehensive standardized business-level logging is not fully demonstrated.

#### Deployment model assessed

| Deployment model | Status | Evidence | Consolidated assessment |
| --- | --- | --- | --- |
| CaaS / IONOS-managed deployment | Assessed | GATE consumer and Sofiaplan provider negotiation logs; Jaeger distributed trace and screenshots | Negotiation lifecycle is observable across both participants, with distributed traceability. |
| On-premise deployment | Not assessed | No on-premise evidence collected | Not assessed. |

#### Measured results

| **Criteria** | Measured KPI | Evidence | Notes |
| --- | ---: | --- | --- |
| **No Coverage:** The technical requirements are unmet. The solution provides no logging for the sharing agreement process, leaving it untraceable and unauditable. | Not selected | [Negotiation logs](./evidence/logs/), [Jaeger trace evidence](./evidence/screenshots/) | Both connectors provide negotiation lifecycle logs. |
| **Minimal Coverage:** Up to 25% of the technical requirements are met. Basic logging exists but lacks detail, making the process difficult to follow or troubleshoot. | Not selected | [Negotiation logs](./evidence/logs/), [Jaeger trace evidence](./evidence/screenshots/) | Detailed state transitions and protocol events are available on both connectors. |
| **Partial Coverage:** Around 50% of the technical requirements are met. The solution logs some aspects of the sharing agreement process, but gaps and inconsistencies remain. | Not selected | [Negotiation logs](./evidence/logs/), [Jaeger trace evidence](./evidence/screenshots/) | Evidence from both participants and distributed tracing demonstrates coverage beyond partial logging. |
| **Significant Coverage:** Approximately 80% of the technical requirements are met. The solution logs most aspects of the sharing agreement process, with good traceability, though minor gaps may exist. | **3** | [Negotiation logs](./evidence/logs/), [Jaeger trace evidence](./evidence/screenshots/) | Both connectors record the negotiation lifecycle through `FINALIZED`. Jaeger provides distributed tracing with 82 spans across 6 services. However, standardized business-level logging is not demonstrated. |
| **Full Coverage:** All technical requirements are fully met. The solution provides comprehensive, detailed, and standardized logging for the entire sharing agreement process, ensuring complete traceability and easy integration with other tools. | Not selected | [Negotiation logs](./evidence/logs/), [Jaeger trace evidence](./evidence/screenshots/) | Full coverage cannot be established because comprehensive standardized business-level logging has not been demonstrated. |

**Functional Suitability Quality Metric: 3**

**Negotiation identifiers**

| Participant | Role | Negotiation ID | Final state |
| --- | --- | --- | --- |
| GATE | Consumer | `fcfcc82d-0c44-4004-81b1-44a887563b00` | `FINALIZED` |
| Sofiaplan | Provider | `ec6dad6b-cad4-4ad7-a6f4-cb4f50022471` | `FINALIZED` |

The identifiers are participant-local IDs for the same negotiation exchange; they are not identical.

**Negotiation lifecycle**

| Participant | Role | Observed negotiation lifecycle |
| --- | --- | --- |
| GATE | Consumer | `INITIAL → REQUESTING → REQUESTED → AGREED → VERIFYING → VERIFIED → FINALIZED` |
| Sofiaplan | Provider | `REQUESTED → AGREEING → AGREED → VERIFIED → FINALIZING → FINALIZED` |

Both participants' logs record the negotiation progressing to `FINALIZED`. The consumer and provider logs expose complementary stages of the same negotiation exchange.

**Data transfer outcome**

The logs also demonstrate successful data transfer following the finalized sharing agreement.

| Participant | Transfer ID | Observed final state | Timestamp (UTC) |
| --- | --- | --- | --- |
| GATE (consumer) | `e8032920-10da-451e-a0aa-eb4ab0d86ca4` | COMPLETED | 8 December 2026, 13:48:35.521 |
| Sofiaplan (provider) | `8f9af154-6b5b-4143-968a-01c8786bb9ac` | DEPROVISIONED (after COMPLETED) | 8 December 2026, 13:48:36.520 |

Both participants recorded the transfer reaching `COMPLETED`. The provider subsequently recorded `DEPROVISIONED`, confirming completion of its post-transfer deprovisioning process.

**Jaeger distributed trace**

| Property | Observed value |
| --- | --- |
| Root operation | `gate-controlplane: POST /api/management/v3/contractnegotiations` |
| Trace identifier displayed in Jaeger | `19cedeb` |
| Start time | 8 December 2026, 15:48:03.475 (local time) |
| Duration | 3.28 seconds |
| Services | 6 |
| Total spans | 82 |
| Trace depth | 14 |

The trace includes:
- `gate-controlplane`
- `gate-sts`
- `gate-identityhub`
- `sofiaplan-controlplane`
- `sofiaplan-sts`
- `sofiaplan-identityhub`

The trace captures consumer initiation, provider request processing, agreement exchange, provider verification and consumer finalization.
In addition to the negotiation trace described above, the observability infrastructure also collects traces from the dataplane components. These provide complementary visibility into data transfer operations. They are not included in the 82-span count reported for the negotiation trace above.

**Negotiation ID verification in Jaeger**

The expanded Sofiaplan span for:

`POST /api/dsp/negotiations/{id}/agreement/verification`

exposes the following `url.path` attribute:

`/api/dsp/negotiations/ec6dad6b-cad4-4ad7-a6f4-cb4f50022471/agreement/verification`

This confirms that the provider-side negotiation ID visible in the Sofiaplan logs is also present in the distributed trace.

The trace start time and protocol operations correlate with the GATE and Sofiaplan negotiation logs. The identifier `19cedeb` is the trace identifier displayed in the Jaeger UI, not a negotiation ID.

#### Notes

- GATE acts as the consumer and Sofiaplan as the provider.
- The negotiated asset is `Pedestrian-Network-Sofia-City-Divided-on-points`.
- Both connectors record the negotiation lifecycle through finalization.
- The consumer and provider use separate negotiation identifiers for the same exchange.
- Jaeger provides cross-service visibility into the negotiation process, including IdentityHub and STS interactions.
- The expanded verification span exposes the provider negotiation ID in the request URL path.
- The evidence supports significant coverage and good traceability, but does not demonstrate fully standardized business-level logging.
- The assessment is limited to the CaaS / IONOS-managed Kubernetes deployment. The on-premise deployment model was not assessed.
- Both consumer and provider logs confirm successful completion of the data transfer following negotiation finalization.

**Evidence files**

Negotiation logs:
- `evidence/logs/gate-consumer-negotiation.log`
- `evidence/logs/sofiaplan-provider-negotiation.log`

Jaeger UI screenshots:
- `evidence/screenshots/gate-contolplane.png` — Jaeger UI showing available traces for the GATE Control Plane service.
- `evidence/screenshots/gate-controlplane-contractnegotiation-ID.png` — expanded GATE agreement span showing the consumer negotiation ID.
- `evidence/screenshots/sofiaplan-controlplane-contractnegotiation-ID.png` — expanded Sofiaplan verification span showing the provider negotiation ID.
