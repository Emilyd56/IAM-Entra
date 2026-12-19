# AFT-IAM-001: workforce identity model and local baseline

| Field | Value |
|---|---|
| Requester | HR and Security, simulated stakeholders |
| Owner | Learner acting as IAM engineer |
| Intended reviewers | HR for employment facts; Security and application/Finance owners for modeled access rules |
| Approval record | No external approval obtained; requirements are exercise assumptions |
| Scope | Synthetic CSV records, local PowerShell scripts, and documentation |
| Status | Closed for the guided Week 1 exercise; foundation level |

## Business requirement

Establish a shared identity model before tenant configuration. Represent 250 employees with stable identifiers, current departments, and manager relationships. Model who may view, submit, or approve expenses, including team scope and no self-approval.

## Expected outcomes

- 250 unique employee IDs and the eight planned department totals.
- Explicit roles and resource facts used to evaluate access.
- Allowed and denied cases tested independently of their expected answers.
- Seeded data defects corrected only in the practice roster and verified after persistence.
- Evidence and architecture distinguish current local implementation from future Entra/application work.

## Work and findings

| Activity | Observed result |
|---|---|
| Roster creation and summary | 250 records and correct department totals |
| Local authorization fixture | 25 expected decisions match the implementation |
| Eligibility experiment | Learner reported two expected failures, followed by all cases passing after restoration |
| Duplicate-ID investigation | Finley Adams incorrectly shared ENG-109 with Emerson Adams; authoritative fixture identified Finley as ENG-110 |
| Missing-department investigation | Cameron Carter, PRD-110, had a blank department; authoritative fixture confirmed Product |
| Saved repair verification | Learner reported 250/0/0 after reload; assistant subsequently verified full baseline equality |

The data defects were deliberately seeded in a local practice file. No upstream HR synchronization failure has been inferred or investigated.

## Evidence and architecture

- [Evidence index and reproducible checks](../evidence/week-01/README.md)
- [Current implementation and target architecture](../architecture/week-01-identity-model.md)
- [Learning journal](../notes/week-01-learning-journal.md)

## Recovery and rollback

Before an exercise edit, preserve the current file in Git or a separate local copy. Use `git diff -- <file>` to inspect changes. For this practice-only repair, Git history preserves both the seeded and repaired states; reconstruct an earlier state in a separate practice file if needed, leaving the clean baseline intact. Do not reset the repository or overwrite unrelated work to undo one exercise.

The access function does not change expense state, so there are no resource-side actions to roll back. No tenant settings were modified.

## Remaining work and closure

- [x] Organize the local artifacts and capture fresh verification output.
- [x] Document current and planned architecture separately.
- [x] Learner reviews the evidence and identity/access flow with guided questions.
- [x] Learner completes a supported handover covering built artifacts, verification, limits, and next steps.
- [x] Record reviewer outcome, completion status, and proficiency after the handover.

The learner described the roster and repairs in their own words, explained why reloading verifies persistence, and completed multiple-choice checks distinguishing roles, results, evidence, and planned architecture. The handover required coaching on expected versus observed results and local-model versus live-service claims. Outcome: guided foundation-level completion, not independent practitioner or engineering proficiency. This closes the local learning exercise, not a production change or external stakeholder approval. Optional Day 7 review remains available.
