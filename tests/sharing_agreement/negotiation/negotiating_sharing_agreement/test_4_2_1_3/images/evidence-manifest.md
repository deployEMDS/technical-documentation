# Evidence manifest: 4.2.1.3 protoEMDS Final Stack

This manifest indexes the sanitized evidence used for the CaaS integration assessment. The source is Chapter 2 and Chapter 3 of `D2.6_v0.19_DRAFT.docx`.

## Evidence index

| ID | Test step | Sanitized artifact | Capture date | Status |
| --- | --- | --- | --- | --- |
| D26-02 | Connector policy assignment | [`figure-12-provider-access-policy.jpg`](./figure-12-provider-access-policy.jpg) | 2026-12-11 | Collected; Figure 12 shows a named access policy assigned to a Sofia offer contract definition |
| D26-03 | ODRL data-space identifier constraint | [`figure-13-odrl-data-space-constraint.jpg`](./figure-13-odrl-data-space-constraint.jpg) | 2026-12-11 | Collected; Figure 13 shows the `DataspaceParticipantCredential.dataspaceId` constraint |
| D26-04 | Claim-based membership filtering experiment | Chapter 2 membership-filtering text in `D2.6_v0.19_DRAFT.docx` | 2026-12-11 | Collected; a query returned the offer whose opposing membership condition the requester satisfied |
| D26-05 | Policy and claim decision scope | Chapter 3 policy section in `D2.6_v0.19_DRAFT.docx` | 2026-12-11 | Collected; claim and ODRL policy evaluation are described, but an attributable runtime deny and matched catalog record remain open |

## Assessment boundary

`4.2.1.3` assesses claim verification, usage policy rules, and Service Agreements used to define a contract. The evidence demonstrates two categories: claim verification and ODRL usage/access policy rules. It does not demonstrate a complete or flexible Service Agreement negotiation.

Agreement negotiation state completion belongs to [`4.2.1.1`](../../test_4_2_1_1/test.md). Encryption and connector-authentication requirements belong to [`4.2.1.6`](../../test_4_2_1_6/test.md).
