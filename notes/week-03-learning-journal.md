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

Graph membership reads completed with guidance, as reported by the learner on 2026-12-24. Using the existing administrator in a tenant-targeted Graph Explorer session, the learner confirmed direct-member counts of 1 (Finance), 1 (Engineering), and 2 (Expense Submitters). User object IDs matched the intended existing representatives. Submitters' direct and transitive member IDs matched. The learner subsequently confirmed no @odata.nextLink in any of the membership responses; no additional pages were indicated.

The learner confirmed consenting to delegated GroupMember.Read.All. A supplied response showed a user member ID with null profile fields, consistent with limited visibility of member properties. No additional profile permission was needed for the ID comparison. These observations establish administrator-session membership reads, not aft-learner read access, delegated membership-change controls, or ExpenseHub authorization.

Troubleshooting: the personal Microsoft account initially used a personal Graph context and received an MSA-not-supported error. The ordinary learner session encountered insufficient privileges and an admin-approval requirement. Application-wide admin consent subsequently exposed a broad set of unrelated delegated grants; the learner removed them and confirmed the Admin consent table contained only User.Read, openid, and profile before proceeding with scoped membership consent. Tenant-targeted sign-in resolved the personal-context issue. The full final grant inventory and consent scope were not separately rechecked after GroupMember.Read.All consent.

The learner reported successful PowerShell fixture validation: four expected membership rows each matched exactly one roster identity; the invalid-identity filter returned no rows; the Submitters filter returned two rows; CSV export to a temporary local file and re-import returned four rows. This was local expected-membership validation, separate from the live Graph reads. Day 17 is complete with guidance, not an independent proficiency demonstration. See the Graph reference for the verified sign-in procedure. No raw personal identifiers or authentication URLs are retained here.

## Delivery preference

Use a focused theme and numbered mechanism explanations, followed by concrete hands-on steps. Keep assigned reading alongside the session rather than gating or interrupting the lab. Use Entra practical work where applicable; retain the syllabus's explicit PowerShell and Graph tasks on automation days. Ask for observed outcomes at meaningful checkpoints.

## Day 18: group ownership and delegated membership changes

Completed with guidance, based on learner reports. In the live Entra lab, AFT-LAB-Group-Delegation initially contained Maya and was owned by the existing administrator. The group has no planned application or resource assignments.

| Check | Observed |
|---|---|
| aft-learner before ownership | Add members disabled |
| aft-learner after being added as owner | Successfully added ENG-101 (Sam) |
| aft-learner against AFT-DEPT-Finance | Add members unavailable |
| Test-group membership | Maya and Sam present |
| Member-addition audit | Learner confirmed aft-learner as actor |
| Administrator removes temporary aft-learner ownership | Completed; administrator retained as owner |
| Fresh learner session after removal | Add members disabled again |
| Owner-removal audit | Learner confirmed event appeared |

The temporary delegation ended. Maya and Sam remain members of the test group. Negative results establish portal restrictions, not submitted API denials. The successful member addition and audit observation establish a live delegated operation. No application authorization or enterprise-wide control effectiveness is claimed. Audit timestamps and screenshots were not supplied; the evidence is learner-reported. See ../audit/AFT-ZT-003.md for the scoped assessment.

## Day 19: correction of a seeded wrong-group assignment

All checkpoints passed according to the learner. AFT-LAB-Expense-Submitters and AFT-LAB-Expense-Submitters-Legacy had distinct object IDs. Maya was initially a direct member of Legacy and absent from the current test group. The learner added Maya to the current test group and removed her from Legacy. Current contains Maya; Legacy is empty. Existing Finance and Expense Submitters memberships remained unchanged. Both addition and removal audit events were observed. The two test groups were retained for Day 20.

This was a deliberately seeded live directory exercise, not a production incident or application-access test. The instructor disclosed the error and prescribed the correction. It demonstrates guided membership editing, ID comparison and verification, not independent troubleshooting. The learner reported little new learning because the steps repeated familiar operations. Further troubleshooting proficiency remains to be demonstrated; do not inflate this exercise into an independent investigation.
