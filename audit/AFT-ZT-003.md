# AFT-ZT-003: group ownership and expense authorization

## Scope and requirement

Related curriculum: Week 3, Days 16-18; AFT-IAM-003. Live synthetic Entra lab, guided learner execution. Exact execution timestamps and timezone were not captured. Business requirement: aft-learner may manage the dedicated delegation group only during a temporary ownership assignment; Finance membership management remains outside that delegation.

Source: SYLLABUS.md, Week 3; Microsoft group management documentation: https://learn.microsoft.com/en-us/entra/fundamentals/how-to-manage-groups and https://learn.microsoft.com/en-us/entra/identity/users/groups-self-service-management. No formal standards conformity claim.

## Design and evidence

The existing administrator retained ownership of AFT-LAB-Group-Delegation. No directory role was assigned to aft-learner. Temporary ownership was the intended source of membership-management authority. All changes were scoped to synthetic lab identities. Independent recovery remains unresolved; authentication safeguards were unchanged. The business approval was a simulated training authorization, not an actual stakeholder interview.

| Procedure | Expected | Learner-reported observation | Conclusion |
|---|---|---|---|
| Inspect direct group membership on Day 17 | Finance 1, Engineering 1, Submitters 2 | IDs and counts matched; no nextLink; Submitters direct/transitive IDs matched | Effective for inspected membership scope |
| Non-owner learner opens membership controls | No addition permitted through portal | Add members disabled | Portal restriction observed |
| Add learner as test-group owner; learner adds ENG-101 | Addition succeeds | Maya and Sam present; audit identifies learner | Delegated membership change observed |
| Learner opens Finance membership controls | No addition permitted through portal | Add members unavailable | Portal boundary observed |
| Remove temporary ownership; refresh learner session | Management ability removed | Add members disabled again; owner-removal audit found | Portal revocation observed |

Evidence source: notes/week-03-learning-journal.md and learner checkpoint reports. No raw audit exports, exact timestamps or screenshots are retained. Successful writes were observed; negative API requests were not submitted. Portal controls alone do not prove API enforcement.

## Finding, cleanup and limitations

Conclusion: effective for the tested portal ownership scope, with no gap observed in these checks. Broader authorization remains not tested. The test exercised Entra group management through its portal; it did not test ExpenseHub enforcement. Department membership and application intent remain separate. ExpenseHub remains a local policy model, with no live group integration.

Temporary owner removal was completed and retested. Administrator ownership remained; test-group members Maya and Sam were retained. No membership removal or application-session revocation was tested. Removing a group owner was not treated as removing group membership. The risk addressed is unauthorized distribution of access through membership management, but these test groups do not demonstrate actual application exposure.

Next: Day 19 wrong-group assignment troubleshooting; Day 20 integrate the matrix and handover. Overall case remains in progress. This is guided completion, not independently demonstrated proficiency.

## Day 19 follow-up

Learner-reported completion: distinct current/legacy test-group IDs; seeded direct membership identified; Maya added to current and removed from Legacy; original department and submission memberships preserved; both audit events observed. Legacy is empty and current contains Maya. No resource authorization was tested. No raw audit evidence or exact execution time was supplied.

The cause was the instructor's deliberate seed. The scenario illustrates a potential wrong-assignment risk but establishes no actual application exposure. The correction changed only the two test-group membership relationships, preserving the directory objects. This was fully guided and does not demonstrate independent root-cause analysis. Case remains in progress pending Day 20 inventory and handover.
