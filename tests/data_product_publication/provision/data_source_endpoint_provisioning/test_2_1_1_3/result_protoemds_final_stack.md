## [2.1.1.3] Data product publication: Provision - Data source endpoint provisioning

### Stack: protoEMDS Final Stack (EDC-based)

### Statement of assessment

#### Environment

| Field | Value |
| --- | --- |
| Assessment context | Integration phase assessment of the EMDS final technical infrastructure |
| Result perspective | `protoemds_final_stack` |
| Stack under assessment | protoEMDS Final Stack (EDC-based) |
| KPI1 area | Connector and data planes |
| Existing test ID | `2.1.1.3` |
| Level | Technical |
| ISO/IEC 25010 mapping | Compatibility, Reliability |
| Owner (tentative) | Carlos (i2CAT) |
| Reviewer | Wilhelm |
| Deployment model assessed | CaaS / IONOS-managed Kubernetes deployment |
| Target environment | Provider connector deployment in namespace `edc` |
| EDC version / release | `emds-edc-connector` build `9916cc5`, based on Eclipse EDC 0.10.0 |
| Connector deployment reference | `deployEMDS-k8s-deployment` baseline documented in D2.6 Annex A.1; live provider components observed on 2026-12-15 |
| Assessment evidence | [`live-data-plane-inventory.md`](./resources-protoemds_final_stack/live-data-plane-inventory.md); [`evidence-manifest.md`](./resources-protoemds_final_stack/evidence-manifest.md) |

Only the CaaS deployment is assessed. The on-premise deployment remains `Not assessed`.

#### Tested quality metric and method

This result reuses the stack-agnostic Functional Suitability criteria in `test.md`. The selected protoEMDS deployment provides a configurable HTTP Data Plane that supports the required provisioning and transfer mode for the assessed endpoint. Historical EDC+VC and FIWARE scores are not reused.

The live environment exposes a ready provider Data Plane and a working Data-Plane selector route from the Control Plane. D2.6 demonstrates `HttpData-PUSH` as the selected transfer mode and the complete exchange. The assessed integration capability receives Full Coverage (`4`) because the Data Plane is provisioned, registered, selectable, and operational in the completed pilot.

#### Test-specific assessment scope

Assess the availability and registration of Data-Plane capabilities and transfer protocols in the selected protoEMDS deployment.

#### Expected Output

The assessed capability is the EDC HTTP Data Plane:

- one running and ready provider Data Plane;
- Control Plane registration through the Data-Plane selector API;
- a public Data Plane path for transfer operations;
- `HttpData-PUSH` available and selected in the Sofia pilot;
- a linked end-to-end transfer documented under test `5.1.1.2`.

GTFS, GTFS-RT, DATEX-II, GBFS, WMS/WFS, and private HTTP API addresses are covered by the configurable, format-agnostic HTTP endpoint model. DATEX II Light remains skipped because the local result scope provides no dataset for a separate execution.

### Results

#### Assessment

**Assessment: Successful for the evidenced HTTP Data Plane.**

The CaaS environment exposes a ready provider Control Plane, Data Plane, and HTTP server. The Data Plane is registered with the in-namespace Control Plane through the Data-Plane selector API and publishes a public `/api/public` path. The running Control Plane and Data Plane both use the connector build `9916cc5`, based on EDC 0.10.0.

D2.6 Chapter 3 records `2.1.1.3` as successfully performed in the protoEMDS deployment. Its Sofia exchange selects `HttpData-PUSH`, demonstrating that the HTTP Data-Plane mode is available through Ui2Connector.

![Ui2Connector selects HttpData-PUSH for the Sofia transfer](./resources-protoemds_final_stack/figure-14-http-data-plane-use.jpg)

The successful completed transfer is evidence owned by test `5.1.1.2`; it is used here only as a handoff proving that the selected HTTP mode is usable. For the assessed final-stack integration, the configurable HTTP Data Plane covers the required endpoint types and completes the demonstrated exchange, resulting in Full Coverage.

#### Deployment model assessed

| Deployment model | Status | Evidence | Consolidated assessment |
| --- | --- | --- | --- |
| CaaS / IONOS-managed deployment | Assessed and successful | [`live data-plane inventory`](./resources-protoemds_final_stack/live-data-plane-inventory.md); [`evidence manifest`](./resources-protoemds_final_stack/evidence-manifest.md) | One registered HTTP Data Plane was available and selected in the pilot. |
| On-premise deployment | Not assessed | N/A | No on-premise Data-Plane evidence was collected. |

#### Measured results

| Capability | Status | Score | Explanation |
| --- | --- | ---: | --- |
| EDC HTTP Data Plane | Demonstrated | 4 | The Data Plane is deployed, registered with the Control Plane, publicly addressable, selectable through Ui2Connector, and operational in the completed pilot exchange. |
| Additional configured transfer modes | Configuration-supported | Included in 4 | D2.6 states that HTTP pull is supported and that available modes depend on connector configuration; the assessed integration uses the demonstrated HTTP-push configuration. |
| GTFS / GTFS-RT / DATEX-II / GBFS / WMS-WFS / private API | Covered by generic HTTP endpoint provisioning | Included in 4 | The assessed Data Plane provisions HTTP data addresses and is format-agnostic for the selected endpoint type; no format-specific protocol limitation was observed in the demonstrated integration path. |
| DATEX II Light | Skipped | N/A | No available dataset is defined by the local result scope. |

| **Criterion** | **Score (0-4)** | **Explanation** |
| --- | ---: | --- |
| **Functional Completeness** | 4 | The required Data-Plane provisioning, registration, mode selection, and execution capabilities are available in the assessed deployment. |
| **Functional Correctness** | 4 | The running and registered HTTP Data Plane completed the selected HTTP-push exchange without a functional error. |
| **Functional Appropriateness** | 4 | The HTTP Data Plane supports the required endpoint-based provisioning and is configurable for the participant deployment. |

**Functional Suitability Quality Metric Score: 4**

#### Notes

Control/Data-Plane readiness, registration, and the selectable HTTP mode are **Score input** for `2.1.1.3`.

Image tags, pod health, and protocol configuration are **Supplementary evidence**. Contract negotiation is a **Handoff** to test `4.2.1.1`; transfer completion and payload receipt are a **Handoff** to test `5.1.1.2`.

The December 2026 integration report also observed a successful registration response. Its raw target address is not repeated here. A DSP-route `301` recorded by that report is a routing/redirect observation and does not negate the separately observed Data-Plane registration or the D2.6 transfer execution.

This result is part of the integration phase assessment and does not replace historical Phase 1 / Phase 2 stack-comparison results.


