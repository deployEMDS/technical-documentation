# Evidence manifest: 1.2.1.1 protoEMDS Final Stack

| ID | Test step | Sanitized artifact | Capture date | Status |
| --- | --- | --- | --- | --- |
| UI-01 | Review approved participant record | [`1.2.1.1-approved-participant-record.jpg`](./1.2.1.1-approved-participant-record.jpg) | 2026-12-11 | Collected; the portal shows an approved participant, connector metadata, version, and credential-request action |
| API-01 | Inspect standardized credential subject metadata | [`1.2.1.1-credential-subject-metadata.jpg`](./1.2.1.1-credential-subject-metadata.jpg) | 2026-12-11 | Collected; the response contains legal name, website, data-space identifier, and participant type |
| TECH-01 | Confirm onboarding-to-identity handoff | Technical operations flow: portal approval, Identity Hub Management, issuer request, and separate participant Identity Hub storage | 2026-12-11 | Collected; architecture and operating context for the observed metadata workflow |

Participant approval, standardized connector metadata, and the resulting credential subject are **Score input** for `1.2.1.1`. The technical operating flow is **Supplementary evidence**. Credential issuance, presentation, verification, renewal, expiration, and revocation are a **Handoff** to test `1.3.1.5`.
