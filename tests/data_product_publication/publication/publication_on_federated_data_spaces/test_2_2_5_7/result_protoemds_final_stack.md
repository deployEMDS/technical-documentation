## [2.2.5.7] Data product publication: Publication - Publication on federated data spaces

### Stack: protoEMDS Final Stack (EDC-based)

### Statement of assessment

#### Environment

| Field | Value |
| --- | --- |
| Assessment context | Integration phase assessment of the EMDS final technical infrastructure |
| Result perspective | `protoemds_final_stack` |
| Stack under assessment | protoEMDS Final Stack (EDC-based) |
| KPI1 area | Publication on federated data spaces |
| Existing test ID | `2.2.5.7` |
| Level | UC + Technical |
| ISO/IEC 25010 mapping | Interoperability |
| Owner | Casper|
| Reviewer | Alessio |
| Deployment model reviewed | CaaS / IONOS-managed deployment |
| Target environment | Signed-in protoEMDS Federated Catalogue (`/catalogue/assets`) and live Flanders CaaS connector catalogues |
| EDC version / release | Reported Flanders baseline: `emds-edc-connector` build `9916cc5`, based on Eclipse EDC `0.10.0` |
| Connector deployment reference | `deployEMDS-k8s-deployment`, branch `prepare-prod`, commit `846e5f1` |
| Assessment evidence | 2026-12-02 UI and API observations consolidated below; D2.6 Chapter 3.4, Figures 10-11, for the Sofia pilot |

#### Tested quality metric and method

This test asks whether a product from a federated data space is as visible
as a native EMDS offer. The recorded Flanders checks compared
connector offers with their harvested records in the Federated Catalogue.
That comparison verifies visibility of harvested offers, but the source
connector browser is not a native-offer control in the same catalogue.

#### Expected Output

For a conclusive result, compare a harvested offer and a comparable native EMDS
offer in the same catalogue with the same signed-in consumer. Record whether
both appear in the listing, can be found with the same search terms and
applicable filters, and can be opened as distinct records. Differences in
discovery or detail access should be recorded against the affected offer.

### Results

#### Assessment

**Assessment: Inconclusive on equal visibility.** The signed-in catalogue
listed, found, and filtered harvested Flanders offers. The Sofia pilot also
showed that a consumer could open a harvested offer and see its source
description and terms. However, the Flanders checks did not identify a
comparable native EMDS offer and exercise the same searches and filters
against both. Two same-title Flanders offers also shared a detail URL, so
their separate detail views could not be verified.

#### Deployment model

| Deployment model | Status | Evidence | Consolidated assessment |
| --- | --- | --- | --- |
| CaaS / IONOS-managed deployment | Discoverability observed; equal visibility not verified | Flanders UI and API checks; D2.6 Figures 10-11 | Harvested offers were discoverable, but no controlled comparison against a native offer was recorded. |
| On-premise deployment | Not assessed | N/A | No on-premise evidence was used. |

#### Measured results

| Check | Result | Observation |
| --- | --- | --- |
| Federated offers appear in the consumer catalogue | Observed | The Flanders catalogue listed offers from four participants. The Sofia pedestrian-network points offer was also visible and openable in the signed-in catalogue. |
| Federated offers can be found with search and filters | Observed in the UI | Both same-title Flanders test offers appeared in title search and under the filters used in the test. The tested search API did not return either offer. |
| Individual offers can be opened | Partially verified | The Sofia record opened, but the two Flanders test offers shared a detail URL and the API could not retrieve them individually by asset ID. |
| Federated and native offers have equal visibility | Not verified | No comparable native offer was tested with the same account, listing, searches, filters, and detail checks. |

**Interoperability Quality Metric Score:** Not scored. The existing evidence is
insufficient to determine whether visibility is equal. The scores retained
below apply to the original checks, not to this test.

### Execution evidence

The following federated catalogue checks were recorded on 2026-12-02. Provider A
was the source connector for the publication and metadata checks. The
participant labels are generic.

#### Publishing a new offer

