# Week 1 identity architecture

## Implemented: local model

```mermaid
flowchart TD
    HR["Synthetic HR roster: employment facts"] --> Summary["Roster summary and validation"]
    Practice["Practice roster: repaired exercise copy"] --> Compare["Compare against clean baseline"]
    HR --> Compare
    Personas["Persona fixture: role and approval team"] --> Decision["PowerShell access decision function"]
    Expenses["Expense fixture: owner, status, eligibility"] --> Decision
    Tests["Test fixture: actor, action, expense ID"] --> Decision
    Decision --> Actual["Actual Allow or Deny"]
    Tests --> Expected["Expected decision"]
    Actual --> Harness["Compare actual with expected"]
    Expected --> Harness
    Summary --> Evidence["Captured output and evidence index"]
    Compare --> Evidence
    Harness --> Evidence
```

The test harness passes only request fields into the function, alongside the independent persona and expense fixtures. It uses the expected decision afterward for comparison. The HR roster is not automatically synchronized with persona permissions; changing a department in the roster does not update the persona fixture.

## Planned: identity provider and protected application

```mermaid
flowchart LR
    HR["HR: authoritative employment facts"] -.-> IAM["IAM lifecycle processes"]
    IAM -.-> Directory["Entra: identities and assignments"]
    Employee["Employee"] -.-> IdP["Entra: authentication"]
    Directory -.-> IdP
    IdP -.-> App["ExpenseHub: validated identity context"]
    App -.-> Rules["Application roles, team scope, ownership and claim rules"]
    Rules -.-> Resource["Protected expense action"]
    Resource -.-> Logs["Application action audit"]
```

Dashed arrows are planned conceptual relationships, not deployed integrations or exact protocol exchanges. Entra sign-in and directory audit telemetry will complement application action logs when those components exist.

## Identity-to-resource boundary

| Stage | Current local exercise | Planned implementation |
|---|---|---|
| Principal | Synthetic actor ID supplied by a test | Authenticated user or workload principal |
| Credential | None | Supported authentication method |
| Token | None | Protocol-specific token or assertion validated by the relying application/API |
| Policy and grants | Local persona role, approval-team scope, and explicit business conditions | Reviewed assignments and resource-side enforcement |
| Resource/action | Expense fixture and decision result | Protected expense record and actual operation |
| Evidence | Local outputs and Git history | Identity telemetry plus application action evidence |

Anyone able to edit the local files can change the modeled identities, permissions, and expected results. This is a testing boundary, not an authentication or enforcement boundary. No secrets or real employee data are used.

## Decisions and responsibility

- HR owns employment facts; stable IDs persist across name and department changes.
- IAM implements approved lifecycle changes. Application owners and Finance define the business access rules.
- Department membership alone does not create an approver role.
- Owners can view their own claims. Approver access to other claims is limited to submitted, eligible claims in the assigned team.
- Self-approval is denied, even with an otherwise valid approver role.
- Unknown or unsupported requests default to denial.
- Source and expected-test data remain separate so the function cannot simply echo the answer key.

The local fixtures simplify team membership to the owner's current persona team. Historical expense ownership, department transfers, live grants, session behavior, and real policy enforcement require further design and tests in later weeks.

## Monitoring and recovery

The harness reports actual versus expected results and fails the run on mismatches. Captured output provides point-in-time local evidence, not continuous monitoring. Git history and the clean baseline support scoped recovery of practice files; see the [ticket](../tickets/AFT-IAM-001.md) for the recovery approach.
