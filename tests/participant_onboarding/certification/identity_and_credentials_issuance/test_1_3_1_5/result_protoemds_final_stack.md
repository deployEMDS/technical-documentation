## [1.3.1.5] Participant onboarding: Certification - Identity and credentials issuance

### Stack: protoEMDS Final Stack (EDC-based)

### Statement of assessment

#### Environment

This section identifies the technical context in which the protoEMDS Final Stack assessment is performed.

| Field | Value |
| --- | --- |
| Assessment context | Integration phase assessment of the EMDS final technical infrastructure |
| Result perspective | `protoemds_final_stack` |
| Stack under assessment | protoEMDS Final Stack (EDC-based) |
| KPI1 area | Participant onboarding / identity |
| Existing test ID | `1.3.1.5` |
| Level | UC + Technical |
| ISO/IEC 25010 mapping | Functional suitability, Security |
| Owner (tentative) | Alessio (Cefriel) / Delia M. (NTT DATA) |
| Reviewer | Alessio |
| Deployment model assessed | on-premise (VTT CaaS) |
| Target environment | on-premise (VTT CaaS) |
| EDC version / release | EDC 0.10 |
| Connector deployment reference | VTT |
| Assessment evidence | screenshots added in the text |

The assessment should be completed using the deployment model for which evidence is realistically available. It is not mandatory to execute the same test in both CaaS and on-premise environments.

If only one deployment model is assessed, the other one should be marked as `Not assessed`.

#### Tested quality metric and method

This result reuses the existing stack-agnostic test definition in `test.md` and adds an protoEMDS Final Stack integration-assessment perspective.

It does not replace the historical stack-specific result files, such as `result_edc_vc.md` or `result_fiware.md`.

The quality metric, expected output and comparative criteria remain those defined by the original test. This result file should only capture the evidence and assessment outcome for the selected protoEMDS Final Stack deployment.

#### Test-specific assessment scope

Assess the coverage of a minimally viable credential lifecycle is supported: request (credentials), issuance, validation, renewal, revocation.

#### Expected Output

The expected output of the test is an assessment of whether the EDC supports the full credential lifecycle, including request, issuance, validation, renewal, and revocation.

### Results

#### Assessment

The test was performed successfully in VTT's deployment. VTT has a CaaS deployment, on VTT Azure environment.
The process goes through the following phases:
- entrying the name of the connector  in the onboarding platform
  (<img width="1920" height="1949" alt="onboarding_screenshot2" src="https://github.com/user-attachments/assets/ffdad5ab-e9cb-4dea-9856-813f005f3092" />
- entering the data needed by the onboarding platform for the connector
  <img width="1920" height="1112" alt="onboarding_screenshot1" src="https://github.com/user-attachments/assets/14366e27-f869-48ff-9a8e-e8d0e0f5e1d7" />
- the data is then submitted, and a mail with the certificate is received.
- <img width="353" height="1299" alt="ddc566b0-79ed-4c00-91ff-74efab5c494f" src="https://github.com/user-attachments/assets/27fd8635-830a-4051-8558-cca68d51660d" />
- the certificate is successfully imported, and the connector is ready for use. 

#### Deployment model assessed

| Deployment model | Status | Evidence | Consolidated assessment |
| --- | --- | --- | --- |
| CaaS / IONOS-managed deployment | TBD | TBD | Not assessed. The scenario has been tested for the Finnish organisations using the VTT CaaS environment |
| On-premise deployment | Asssessed and successful | screenshots above |  Successful completion.  |

#### Measured results

| **VC Lifecycle Stage** | **Coverage** | **Score (0-4)** |
|---------------------------------|--------------------------------------------------------------------|-----------------|
| **Issuance and Storage** | x | ok |
| **Presentation** | x | ok |
| **Verification & Use** | x | ok |
| **Revocation/Expiration** | not selected | not tested |
| **Renewal/Re-Issuance** | not selected | not tested |

**Overall Calculation:** TBD
**Functional Suitability Quality Metric Score:** TBD

#### Notes

This result introduces an **protoEMDS Final Stack** perspective for the existing test `1.3.1.5` under the KPI1 area **Participant onboarding / identity**.

This result should not be interpreted as part of the original Phase 1 / Phase 2 stack-comparison campaign. It is intended as an integration phase assessment of the current EMDS final technical infrastructure.

The assessment should be completed using consolidated technical evidence, such as endpoint responses, logs, screenshots, Postman/curl executions, GitHub issues, pull requests, repository references, deployment status or confirmation from the relevant component owner.

This result file was generated from the local `test.md` and, where available, the local `result_edc_vc.md` structure. EDC+VC-specific evidence, values and scores were intentionally not reused.


