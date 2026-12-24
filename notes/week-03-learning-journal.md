# Week 3 learning journal

## Day 16: assigned security groups

The learner reported completing every creation and verification checkpoint in the guided Entra walkthrough. Three Security groups with Assigned membership were created and inspected:

| Group | Reported direct members | Reported owner |
|---|---|---|
| AFT-DEPT-Finance | Existing FIN-101 account | Existing lab administrator |
| AFT-DEPT-Engineering | Existing ENG-101 account | Existing lab administrator |
| AFT-APP-Expense-Submitters | Existing FIN-101 and ENG-101 accounts | Existing lab administrator |

The checkpoint included inspecting group object IDs, membership and ownership. Raw IDs and screenshots were not supplied to the assistant. This is learner-reported guided completion, not an independently executed verification. No application integration or delegated-change test is claimed. AFT-ZT-003 remains planned and untested; these reported configurations are context for its later tests.

## Day 17

Graph membership reads completed with guidance, as reported by the learner on 2026-12-24. Using the existing administrator in a tenant-targeted Graph Explorer session, the learner confirmed direct-member counts of 1 (Finance), 1 (Engineering), and 2 (Expense Submitters). User object IDs matched the intended existing representatives. Submitters' direct and transitive member IDs matched. Pagination absence was not explicitly confirmed.

The learner confirmed consenting to delegated GroupMember.Read.All. A supplied response showed a user member ID with null profile fields, consistent with limited visibility of member properties. No additional profile permission was needed for the ID comparison. These observations establish administrator-session membership reads, not aft-learner read access, delegated membership-change controls, or ExpenseHub authorization.

Troubleshooting: the personal Microsoft account initially used a personal Graph context and received an MSA-not-supported error. The ordinary learner session encountered insufficient privileges and an admin-approval requirement. Application-wide admin consent subsequently exposed a broad set of unrelated delegated grants; the learner removed them and confirmed the Admin consent table contained only User.Read, openid, and profile before proceeding with scoped membership consent. Tenant-targeted sign-in resolved the personal-context issue. The full final grant inventory and consent scope were not separately rechecked after GroupMember.Read.All consent.

PowerShell fixture validation, foreach/filter reporting, CSV export and re-import remain pending. Day 17 is not yet marked complete. See the Graph reference for the verified sign-in procedure. No raw personal identifiers or authentication URLs are retained here.

## Delivery preference

Use a focused theme and numbered mechanism explanations, followed by concrete hands-on steps. Keep assigned reading alongside the session rather than gating or interrupting the lab. Use Entra practical work where applicable; retain the syllabus's explicit PowerShell and Graph tasks on automation days. Ask for observed outcomes at meaningful checkpoints.
