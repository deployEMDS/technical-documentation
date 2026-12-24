# Evidence manifest: 4.2.1.7 protoEMDS Final Stack

| ID | Test step | Sanitized artifact | Capture date | Status |
| --- | --- | --- | --- | --- |
| TRACE-01 | Inspect correlated sharing-agreement spans | [`4.2.1.7-contract-negotiation-trace.jpg`](./4.2.1.7-contract-negotiation-trace.jpg) | 2026-12-11 | Collected; Jaeger shows a correlated contract-negotiation request across Control Plane, Identity Hub, and STS with 40 spans |
| LOG-01 | Verify consumer and provider negotiation states | [`contract-negotiation-log-summary.md`](./contract-negotiation-log-summary.md) | 2026-08-13 | Collected; both connector sides record request, agreement, verification, and finalization transitions |
| ENV-01 | Verify live trace pipeline | [`live-observability-snapshot.md`](./live-observability-snapshot.md) | 2026-12-15 | Collected; OTLP export, Collector, Jaeger, and Elasticsearch are active |
| OPS-01 | Record current visualization availability | [`live-observability-snapshot.md`](./live-observability-snapshot.md) | 2026-12-15 | Collected; Kibana is currently not ready, while Jaeger and the underlying trace pipeline remain active |

The consumer/provider state logs and correlated trace are **Score input**. Deployment inventory and the current Kibana state are **Supplementary evidence**. The existence of a trace alone belongs to test `4.2.3.2`; TLS and connector authentication belong to test `4.2.1.6`; transfer completion belongs to `5.1.1.1`/`5.1.1.2`.
