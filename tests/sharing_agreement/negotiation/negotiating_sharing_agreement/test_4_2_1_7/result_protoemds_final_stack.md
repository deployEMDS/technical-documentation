## [4.2.1.7] Sharing agreement: Negotiation - Negotiating sharing agreement

### Stack: protoEMDS Final Stack (EDC-based)

### Statement of assessment

#### Environment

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
| Deployment model assessed | CaaS / IONOS-managed deployment |
| Target environment | IONOS-managed Kubernetes; connector namespace and shared observability stack |
| EDC version / release | `emds-edc-connector` build `9916cc5`, based on Eclipse EDC 0.10.0 |
| Connector deployment reference | Managed deployment baseline; provider Control Plane, Data Plane, Identity Hub, STS, OpenTelemetry Collector, Jaeger, and Elasticsearch observed |
| Assessment evidence | [`images/evidence-manifest.md`](./images/evidence-manifest.md) |

Only the managed CaaS deployment is assessed. The on-premise deployment is `Not assessed`.

#### Tested quality metric and method

This result reuses the stack-agnostic `test.md` criteria. It evaluates whether connector logs expose the sharing-agreement state progression and whether those events are emitted in a standardized, correlatable observability format.

The final-stack connector is instrumented through the OpenTelemetry Java agent. Traces are exported over OTLP/gRPC to the shared collector, which filters health-check and database spans and forwards the remaining spans to Jaeger. Elasticsearch provides persistent trace storage.

#### Test-specific assessment scope

Verify that the system outputs logs detailing the sharing-agreement process. A higher rank applies when the evidence includes business/process information in a standard format that supports correlation across services.

#### Expected Output

The expected evidence is:

- connector logs with named sharing-agreement or contract-negotiation states;
- correlated DSP request, agreement, verification, and finalization events;
- a distributed trace spanning the Control Plane, Identity Hub, and token service;
- OpenTelemetry-based span names, timing, and service relationships suitable for standard tooling;
- persistent observability storage for later inspection.

### Results

#### Assessment

**Assessment: Successful - Full Coverage.**

The consumer connector recorded the complete negotiation progression from `INITIAL` and `REQUESTING` through `REQUESTED`, `AGREED`, `VERIFYING`, `VERIFIED`, and `FINALIZED`. The provider connector recorded `REQUESTED`, agreement creation, `AGREED`, verification, finalization, and `FINALIZED`. Both sides retained a process identifier and DSP message events, allowing the same sharing-agreement process to be correlated end to end. See the [sanitized log summary](./images/contract-negotiation-log-summary.md).

The distributed trace adds standardized OpenTelemetry context to the connector log sequence. It shows one correlated HTTP contract-negotiation operation across the Control Plane, Identity Hub, and STS. The trace contains service names, operation names, parent-child relationships, durations, and 40 spans, allowing the processing sequence and cross-service timing to be inspected in Jaeger.

![Correlated OpenTelemetry trace for the contract-negotiation process](./images/4.2.1.7-contract-negotiation-trace.jpg)

The shared observability pipeline uses OTLP/gRPC from the connector to the OpenTelemetry Collector and exports the filtered trace stream to Jaeger. Elasticsearch is available as the persistent trace store. The standardized instrumentation and the detailed state logs together provide complete traceability for the assessed sharing-agreement process.

The current live inventory showed Kibana not ready at observation time. This is a supplementary dashboard-availability issue; it did not invalidate the captured connector logs, collector configuration, Jaeger trace, or Elasticsearch persistence evidence used for this score.

#### Deployment model assessed

| Deployment model | Status | Evidence | Consolidated assessment |
| --- | --- | --- | --- |
| CaaS / IONOS-managed deployment | Assessed and successful | [`TRACE-01`, `LOG-01`, `ENV-01`](./images/evidence-manifest.md) | Full connector state logging and a standardized distributed trace were available for the completed sharing-agreement process. |
| On-premise deployment | Not assessed | N/A | No on-premise observability evidence is used for this score. |

#### Measured results

| **Criteria** | Measured KPI | Evidence | Notes |
| --- | ---: | --- | --- |
| **No Coverage:** No logging is available for the sharing-agreement process. | Not selected | [`LOG-01`](./images/contract-negotiation-log-summary.md) | Consumer and provider process states were recorded. |
| **Minimal Coverage:** Basic logging exists but lacks useful detail. | Not selected | [`LOG-01`](./images/contract-negotiation-log-summary.md) | The evidence contains named states and DSP events, not only generic messages. |
| **Partial Coverage:** Some process stages are logged, with significant gaps. | Not selected | [`LOG-01`](./images/contract-negotiation-log-summary.md) | Request, agreement, verification, and finalization are present. |
| **Significant Coverage:** Most process stages are logged and traceable, with minor gaps. | Not selected | [`TRACE-01`](./images/4.2.1.7-contract-negotiation-trace.jpg) | The standardized distributed trace closes the remaining cross-service visibility gap. |
| **Full Coverage:** Detailed, standardized logging and traceability cover the complete sharing-agreement process. | 4 | [`TRACE-01`, `LOG-01`, `ENV-01`](./images/evidence-manifest.md) | Both connector state sequences and the correlated OTLP/Jaeger trace were retained and inspectable. |

**Functional Suitability Quality Metric: 4**

#### Notes

The connector state logs and correlated OpenTelemetry trace are **Score input** for `4.2.1.7`.

The current workload state and Kibana availability are **Supplementary evidence**. The existence of a trace alone is owned by [test `4.2.3.2`](../../refusal_or_registration_of_sharing_agreement/test_4_2_3_2/test.md); TLS and connector authentication are owned by [test `4.2.1.6`](../test_4_2_1_6/test.md).

This result is part of the integration phase assessment of the current EMDS final technical infrastructure. It does not replace historical Phase 1 / Phase 2 stack-comparison results.

