# Test Report - 4.2.3.2: Observability / Logging

- **Test ID:** 4.2.3.2
- **Component:** Observability / Logging
- **Responsible:** Carlos (i2CAT)
- **Reviewer:** Carlos
- **Date:** 2026-12-10 16:57:44 UTC
- **Target Namespaces:** `observability`, `edc`, `identity-management`

## Test Results

| Category | Test Case | Status | Details |
| :--- | :--- | :--- | :--- |
| Cluster | K8s Cluster Connectivity | **PASS** | Cluster reachable |
| Observability | Observability Stack Pods | **FAIL** | Only 4/6 pods Running in 'observability' |
| Observability | Observability Services | **PASS** | Services found: observability-elasticsearch(ClusterIP),observability-jaeger(ClusterIP) observability-kibana(ClusterIP),observability-otel-collector(ClusterIP) |
| Observability | K8s Metrics Server (Nodes) | **WARN** | kubectl top nodes unavailable (metrics-server not active) |
| Logging | Logs: provider-controlplane (edc) | **PASS** | Logs active (101 lines), 6 errors in last 100 lines |
| Logging | Logs: provider-dataplane (edc) | **PASS** | Logs active (101 lines), 6 errors in last 100 lines |
| Logging | Logs: provider-identityhub (edc) | **PASS** | Logs active (101 lines), 6 errors in last 100 lines |
| Logging | Logs: provider-nginx-proxy (edc) | **WARN** | Logs active (101 lines), 28 ERROR/Exception lines in last 100 |
| Logging | Logs: provider-uii2connector (edc) | **PASS** | Logs active (10 lines), 0 errors in last 100 lines |
| Logging | Logs: identity-management (identity-management) | **WARN** | Logs active (100 lines), 90 ERROR/Exception lines in last 100 |
| Logging | K8s Warning Events (edc) | **PASS** | 0 Warning events in namespace edc |

## Summary
- **Total Passed:** 7
- **Total Warnings:** 3
- **Total Failed:** 1
- **Overall Status:** COMPLETED WITH ISSUES (REVIEW REQUIRED)
