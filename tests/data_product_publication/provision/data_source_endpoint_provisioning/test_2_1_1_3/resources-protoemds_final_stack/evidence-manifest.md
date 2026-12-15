# Evidence manifest: 2.1.1.3 protoEMDS Final Stack

| ID | Test step | Sanitized artifact | Capture date | Status |
| --- | --- | --- | --- | --- |
| ENV-01 | Confirm running Control Plane and Data Plane | [`live-data-plane-inventory.md`](./live-data-plane-inventory.md) | 2026-12-15 | Collected; both components were ready and the Data Plane used the expected in-cluster registration target |
| REG-01 | Confirm Control/Data-Plane registration | [`live-data-plane-inventory.md`](./live-data-plane-inventory.md) | 2026-12-10 | Collected; the existing integration report records a successful registration response |
| D26-14 | Demonstrate a selectable HttpData transfer mode | [`figure-14-http-data-plane-use.jpg`](./figure-14-http-data-plane-use.jpg) | 2026-12-11 | Collected; D2.6 Figure 14 shows `HttpData-PUSH` selected for the Sofia exchange |
| D26-02 | Confirm assessed integration outcome | Chapter 3 and Table 2 of `D2.6_v0.19_DRAFT.docx` | 2026-12-11 | Collected; test `2.1.1.3` is recorded as successfully performed in the protoEMDS deployment |

The registered, running HTTP Data Plane and demonstrated selectable mode are **Score input** for `2.1.1.3`. Image tags and pod health are **Supplementary evidence**. Transfer completion and payload receipt are a **Handoff** to test `5.1.1.2`; agreement negotiation is a **Handoff** to test `4.2.1.1`.
