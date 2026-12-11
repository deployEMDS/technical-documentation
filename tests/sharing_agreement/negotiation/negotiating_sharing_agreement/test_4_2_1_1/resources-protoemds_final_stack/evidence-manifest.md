# Evidence manifest: 4.2.1.1 protoEMDS Final Stack

This manifest indexes the sanitized evidence used for the CaaS integration assessment. The source is Chapter 3 of `D2.6_v0.19_DRAFT.docx`.

## Evidence index

| ID | Test step | Sanitized artifact | Capture date | Status |
| --- | --- | --- | --- | --- |
| D26-01 | Sofia pilot agreement and exchange | Chapter 3 text in `D2.6_v0.19_DRAFT.docx` | 2026-12-11 | Collected; GATE Institute and the provider connector negotiated DSP agreement and completed the HTTP push exchange |
| IMG-14 | Consumer HTTP push request under agreement | [`figure-14-http-push-request.jpg`](./figure-14-http-push-request.jpg) | 2026-12-11 | Collected; Figure 14 shows the HTTP push request under the negotiated Sofia offer |
| IMG-15 | Consumer transfer completion | [`figure-15-consumer-transfer-history.jpg`](./figure-15-consumer-transfer-history.jpg) | 2026-12-11 | Collected; Figure 15 shows the pedestrian network transfer as completed |
| IMG-16 | Independent receiving-side payload | [`figure-16-received-geojson.jpg`](./figure-16-received-geojson.jpg) | 2026-12-11 | Collected; Figure 16 shows the delivered GeoJSON FeatureCollection |
| IMG-17 | Contract-negotiation trace | [`figure-17-jaeger-negotiation-trace.jpg`](./figure-17-jaeger-negotiation-trace.jpg) | 2026-12-11 | Collected; Figure 17 shows negotiation spans across the Control Plane, Identity Hub, and token service |

## Assessment boundary

`4.2.1.1` assesses whether two connectors negotiate a data sharing agreement and complete the relevant exchange flow. This evidence covers agreement use, transfer completion, receiving-side receipt, and negotiation tracing for the IONOS-managed Sofia pilot.

Channel encryption and connector authentication have their own test boundary at [`4.2.1.6`](../../test_4_2_1_6/test.md). Claims, usage policies, and service-agreement coverage have their own boundary at [`4.2.1.3`](../../test_4_2_1_3/test.md).