For `2.2.3.1A`, the disposable product used in the
[existing-asset check](#publishing-an-existing-asset) was absent before
publication and appeared in the Federated Catalogue afterwards. Its title,
description, and connector details matched the source, without custom
development. The checks allowed up to 15 minutes for a change because the
catalogue refresh interval was unknown. Visibility controls (`2.2.3.1C`) were
not tested because the required policies and identities had not been verified.

**Original federated catalogue score:** 4 (Full Coverage) for publication.

#### Publishing an existing asset

For `2.2.3.1B`, a dummy asset with a unique ID and title was not listed in
Provider A's **Catalog Browser** or the Federated Catalogue before publication.
A dedicated policy and a contract definition selecting only that asset made
the offer visible on the next connector catalogue request, without recreating
the asset. A fresh title search in the Federated Catalogue did not find it at
five minutes but found it at ten minutes. The title, description, and connector
details matched the source.

**Original federated catalogue score:** 4 (Full Coverage) for publication of an
existing asset without a separate federated catalogue action.

#### Withdrawing an offer

For `2.2.3.1D`, deleting only the test contract definition removed the
[disposable offer](#publishing-an-existing-asset) from the next source
catalogue response; the asset was still listed under **Assets**. The Federated
Catalogue briefly retained the offer, but a fresh search showed
`No results found` by the five-minute check. The test asset and policy were
then removed. No pre-existing resources were changed.

**Original federated catalogue score:** 4 (Full Coverage) for withdrawing the
offer without deleting the source asset or acting in the Federated Catalogue.

#### Catalogue UI publishing controls

For `2.2.3.3`, the signed-in user selected Provider A in the owner filter and
opened a **Flanders catalogue integration test** card. Its description was
read-only, and **Register as mobility indicator** was not used. The disposable
offer was [published from the source connector](#publishing-an-existing-asset)
and appeared in the Federated Catalogue without a separate publish action.
No other catalogue roles were assessed.

**Original federated catalogue score:** 2 (Partial Coverage). No direct publish
or withdraw control was found in the Federated Catalogue for that account.

#### Discovery and filters

For `3.1.1.1`, each source connector's endpoint and participant ID were entered
in Provider A's **Catalog Browser**. This only shows the offers Provider A
could see; other participants may have different access.

| Participant | Federated results | Source comparison |
| --- | ---: | --- |
| Provider A | 2 | Both source offers had the same title and description but different asset IDs. |
| Provider B | 6 | All six titles and descriptions matched. |
| Provider C | 2 | Both titles matched. |
| Consumer A | 1 | The title of the metadata-only test asset matched. |

Searching for **Flanders catalogue integration test** returned both Provider A
cards. Selecting Provider A in the owner filter also returned both. Adding
**EMDS** and **Data Product** kept them in the results. Selecting **Mobility
indicator** hid both cards, and clearing that filter restored them. An
unmatched search term showed `No results found`.

#### Catalogue API results

The `3.1.1.1` API checks ran through **Try it out** on the signed-in OpenAPI page
(`/catalogue/openapi`). No manual cookie entry was needed. Direct requests
outside **Try it out** returned `401` even from the signed-in page.

| Request | Result |
| --- | --- |
| `GET /api/exploration_api/list_assets/execute` | `200 OK`. The listing contained two JSON-LD records with IDs ending in `fla01-cat-test-asset-01` and `fla01-quality-test-asset-01`, matching their source IDs. Both shared a detail URL. |
| `GET /api/remote_assets/{provider_name}/{asset_type}/{asset_name}` | `200 OK` for `EMDS`, `Data product`, and `Flanders catalogue integration test`. It returned `fla01-cat-test-asset-01`; the request does not accept a source asset ID. |
| `GET /api/assets/{asset_type}/{asset_id}` | `500 Internal Server Error` with `Data product` and either of the source IDs. |
| `GET /api/search/{query}/` | `200 OK` with no matches for the shared title or the quality test asset ID. The UI title search found both records. |
| `GET /api/catalogue/search/?format=json` | `200 OK` with a result count and pagination fields. The documented request has no search term. |

The two listing records were mapped in memory to draft CKAN entries. Source
IDs gave them distinct names and a title match found both. No CKAN instance was
used. Scheduled access and separate detail retrieval were not verified.

**Original federated catalogue score for `3.1.1.1`:** 2 (Partial Coverage,
provisional). The UI supported search and filters, but the tested API search
returned no matches. Distinct detail pages and external search integration
were not verified.

#### Metadata and detail access

For `3.1.1.4`, **Asset Properties** and **Additional Mobility Properties** for
the two same-title Provider A offers were compared with what opened from each
card in the signed-in Federated Catalogue.

| Field | Provider A source | Federated catalogue |
| --- | --- | --- |
| Title, description, and publisher | Both offers showed the same values. | The detail page showed the same values. |
| Spatial coverage and mobility theme | Both offers showed **Belgium** and **Other**. | The detail page showed the codes for **Belgium** and **Other**. |
| Version | Neither offer showed a version. | The detail page showed `1.0.0`; its source was not verified. |
| Quality description | Only `fla01-quality-test-asset-01` showed one. | The shared detail page did not show a quality description. |

The [API listing](#catalogue-api-results) included both IDs, but the shared
detail request only returned `fla01-cat-test-asset-01`, the one without a
quality description. Direct lookup by asset ID returned `500`, so retention
of the other offer's quality description could not be verified. No filter for
mobility theme or quality information was found, and the full **Other** theme
code returned no search results.

**Original federated catalogue grade:** Not graded. Some profile fields were
visible, but their use in search and listing and the preservation of quality
information were not verified.

#### Sofia pilot evidence

D2.6 Chapter 3.4 documents harvesting and indexing source offers. The
[evidence for test `2.2.5.2`](https://github.com/deployEMDS/technical-documentation/blob/main/tests/data_product_publication/publication/publication_on_federated_data_spaces/test_2_2_5_2/images/evidence-manifest.md)
shows a signed-in catalogue with offers from multiple sources and owner filters
(Figure 10) and the harvested Sofia pedestrian-network points offer opening
with its description, source offer, and terms (Figure 11). This is separate
evidence of discoverability, not a native-offer comparison.


