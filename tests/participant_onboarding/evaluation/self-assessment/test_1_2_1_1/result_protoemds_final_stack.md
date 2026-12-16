## [1.2.1.1] Participant onboarding: Evaluation - Self-assessment

### Stack: protoEMDS Final Stack (EDC-based)

### Statement of assessment

#### Environment

| Field | Value |
| --- | --- |
| Assessment context | Integration phase assessment of the EMDS final technical infrastructure |
| Result perspective | `protoemds_final_stack` |
| Stack under assessment | protoEMDS Final Stack (EDC-based) |
| KPI1 area | Participant onboarding / identity |
| Existing test ID | `1.2.1.1` |
| Level | UC + Technical |
| ISO/IEC 25010 mapping | Functional suitability, Security |
| Owner (tentative) | Alessio (Cefriel) / Delia M. (NTT DATA) |
| Reviewer | Alessio |
| Deployment model assessed | Managed onboarding service with CaaS connector integration |
| Target environment | protoEMDS onboarding portal and participant connector |
| EDC version / release | `emds-edc-connector` build `9916cc5`, based on Eclipse EDC 0.10.0 |
| Connector deployment reference | Managed portal and participant connector workflow documented in the integration assessment |
| Assessment evidence | [`images/evidence-manifest.md`](./images/evidence-manifest.md) |

Only the managed integration path is assessed. No on-premise onboarding result is used for this score.

#### Tested quality metric and method

This result reuses the stack-agnostic `test.md` scope and evaluates the customization needed to enter participant metadata in the online onboarding facility. Historical EDC+VC and FIWARE scores are not reused.

The assessment separates metadata onboarding from the full credential lifecycle. Approval, connector metadata, and the credential-subject output are score input for this test. Issuance, presentation, verification, renewal, expiration, and revocation remain in the owning credential-lifecycle test.

#### Test-specific assessment scope

Evaluate whether the onboarding facility provides well-defined participant inputs and produces standardized information usable for the participant profile with limited deployment-specific customization.

#### Expected Output

A successful result exposes a participant record, required connector metadata, an approval state, and an action that starts the technical credential workflow. The resulting credential-subject structure uses consistent participant fields, including legal name, website, data-space identifier, and participant type.

### Results

#### Assessment

**Assessment: Successful - Full Coverage.**

The applicant provides the required documents and connector information. The catalogue operator checks eligibility, the Governance Authority records the admission decision, and the approved participant record becomes available in the onboarding portal.

The approved record exposes the participant's connector name, connector version, and a credential-request action. These values are represented directly in the portal instead of requiring a participant-specific UI extension or manual field mapping.

![Approved participant record with connector metadata and credential request](./images/1.2.1.1-approved-participant-record.jpg)

The returned credential subject uses standardized participant metadata: legal name, website, data-space identifier, and participant type. The structured response provides a consistent handoff from the onboarding profile to the identity-management workflow.

![Returned credential subject with standardized participant metadata](./images/1.2.1.1-credential-subject-metadata.jpg)

The technical operating flow separates governance approval from credential operations. After approval, Identity Hub Management assembles the credential claims and requests signing through the configured issuer. The resulting credential is stored separately in the participant Identity Hub. This operating separation makes the onboarding decision, technical request, and participant identity record independently reviewable.

#### Deployment model assessed

| Deployment model | Status | Evidence | Consolidated assessment |
| --- | --- | --- | --- |
| Managed onboarding service / CaaS integration | Assessed and successful | [`UI-01`, `API-01`, `TECH-01`](./images/evidence-manifest.md) | The approved participant record exposes connector metadata and a credential-request action; the returned subject contains standardized participant fields. |
| On-premise deployment | Not assessed | N/A | No on-premise onboarding evidence is used for this score. |

#### Measured results

| **Criterion** | **Score (0-4)** | **Explanation** |
| --- | ---: | --- |
| **Functional Completeness** | 4 | The online facility represents the participant approval state, connector metadata, credential request, and standardized profile output. |
| **Functional Correctness** | 4 | The approved record and returned credential subject use consistent participant and connector identifiers and fields. |
| **Functional Appropriateness** | 4 | The participant metadata is entered and reviewed through one managed onboarding flow and handed to identity services without participant-specific UI customization. |

**Overall Calculation:** `(4 + 4 + 4) / 3 = 4`

**Functional Suitability Quality Metric Score: 4**

#### Notes

Participant approval, connector metadata, and the standardized credential-subject response are **Score input** for `1.2.1.1`.

The onboarding-to-identity operating flow is **Supplementary evidence**. Credential issuance, presentation, verification, renewal, expiration, and revocation are a **Handoff** to [test `1.3.1.5`](../../../certification/identity_and_credentials_issuance/test_1_3_1_5/test.md).

This result is part of the integration phase assessment of the current EMDS final technical infrastructure. It does not replace historical Phase 1 / Phase 2 stack-comparison results.

