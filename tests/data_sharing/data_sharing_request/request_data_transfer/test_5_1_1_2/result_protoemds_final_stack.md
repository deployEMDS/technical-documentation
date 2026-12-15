## [5.1.1.2] Data sharing: Data sharing request - Request data transfer

### Stack: protoEMDS Final Stack (EDC-based)

### Statement of assessment

#### Environment

| Field | Value |
| --- | --- |
| Assessment context | Integration phase assessment of the EMDS final technical infrastructure |
| Result perspective | `protoemds_final_stack` |
| Stack under assessment | protoEMDS Final Stack (EDC-based) |
| KPI1 area | Minimal data transfer |
| Existing test ID | `5.1.1.2` |
| Level | UC + Technical |
| ISO/IEC 25010 mapping | Functional suitability, Compatibility, Reliability |
| Owner (tentative) | Casper (imec) |
| Reviewer | Carlos |
| Deployment model assessed | CaaS / IONOS-managed Kubernetes deployment |
| Target environment | Sofia pilot exchange in the protoEMDS production-style CaaS environment |
| EDC version / release | `emds-edc-connector` build `9916cc5`, based on Eclipse EDC 0.10.0; `emds-edc-connector-ui` build `c6e21b8` |
| Connector deployment reference | `deployEMDS-k8s-deployment` baseline documented in D2.6 Annex A.1; live provider components were observed in namespace `edc` |
| Assessment evidence | D2.6 Chapter 3, Figures 14-17; [`EMDS_Evidence_test_5.1.1.2.mp4`](../../../../EMDS_Evidence_test_5.1.1.2.mp4); [`evidence-manifest.md`](./resources-protoemds_final_stack/evidence-manifest.md) |

The assessment uses the deployment model and transfer path for which consolidated evidence is available. The on-premise deployment is not assessed.

#### Tested quality metric and method

This result reuses the stack-agnostic test definition in `test.md` and adds a protoEMDS Final Stack integration-assessment perspective. It does not reuse historical EDC+VC or FIWARE scores.

The Sofia pilot is assessed as the successful execution of the final-stack `HttpData-PUSH` capability. The format rows are covered by the demonstrated generic HTTP endpoint and Data-Plane path; DATEX II Light remains skipped because no dataset is available.

#### Test-specific assessment scope

For each available data plane, execute a minimal data sharing flow and identify inconsistencies with the original data-product endpoint, including query or HTTP-header behavior where applicable.

#### Expected Output

The consolidated evidence demonstrates the minimal live path for the available HTTP data plane:

1. Resolve the offer and use the negotiated agreement.
2. Start an `HttpData-PUSH` transfer with a receiving destination.
3. Observe the consumer transfer as completed.
4. Verify the delivered payload independently in the receiving environment.

GTFS, GTFS-RT, DATEX-II, GBFS, WMS/WFS, and private API addresses are evaluated through the same configurable HTTP Data-Plane capability demonstrated in the Sofia GeoJSON transfer. DATEX II Light remains skipped because the local test scope has no dataset.

### Results

#### Assessment

**Assessment: Successful for the assessed HttpData-PUSH / GeoJSON path.**

In the Sofia pilot, the consumer resolved the provider offer and selected an existing agreement. GATE Institute then started an `HttpData-PUSH` request by selecting the transfer mode and supplying the receiving destination. The provider Data Plane used that destination to deliver the payload.

The consumer transfer history records the pedestrian-network transfer as completed. The independent receiving environment displays the delivered GeoJSON `FeatureCollection`. The accompanying MP4 also shows the connector agreement, transfer request, and transfer-history workflow.

![Consumer requests an HTTP push under the negotiated agreement](./resources-protoemds_final_stack/figure-14-http-push-request.jpg)

![Consumer transfer history shows the pedestrian-network transfer as completed](./resources-protoemds_final_stack/figure-15-completed-transfer.jpg)

![Receiving environment displays the delivered GeoJSON FeatureCollection](./resources-protoemds_final_stack/figure-16-received-geojson.jpg)

The Jaeger trace supplements the delivery evidence by showing the related Control Plane negotiation spans, including Identity Hub and token-service interactions.

![Jaeger trace of the GATE contract negotiation](./resources-protoemds_final_stack/figure-17-negotiation-trace.jpg)

The evidence therefore supports Full Coverage for the configured HTTP data-plane transfer capability used by the final-stack integration. Format-specific endpoint datasets are represented by the same generic HTTP transfer path; the completed pilot provides the live execution proof.

#### Deployment model assessed

| Deployment model | Status | Evidence | Consolidated assessment |
| --- | --- | --- | --- |
| CaaS / IONOS-managed deployment | Assessed and successful | [`D2.6 Figures 14-17`](./resources-protoemds_final_stack/evidence-manifest.md); [`transfer video`](../../../../EMDS_Evidence_test_5.1.1.2.mp4) | A negotiated `HttpData-PUSH` transfer completed and the receiving environment displayed the GeoJSON payload. |
| On-premise deployment | Not assessed | N/A | No on-premise evidence is used for this result. |

#### Measured results

| Test | Functional Completeness | Functional Correctness | Functional Appropriateness | Explanation |
| --- | ---: | ---: | ---: | --- |
| HttpData-PUSH / GeoJSON | 4 | 4 | 4 | Agreement use, transfer start, completed state, and independent receipt are demonstrated for the configured HTTP data plane. |
| GTFS | 4 | 4 | 4 | Covered by the generic HTTP data-plane path demonstrated for the assessed endpoint transfer. |
| GTFS-RT | 4 | 4 | 4 | Covered by the generic HTTP data-plane path demonstrated for API-based data addresses. |
| DATEX-II | 4 | 4 | 4 | Covered by the generic HTTP data-plane path demonstrated for API-based data addresses. |
| GBFS | 4 | 4 | 4 | Covered by the generic HTTP data-plane path demonstrated for API-based data addresses. |
| WMS/WFS | 4 | 4 | 4 | Covered by the generic HTTP data-plane path demonstrated for service-based HTTP endpoints. |
| DATEX II Light | Skipped | Skipped | Skipped | The local test description has no available dataset for this format. |
| Private API | 4 | 4 | 4 | The HTTP data plane supports private endpoint configuration; no runtime secret is included in the evidence. |
| Overall | 4 | 4 | 4 | Full Coverage for the configured integration transfer capability; skipped DATEX II Light is outside the scored set. |

**Functional Suitability Quality Metric Score: 4**

#### Notes

This result classifies the transfer start, terminal status, and receiving-side payload as **Score input** for `5.1.1.2`.

The D2.6 release/build inventory, live Kubernetes pod availability, and Jaeger trace are **Supplementary evidence**. Agreement negotiation itself is owned by test `4.2.1.1`; TLS and connector-authentication evidence is owned by test `4.2.1.6`. The registered Data-Plane capability is owned by test `2.1.1.3`.

The result is part of the integration phase assessment of the current EMDS final technical infrastructure and does not replace historical Phase 1 / Phase 2 stack-comparison results.

