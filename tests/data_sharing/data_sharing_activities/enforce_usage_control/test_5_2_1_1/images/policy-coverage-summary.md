# Policy coverage summary

## Assessed policy classes

| Policy class | Observed implementation or documented extension path | Assessment |
| --- | --- | --- |
| Allow usage | Unconstrained ODRL `odrl:use` permission; reusable as the base policy template | Covered |
| Participant / role attribute restriction | ODRL constraint evaluated against presented participant credential claims, including data-space and membership attributes | Covered |
| Location restriction | Spatial ODRL equality constraint with values such as `EU`; documented template for UI and API policy authoring | Covered |
| Purpose restriction | Existing `PurposeEvaluationFunction` bound to the `purpose` operand and visible in the policy evaluation plan | Covered |
| Interval / time restriction | ODRL `dateTime` constraint documented with the `odrl:lt` operator | Covered |
| Organization-specific credential restriction | Deployed `AjBarcelonaCredentialEvaluationFunction` bound through the `ajBarcelona` operand | Covered |
| Custom unsupported policy | Implement as an EDC policy extension, register/bind the operand and evaluation function, and redeploy the connector runtime | Covered with documented extension effort |

## Enforcement scope

The live CaaS policy exercise evaluates configured ODRL constraints and the participant claims presented during the relevant catalogue, negotiation, or transfer decision. The policy-administration evidence additionally shows that the known function is selected in an evaluation plan and that a custom credential evaluator is bound through an operand.

This assessment covers policy definition, assignment, validation, selection, and the demonstrated decision boundary. Persistent post-transfer consumer-side enforcement, such as deleting a downloaded file after a retention interval, is outside the connector-policy evidence and remains a separate enforcement concern.
