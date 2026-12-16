## [2.2.5.2] Data product publication: Publication - Publication on federated data spaces

### Stack: protoEMDS Final Stack (EDC-based)

### Statement of assessment

#### Environment

| Field | Value |
| --- | --- |
| Assessment context | Integration phase assessment of the EMDS final technical infrastructure |
| Result perspective | `protoemds_final_stack` |
| Stack under assessment | protoEMDS Final Stack (EDC-based) |
| KPI1 area | Publication on federated data spaces |
| Existing test ID | `2.2.5.2` |
| Level | UC + Technical |
| ISO/IEC 25010 mapping | Functional suitability, Compatibility |
| Owner (tentative) | Casper (Sofia's Pilot) |
| Reviewer | Wilhelm (Fraunhofer) |
| Deployment model assessed | CaaS / IONOS-managed deployment |
| Target environment | Sofia pilot and protoEMDS Federated Catalogue |
| EDC version / release | `emds-edc-connector` build `9916cc5`, based on Eclipse EDC 0.10.0 |
| Connector deployment reference | `deployEMDS-k8s-deployment`, branch `prepare-prod`, commit `846e5f1` as documented by D2.6 |
| Assessment evidence | D2.6 Chapter 3.4, Figures 10-11; [`images/evidence-manifest.md`](./images/evidence-manifest.md) |

Only the CaaS deployment is assessed. The on-premise deployment is `Not assessed`.

#### Tested quality metric and method

This result reuses the qualitative interoperability requirement from `test.md`: an existing federated data space must be able to publish data-product offerings on EMDS. It does not reuse historical EDC+VC or FIWARE scores.

The evidence is assessed at the federated-catalogue boundary. A successful result requires an offer originating from a participant connector to be harvested, mapped into the shared catalogue model, discoverable among offers from other sources, and openable with its source description and terms.

#### Test-specific assessment scope

Assess whether a federated data space can publish a data-product offering through its connector so that the Federated Catalogue exposes the harvested offer to EMDS consumers.

#### Expected Output

Full Coverage requires evidence that the Federated Catalogue:

- includes offers from multiple participant or connector sources;
- harvests a locally published connector description;
- maps the description into the shared catalogue model;
- exposes the harvested data product in search and detail views;
- retains the source relationship and terms while keeping the remote source authoritative.

### Results

#### Assessment

**Assessment: Successful - Full Coverage.**

D2.6 Chapter 3.4 records that the Federated Catalogue harvests connector descriptions, maps them to the shared model, and adds them to search. The signed-in consumer view presents offers from multiple sources. Consumers can open the pedestrian-network points entry while the description identifies the source offer and its terms.

![Federated Catalogue exposes source filters and offers from multiple participants](./images/2.2.5.2-figure-10-source-filters.jpg)

The Sofia pedestrian-network points offer is visible as a harvested description in the Federated Catalogue. Opening the record exposes the data-product description and confirms that the remote connector offer remains the authoritative source.

![Consumer opens the harvested Sofia pedestrian-network description](./images/2.2.5.2-figure-11-harvested-sofia-offer.jpg)

This evidence demonstrates the complete interoperability path for the assessed federated publication: the participant connector remains the source, the catalogue harvests and maps the description, and an EMDS consumer discovers and opens the resulting offer.

#### Deployment model assessed

| Deployment model | Status | Evidence | Consolidated assessment |
| --- | --- | --- | --- |
| CaaS / IONOS-managed deployment | Assessed and successful | [`D2.6 Figures 10-11`](./images/evidence-manifest.md) | Offers from multiple sources were searchable and the harvested Sofia offer was openable in the Federated Catalogue. |
| On-premise deployment | Not assessed | N/A | No on-premise federated-publication evidence is used for this result. |

#### Measured results

| Requirement | Measured KPI | Evidence | Notes |
| --- | ---: | --- | --- |
| Federated data space can publish a data-product offering on EMDS | 4 | [`D26-10`, `D26-11`, `D26-CH3`](./images/evidence-manifest.md) | Full Coverage: connector descriptions were harvested, mapped, searchable, and visible as source-linked offers in the Federated Catalogue. |
| Multiple federated/local sources are represented | 4 | [`D26-10`](./images/2.2.5.2-figure-10-source-filters.jpg) | Source filters and offers from multiple participants are visible. |
| Harvested offer retains source relationship and terms | 4 | [`D26-11`](./images/2.2.5.2-figure-11-harvested-sofia-offer.jpg) | The Sofia description identifies the source offer and exposes its product terms. |

**Overall Calculation:** `(4 + 4 + 4) / 3 = 4`

**Interoperability Quality Metric Score: 4**

#### Notes

Multi-source availability, successful harvesting, and visibility of the harvested Sofia offer are **Score input** for `2.2.5.2`.

The D2.6 deployment and architecture descriptions are **Supplementary evidence**. Asset, policy, and contract-definition creation are a **Handoff** to tests `2.2.3.1A` and `2.2.3.1B`; publication-form availability belongs to `2.2.3.3`; catalogue search behavior and metadata-detail assessment belong to `3.1.1.1` and `3.1.1.4`. Equal visibility relative to native offers belongs to `2.2.5.7`.

This result is part of the integration phase assessment of the current EMDS final technical infrastructure. It does not replace historical Phase 1 / Phase 2 stack-comparison results.

