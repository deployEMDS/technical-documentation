# Live cluster snapshot: 5.1.1.2 protoEMDS Final Stack

## Classification

Supplementary evidence for the deployment state. The completed transfer and receiving-side payload are the score inputs for `5.1.1.2`.

## Sanitized observations

| Field | Observation |
| --- | --- |
| Capture date | 2026-12-15 |
| Deployment model | IONOS-managed Kubernetes / CaaS |
| Namespace | `edc` |
| Control Plane | Ready and running |
| Data Plane | Ready and running |
| HTTP server | Ready and running |
| Connector image | `ghcr.io/deployemds/emds-edc-connector` build `9916cc56b682ae70988300d301b752ca8eb05121` |
| UI image | `ghcr.io/deployemds/emds-edc-connector-ui` build `c6e21b8edd394ec47a3d6e5547df1c03f12193bb` |
| Data Plane runtime ID | `provider-dataplane` |
| Data Plane registration target | Control-Plane data-plane selector API in the same namespace |
| Public Data Plane path | `/api/public` |

The snapshot used only read-only Kubernetes inventory and selected non-secret configuration. It excludes cluster addresses, pod IPs, service IPs, kubeconfig content, credentials, tokens, and Secret values.

A single provider Data Plane deployment was observed. This snapshot does not by itself demonstrate transfers for additional formats or protocols.
