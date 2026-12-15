# Live data-plane inventory: 2.1.1.3 protoEMDS Final Stack

## Classification

Score input for the presence and registration of the assessed HTTP Data Plane. The cluster, protocol, and image details are supplementary platform context.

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
| Data Plane runtime ID | `provider-dataplane` |
| Registration mechanism | Data-Plane selector URL points to the in-namespace Control Plane API |
| Public Data Plane path | `/api/public` |
| Demonstrated mode | `HttpData-PUSH` in the Sofia pilot |

The 2026-12-10 integration report also records successful Control/Data-Plane registration through the management endpoint. That report is platform evidence and is not copied here because it contains a raw deployment address.

Only one provider Data Plane deployment was observed. The inventory does not demonstrate separate GTFS, GTFS-RT, DATEX-II, GBFS, WMS/WFS, or private-API Data Plane implementations. D2.6 states that available transfer modes depend on connector configuration; `HttpData-PULL` is documented but was not live-assessed for this result.

No kubeconfig content, credentials, tokens, Secret values, internal service addresses, or public deployment IPs are included.
