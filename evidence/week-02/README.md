# Week 2 setup observations

Provenance: sanitized learner reports from the guided portal session. The assistant has not directly inspected the tenant. No screenshots or raw tenant exports are stored here. Actual tenant identifiers, full domains, personal email addresses, IP addresses, credentials, and recovery information are omitted.

| Observation | Reported result | Limit |
|---|---|---|
| Tenant license | Microsoft Entra ID Free, reported by learner | Does not establish the Azure subscription offer |
| Directory overview | Default Directory and initial onmicrosoft.com domain visible | Does not establish subscription offer or license |
| Signup identity | Member and Global Administrator | Reported assigned role; not a full effective-access assessment |
| AFT Lab Learner | Created; assigned directory roles empty | No role assignment is not the same as no permissions |
| Learner first sign-in | Password changed; Authenticator registered | Exact subsequent MFA usage not established |
| Personal signup-account security | Two-step verification enabled | Setting alone does not prove each sign-in's method |
| Fresh administrator sign-in | Passwordless; Azure Portal and directory accessible | Exact passwordless method not identified |
| Security defaults | Enabled, left unchanged | No custom Conditional Access policy tested |
| Azure Portal sign-in log | Success; Authentication Details table empty | Do not infer method or MFA bypass from missing detail |
| Add user audit log | Success; administrator actor; aft-learner target | Evidence of creation, not application authorization |
| Independent emergency recovery | Not implemented or tested | Same-phone methods share a failure dependency |

## Follow-up

Graph exercise observations are recorded in the [Graph reference](../../notes/graph-reference.md). The learner reported 200 OK for sample profile reads, a live aft-learner profile read with matching user Object ID, and basic organization metadata with matching tenant ID and directory name. Raw responses were not retained. User.Read was inspected after consent; this was not a full grant inventory.

Tenant license has been reported as Free. Inspect the Azure subscription offer privately. Record only plan names and relevant limits publicly. Establish and test independent emergency access when suitable authentication is available. Keep the absence of authentication-detail rows recorded unless a later inspection supplies evidence.

## References consulted

- [Find tenant information](https://learn.microsoft.com/en-us/azure/cost-management-billing/manage/find-tenant-id-domain)
- [Create users](https://learn.microsoft.com/en-gb/entra/fundamentals/how-to-create-delete-users)
- [Verify MFA for personal accounts used with Azure](https://learn.microsoft.com/entra/identity/authentication/how-to-mandatory-multifactor-authentication)
- [Emergency access guidance](https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/security-emergency-access)
- [Sign-in event details](https://learn.microsoft.com/en-us/entra/identity/monitoring-health/concept-sign-in-log-activity-details)
