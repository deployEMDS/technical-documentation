# Test Report - 2.1.1.3: Connector and Data Planes

- **Phase:** Integration phase assessment of the EMDS final technical infrastructure
- **Quality Attributes:** Compatibility, Reliability
- **Responsible:** Carlos (i2CAT)
- **Reviewer:** Wilhelm
- **Date:** 2026-12-10 16:53:59 UTC
- **Target Endpoint:** `http://87.106.107.35`
- **Namespace:** `edc`

## Test Results

| Attribute | Test Case | Status | Details |
| :--- | :--- | :--- | :--- |
| Reliability | K8s Cluster Connectivity | **PASS** | Namespace 'edc' reachable |
| Reliability | Pod Health: provider-controlplane | **PASS** | Status=Running, Ready=1/1, Restarts=0 |
| Reliability | Pod Health: provider-dataplane | **PASS** | Status=Running, Ready=1/1, Restarts=0 |
| Reliability | Pod Health: provider-connector-db | **PASS** | Status=Running, Ready=1/1, Restarts=0 |
| Reliability | Pod Health: provider-nginx-proxy | **PASS** | Status=Running, Ready=1/1, Restarts=0 |
| Reliability | Pod Health: provider-http-server | **PASS** | Status=Running, Ready=1/1, Restarts=0 |
| Compatibility | DID Web Resolution | **PASS** | HTTP 200, DID did:web:87.106.107.35 verified |
| Compatibility | DSP Endpoint Reachability | **FAIL** | Unreachable or 5xx (HTTP 301) |
| Compatibility | Data Sink Reachability | **PASS** | HTTP 405 at http://87.106.107.35/save_data |
| Compatibility | EMDS Protocol Alignment (UI Config) | **PASS** | HTTP 200, Dataspace Protocol 2024-1 configured |
| Compatibility | Control-Data Plane Registration (v3) | **PASS** | HTTP 200 via proxy, Data Plane registered |

## Summary
- **Total Passed:** 10
- **Total Failed:** 1
- **Overall Status:** COMPLETED WITH ISSUES (REVIEW REQUIRED)
