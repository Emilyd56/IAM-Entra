# Week 1 learning journal

This is a retrospective of guided exercises, based on the learning conversation and repository artifacts. Code and supporting materials were developed with AI assistance. Completion below distinguishes learner-observed outcomes from prepared exercises.

## Day 1: identity fundamentals

- Provisioning creates or updates identities and access assignments.
- Authentication establishes control of an identity; authorization decides whether an action is permitted.
- Accounting/logging records activity where the relevant telemetry exists. Sign-in logs are not a substitute for application action logs.
- HR is authoritative for employment facts. IAM implements approved identity/access changes; application owners and business authorities approve permissions.
- A mover retains their stable employee identifier. Correct department data does not prove obsolete access has been removed.
- An identity provider such as Entra authenticates identities; the relying application must enforce resource and business rules.

```mermaid
flowchart LR
    HR[HR employment facts] --> IAM[IAM lifecycle processes]
    IAM --> ID[Directory identity and assignments]
    Employee[Employee] --> Entra[Entra identity provider]
    Entra --> App[ExpenseHub relying application]
    App --> Rules[Resource and action authorization]
```

Conceptual target architecture only. The directory, identity provider integration, and application above are not deployed by this repository.

## Day 2: synthetic roster

The roster contains 250 fictional employees across Engineering, Product, Security & IT, Finance, HR & Legal, Sales & Marketing, Customer Success, and Leadership. The five starter records were retained when the roster was expanded with generated data.

Stable IDs distinguish people even if names collide or change. `managerId` references another employee's stable ID, not their name. A department transfer updates employment attributes while retaining the employee ID. The department-like prefixes are historical labels, not authoritative current department indicators.

The baseline was checked for department totals, unique IDs, valid manager references, reporting loops, dates, and Active status. The management hierarchy is deliberately simplified.

## Day 3: PowerShell

The learner imported the roster, confirmed 250 records and eight department totals, filtered 20 Finance employees, and ran the saved summary script. The active VS Code terminal was verified as PowerShell 7.7.1 from learner-provided output.

Troubleshooting included using `$PSScriptRoot` in an interactive terminal rather than a saved script, and missing local help files. These are documented in the [command reference](powershell-reference.md).

## Day 4: local authorization

The model separates persona roles/team scopes, expense resource facts, and expected test decisions. Tests cover self-approval denial, team boundaries, helpdesk restrictions, own-record access, claim status, eligibility, and unknown actors/resources/actions.

Evidence:

- The learner ran the expanded harness and observed all 25 cases passing.
- The learner temporarily changed EXP-006 eligibility from false to true while retaining expected results.
- TEST-008 and TEST-016 failed as predicted: approval and approver viewing became allowed.
- The learner restored eligibility to false and confirmed all cases passed again.

This demonstrates local decision-model behavior only. It does not test authentication, token validation, Entra policy, actual resource requests, or persistence of expense actions.

## Day 5: roster troubleshooting completed

A separate practice roster was seeded with one duplicated employee-ID group and one blank department. The learner investigated and repaired it using the clean roster as the authoritative reference for this exercise. The original roster remains unchanged.

| Finding | Evidence and repair |
|---|---|
| ENG-109 appeared twice | Emerson Adams and Finley Adams shared the ID. The clean reference showed Emerson as ENG-109 and Finley as ENG-110. Only Finley's ID was corrected. |
| PRD-110 had no department | The clean reference showed Cameron Carter in Product. The missing department was restored from that record rather than inferred from the ID prefix. |

These were deliberately introduced data defects, not a diagnosed failure of a live HR integration. Duplicate identifiers could cause incorrect identity matching; missing attributes could affect access assignments. A correct total row count alone detects neither problem.

The learner selected each affected object, confirmed a single match, edited it in memory, and exported only the practice CSV. After reimporting the saved file, the learner confirmed 250 records, zero duplicated-ID groups, and zero missing departments. A subsequent repository check confirmed all practice records match the clean reference, including department totals. Git records the two corrected fields and preserves the earlier broken version.

During export, the learner's PowerShell reported that `-NoTypeInformation` is obsolete because type information is omitted by default. This warning did not mean export failed. The reference now uses `Export-Csv -Encoding utf8` for the current terminal.

## Day 6: organization and guided handover completed

Prepared an [evidence index](../evidence/week-01/README.md), [ticket ledger](../tickets/README.md), and [architecture document](../architecture/week-01-identity-model.md). The assistant captured a fresh run of the summary, 25 access tests, and roster comparison with time and source-commit metadata. These captures are distinct from the learner-reported earlier exercises.

The architecture explicitly separates the implemented local model from planned Entra and application integrations. The learner reviewed the file map and completed a supported handover through short explanations and multiple-choice checks. Coaching reinforced that personas define roles, test CSVs define expectations, captured outputs show observations, the evidence index links claims to results, and tickets record purpose and closure.

The learner correctly explained that reloading verifies saved repairs and selected the accurate final summary: synthetic roster and local access model verified; live Entra and application enforcement untested. Day 6 is complete and AFT-IAM-001 is closed for this guided exercise at foundation level. This is not an independently delivered professional handover or practitioner assessment. Optional Day 7 review remains pending.
