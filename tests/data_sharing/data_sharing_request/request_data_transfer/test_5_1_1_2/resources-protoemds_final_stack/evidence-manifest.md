# Evidence manifest: 5.1.1.2 protoEMDS Final Stack

| ID | Test step | Sanitized artifact | Capture date | Status |
| --- | --- | --- | --- | --- |
| D26-14 | Start `HttpData-PUSH` transfer under an existing agreement | [`figure-14-http-push-request.jpg`](./figure-14-http-push-request.jpg) | 2026-12-11 | Collected; D2.6 Figure 14 shows the transfer mode and receiving destination |
| D26-15 | Verify consumer-side terminal transfer state | [`figure-15-completed-transfer.jpg`](./figure-15-completed-transfer.jpg) | 2026-12-11 | Collected; D2.6 Figure 15 shows the pedestrian-network transfer as completed |
| D26-16 | Verify receiving-side payload independently | [`figure-16-received-geojson.jpg`](./figure-16-received-geojson.jpg) | 2026-12-11 | Collected; D2.6 Figure 16 shows the GeoJSON FeatureCollection in the receiving environment |
| D26-17 | Inspect related Control Plane negotiation trace | [`figure-17-negotiation-trace.jpg`](./figure-17-negotiation-trace.jpg) | 2026-12-11 | Collected; supplementary trace evidence for the agreement exchange |
| VID-01 | Observe the connector-side transfer workflow | [`EMDS_Evidence_test_5.1.1.2.mp4`](../../../../EMDS_Evidence_test_5.1.1.2.mp4) | 2026-10-14 | Collected; shows agreement selection, transfer request, and transfer-history views |
| ENV-01 | Read-only CaaS deployment state | [`live-cluster-snapshot.md`](./live-cluster-snapshot.md) | 2026-12-15 | Collected; provider Control Plane, Data Plane, and HTTP server were ready |

The transfer request, completed state, and receiving-side payload are **Score input**. The cluster snapshot and negotiation trace are **Supplementary evidence**. Agreement negotiation is a **Handoff** to test `4.2.1.1`; Data-Plane registration and capability inventory are a **Handoff** to test `2.1.1.3`.
