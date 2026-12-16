# Evidence manifest: 5.2.1.1 protoEMDS Final Stack

| ID | Test step | Sanitized artifact | Capture date | Status |
| --- | --- | --- | --- | --- |
| POL-01 | Assess supported policy classes and extension path | [`policy-coverage-summary.md`](./policy-coverage-summary.md) | 2026-12-11 | Collected; allow, credential/role-like, location, purpose, time, and organization-specific policies are represented |
| UI-01 | Assign policy to a contract definition | [`5.2.1.1-policy-assignment.jpg`](./5.2.1.1-policy-assignment.jpg) | 2026-12-11 | Collected; Ui2Connector shows the policy fields used for connector-side policy assignment |
| UI-02 | Inspect ODRL constraint | [`5.2.1.1-odrl-constraint.jpg`](./5.2.1.1-odrl-constraint.jpg) | 2026-12-11 | Collected; the offer displays an ODRL equality constraint on the participant data-space claim |
| ENF-01 | Confirm an existing enforcement binding | `10-plan-known-rule.response.json` from test `2.1.3.1` | 2026-12-11 | Collected; evaluation plan selects `PurposeEvaluationFunction` |
| ENF-02 | Confirm a custom deployed evaluator binding | `08-plan-known-function.response.json` from test `2.2.2.1` | 2026-12-11 | Collected; evaluation plan selects `AjBarcelonaCredentialEvaluationFunction` |
| EXT-01 | Verify unsupported-policy implementation path | Policy extension sample and runtime-code boundary documented by `2.1.3.1` and `2.2.2.1` | 2026-12-11 | Collected; a new operand requires a registered evaluation function and connector deployment |

The out-of-box/configured policy behavior, function plans, and CaaS policy exercise are **Score input**. Technical architecture and UI views are **Supplementary evidence**. Policy CRUD and administrative assignment belong to tests `2.1.3.1` and `2.2.2.1`; negotiation-time claim/service-agreement coverage belongs to `4.2.1.3`.
