# Live observability snapshot

## Classification

Supplementary evidence for deployment and operating context. The correlated contract-negotiation logs and trace are the score input for test `4.2.1.7`.

## Read-only observations

| Field | Observation |
| --- | --- |
| Capture date | 2026-12-15 |
| Deployment model | IONOS-managed Kubernetes / CaaS |
| Connector instrumentation | OpenTelemetry Java agent and auto-instrumentation enabled |
| Connector trace protocol | OTLP over gRPC |
| Connector exporter target | In-cluster OpenTelemetry Collector |
| Collector | Ready and running; receives OTLP on ports `4317` and `4318` |
| Trace export | Collector forwards traces to Jaeger and retains a debug exporter |
| Jaeger | Ready and running; trace query interface available |
| Elasticsearch | Ready and running; persistent trace storage available |
| Health monitor | Ready and running |
| Kibana | Not ready during the observation; deployment was in `CrashLoopBackOff` |

The Collector filters health-check and database spans before forwarding the remaining traces. Connector services identify themselves through OpenTelemetry service names.

No cluster IPs, pod IPs, kubeconfig contents, Secret values, raw logs, or credentials are retained in this snapshot. The current Kibana state is an operating limitation and does not remove the separately captured Jaeger trace or connector log evidence.
