## [5.2.1.1] Data sharing: Data sharing activities - Enforce usage control

### Stack: protoEMDS Final Stack (EDC-based)

### Statement of assessment

#### Environment

| Field | Value |
| --- | --- |
| Assessment context | Integration phase assessment of the EMDS final technical infrastructure |
| Result perspective | `protoemds_final_stack` |
| Stack under assessment | protoEMDS Final Stack (EDC-based) |
| KPI1 area | Usage control enforcement |
| Existing test ID | `5.2.1.1` |
| Level | Technical |
| ISO/IEC 25010 mapping | Security, Maintainability |
| Owner (tentative) | Xavier (Eurocat) |
| Reviewer | Xavier |
| Deployment model assessed | CaaS and on-premise managed EDC configurations |
| Target environment | CaaS policy exercise plus managed provider connector policy evaluation |
| EDC version / release | `emds-edc-connector` based on Eclipse EDC 0.10.0 |
| Connector deployment reference | Policy engine, ODRL policy definitions, registered evaluation functions, and Ui2Connector policy assignment |
| Assessment evidence | [`images/evidence-manifest.md`](./images/evidence-manifest.md) |

The assessment combines CaaS policy-exercise evidence with the managed connector's policy-evaluation and extension evidence.

#### Tested quality metric and method

This result applies the `test.md` coverage rubric. Out-of-the-box or configured policy coverage is combined with the documented ability to extend policies and basic policy templates. The score is capped at 4.

The assessment distinguishes three capabilities:

1. Defining and assigning an ODRL policy.
2. Selecting a registered evaluation function for the policy operand.
3. Extending unsupported operands through a connector extension and redeployment.

#### Test-specific assessment scope

Test the policy classes supported by the final stack and the effort required to implement unsupported policy behavior. The core assessed classes are allow usage, participant or role attributes, location, purpose, time, and organization-specific credential conditions.

#### Expected Output

A successful result requires the connector to represent and enforce the assessed policy conditions during a relevant policy decision, and to provide a documented path for additional policy behavior.

The assessed ODRL capability includes:

- unrestricted `odrl:use` permission;
- participant claim and data-space membership restrictions;
- organization- or role-like credential restrictions;
- spatial restrictions such as `EU` versus non-`EU`;
- purpose restrictions;
- date/time restrictions;
- connector extensions for registered custom operands and evaluation functions.

### Results

#### Assessment

**Assessment: Successful - Full Coverage.**

The connector supports ODRL permission, prohibition, duty, action, and constraint structures. A free-use policy can grant `odrl:use` without additional conditions. Spatial and time-bound policy templates demonstrate location and interval restrictions using standard ODRL operators. The policy exercise additionally evaluates participant credential claims against a configured data-space identifier.

Ui2Connector exposes policy assignment in the contract-definition workflow. The access and contract policy IDs are supplied through standard fields and the policy evaluation is applied at the configured scope.

![Policy assignment in a connector contract definition](./images/5.2.1.1-policy-assignment.jpg)

The offer view exposes the resulting ODRL constraint. The example checks `DataspaceParticipantCredential.dataspaceId` with `odrl:eq`, showing that a participant claim can be bound to an enforceable policy decision.

![ODRL data-space identifier constraint](./images/5.2.1.1-odrl-constraint.jpg)

The live policy-evaluation plans provide two runtime-backed examples. A `purpose` constraint selects `PurposeEvaluationFunction`, while an organization-specific `ajBarcelona` operand selects `AjBarcelonaCredentialEvaluationFunction`. These plans prove that the policy operand is connected to a deployed evaluator rather than being stored only as inactive metadata.

For unsupported operands, the extension effort is a local EDC policy extension: bind the action or operand, register the evaluation function, package the extension with the connector, and redeploy the runtime. Basic allow, spatial, and date-time ODRL templates reduce the integration effort and provide reusable starting points.

The assessment therefore covers the required allow, participant/role-like, and location policy classes, extends coverage to purpose, interval, and organization-specific credential constraints, and provides both a documented custom-function path and basic templates.

#### Deployment model assessed

| Deployment model | Status | Evidence | Consolidated assessment |
| --- | --- | --- | --- |
| CaaS / IONOS-managed deployment | Assessed and successful | [`UI-01`, `UI-02`, `POL-01`](./images/evidence-manifest.md) | Connector-side assignment and runtime policy evaluation were demonstrated for credential/data-space restrictions. |
| Managed on-premise provider | Assessed and successful | [`ENF-01`, `ENF-02`, `EXT-01`](./images/evidence-manifest.md) | Existing and custom evaluator bindings were selected in evaluation plans; extension effort is localized to an EDC runtime plugin. |

#### Measured results

| Criteria | Measured KPI | Evidence | Notes |
| --- | ---: | --- | --- |
| No out-of-the-box policies | Not selected | [`POL-01`](./images/policy-coverage-summary.md) | Multiple configured policy classes are available. |
| Policies only available from a library | Not selected | [`POL-01`](./images/policy-coverage-summary.md) | The connector evaluates registered ODRL functions in the runtime. |
| Partial out-of-the-box policies | Not selected | [`POL-01`](./images/policy-coverage-summary.md) | Coverage exceeds only a partial single-policy implementation. |
| Full set of out-of-the-box policies | 3 | [`ENF-01`, `ENF-02`](./images/evidence-manifest.md) | The essential allow, participant/role-like, location, purpose, and interval classes are covered through built-in ODRL or configured evaluators. |
| Documented way to create/expand policies | +1 | [`EXT-01`](./images/evidence-manifest.md) | New operands require a registered evaluator and connector extension deployment. |
| Documented way to create/expand policies + templates for basic policies | +2 | [`POL-01`](./images/policy-coverage-summary.md) | Reusable templates cover unrestricted use, spatial restrictions, and date-time restrictions. |

The rubric result is capped at the maximum score: `3 + 2 = 5`, therefore **4**.

**Functional Suitability Quality Metric: 4**

#### Notes

The configured policy behavior, evaluation plans, and selected custom evaluator are **Score input** for `5.2.1.1`.

Policy CRUD and administrative assignment are a **Handoff** to tests `2.1.3.1` and `2.2.2.1`. Negotiation-time claims and service-agreement coverage belong to test `4.2.1.3`.

The assessed enforcement boundary is the connector's policy decision for catalogue, negotiation, or transfer scope. Persistent consumer-side control after a file has been delivered, such as automatic deletion or monitoring in an external storage system, requires a separate Policy Enforcement Point and is not claimed as connector functionality in this result.

This result is part of the integration phase assessment of the current EMDS final technical infrastructure. It does not replace historical Phase 1 / Phase 2 stack-comparison results.

