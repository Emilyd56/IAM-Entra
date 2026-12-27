# IAM-Entra : Learning in Public

A 32-week Zero Trust IAM engineering and assessment apprenticeship using Microsoft Entra ID, built around **Asterlock Financial Technologies**, a fictional 250-employee fintech.

**Objective:** learn to justify, implement, investigate and assess identity access controls using Zero Trust principles, building an evidence-based portfolio alongside SC-300, CCZT and planned Okta certification preparation.

**Pace:** approximately 12–15 hours per week. Progress is competency-based: repeat exercises when needed. This is one evolving company simulation, not a reset each week.

The curriculum progresses from synthetic local data and PowerShell models to tenant administration, application integration, governance, automation, and identity security. Exercises are guided and developed with AI assistance. Linked evidence distinguishes local simulations from live implementations; completed checkboxes reflect learning activities, not production experience.

**Full curriculum:** [Zero Trust IAM syllabus](SYLLABUS.md). Weeks 1 and 2 retain their original work and completion status. From Week 3, each week includes selected NIST readings, a security question and an assessment deliverable. Lessons come before labs; concept-only sessions use worked examples when no practical change is needed.

## Condensed syllabus and daily progress

Checked = completed learning activity. Unchecked = pending or in progress. Sunday reviews are optional. Days follow the original syllabus numbering. Live implementations, simulations, and untested features will be labeled in linked evidence.

Each week follows **learn → build → automate → test → troubleshoot → assess and integrate**, with an optional review day. Practical sessions begin with an explanatory lesson and then a complete lab walkthrough. See the [assessment template](curriculum/assessment-template.md) and [assessment register](curriculum/assessment-register.md).

### Phase I : Workforce identity foundations (Weeks 1–8)

<details open>
<summary>Week 1 · IAM fundamentals and enterprise architecture</summary>

- [x] **Day 1:** IAM vocabulary and identity flow
- [x] **Day 2:** Build the 250-person roster and responsibilities
- [x] **Day 3:** Read and summarize the roster with PowerShell
- [x] **Day 4:** Model and test allowed and denied access
- [x] **Day 5:** Investigate duplicate IDs and missing departments
- [x] **Day 6:** Integrate repository, ticket ledger, architecture and handover
- [ ] **Day 7:** Optional: explain concepts and review gaps

Evidence: [learning journal](notes/week-01-learning-journal.md), [command reference](notes/powershell-reference.md), [roster script](scripts/Get-RosterSummary.ps1), and [25 access tests](fixtures/access-tests.csv).

</details>

<details>
<summary>Week 2 · Entra tenant, directory and identity objects</summary>

- [x] **Day 8:** Tenant and object concepts
- [ ] **Day 9:** Set up isolated tenant and emergency access
- [ ] **Day 10:** Read directory metadata with Graph
- [ ] **Day 11:** Test scoped directory access and recovery
- [ ] **Day 12:** Correct a user attribute mismatch
- [ ] **Day 13:** Document tenant baseline and licensing
- [ ] **Day 14:** Optional: review identity object concepts

Evidence: [Week 2 learning journal](notes/week-02-learning-journal.md), [setup observations](evidence/week-02/README.md), and [AFT-IAM-002](tickets/AFT-IAM-002.md). Tenant bootstrap is partially implemented; independent emergency recovery remains unresolved. Day 9 remains unchecked.

</details>

<details>
<summary>Week 3 · Users, groups and organizational structure</summary>

Zero Trust assessment: Group purpose/owner/member matrix and first control assessment. [Reading and daily plan](SYLLABUS.md#week-3--users-groups-and-organizational-structure).

- [ ] **Day 15:** Zero Trust access decisions, users, groups and ownership
- [x] **Day 16:** Build department and app-access groups (guided; learner-reported, see Week 3 journal)
- [x] **Day 17:** Report membership with PowerShell and Graph (guided; learner-reported, see Week 3 journal)
- [x] **Day 18:** Assess membership authority and permitted/denied group changes
- [x] **Day 19:** Correct a wrong group assignment (guided configuration exercise; independent troubleshooting not demonstrated)
- [ ] **Day 20:** Publish group/owner matrix and first control assessment
- [ ] **Day 21:** Optional: explain membership sources

</details>

<details>
<summary>Week 4 · PowerShell and Microsoft Graph foundations</summary>

Zero Trust assessment: Read-permission inventory and reproducible collection report. [Reading and daily plan](SYLLABUS.md#week-4--powershell-and-microsoft-graph-foundations).

- [ ] **Day 22:** REST, JSON and Graph permissions
- [ ] **Day 23:** Connect with scoped read permissions
- [ ] **Day 24:** Build roster and inventory functions
- [ ] **Day 25:** Test dry run and repeat provisioning
- [ ] **Day 26:** Diagnose input or permission errors
- [ ] **Day 27:** Document scripts and permission scopes
- [ ] **Day 28:** Optional: repeat Graph reads independently

</details>

<details>
<summary>Week 5 · RBAC, administrative units and effective authorization</summary>

Zero Trust assessment: Scoped administration finding with before/after operation tests. [Reading and daily plan](SYLLABUS.md#week-5--rbac-administrative-units-and-effective-authorization).

- [ ] **Day 29:** Roles, scopes and effective access
- [ ] **Day 30:** Configure scoped administrative delegation
- [ ] **Day 31:** Inventory roles and direct grants
- [ ] **Day 32:** Test allowed and denied operations
- [ ] **Day 33:** Diagnose an unexpected access path
- [ ] **Day 34:** Document role scope and access evidence
- [ ] **Day 35:** Optional: explain effective authorization

</details>

<details>
<summary>Week 6 · Authentication, MFA and passwordless access</summary>

Zero Trust assessment: Authentication assurance and recovery assessment. [Reading and daily plan](SYLLABUS.md#week-6--authentication-mfa-and-passwordless-access).

- [ ] **Day 36:** Authentication methods and recovery
- [ ] **Day 37:** Enroll a test employee and plan recovery
- [ ] **Day 38:** Inventory method types and coverage
- [ ] **Day 39:** Test sign-in and recovery
- [ ] **Day 40:** Recover a lost factor with identity verification
- [ ] **Day 41:** Document rollout and recovery policy
- [ ] **Day 42:** Optional: distinguish enrollment from use

</details>

<details>
<summary>Week 7 · Conditional Access</summary>

Zero Trust assessment: Conditional Access decision matrix and exclusion register. [Reading and daily plan](SYLLABUS.md#week-7--conditional-access).

- [ ] **Day 43:** Conditional Access decisions
- [ ] **Day 44:** Pilot scoped policies with report-only
- [ ] **Day 45:** Inventory policy targets and exclusions
- [ ] **Day 46:** Compare predicted and observed outcomes
- [ ] **Day 47:** Investigate an unexpected block
- [ ] **Day 48:** Document rollout and rollback evidence
- [ ] **Day 49:** Optional: predict policy applicability

</details>

<details>
<summary>Week 8 · Device identities, session security and Intune</summary>

Zero Trust assessment: Device/session assessment with observed timing and limitations. [Reading and daily plan](SYLLABUS.md#week-8--device-identities-session-security-and-intune).

- [ ] **Day 50:** Device identity and session concepts
- [ ] **Day 51:** Model or enroll dedicated test devices
- [ ] **Day 52:** Report ownership, join and compliance
- [ ] **Day 53:** Test device and session boundaries
- [ ] **Day 54:** Investigate noncompliance
- [ ] **Day 55:** Document device architecture and recovery
- [ ] **Day 56:** Optional: explain session limits

</details>

### Phase II : Applications and hybrid identity (Weeks 9–15)

<details>
<summary>Week 9 · SAML and enterprise SSO</summary>

Zero Trust assessment: Federation trust inventory and SSO versus authorization findings. [Reading and daily plan](SYLLABUS.md#week-9--saml-and-enterprise-sso).

- [ ] **Day 57:** SAML flow and trust
- [ ] **Day 58:** Integrate ExpenseHub SAML test app
- [ ] **Day 59:** Inventory app identifiers and certificates
- [ ] **Day 60:** Test assignment and separate resource rules
- [ ] **Day 61:** Repair claim or identifier mismatch
- [ ] **Day 62:** Document SSO and rollover plan
- [ ] **Day 63:** Optional: explain assertion validation

</details>

<details>
<summary>Week 10 · OAuth 2.0</summary>

Zero Trust assessment: OAuth grant assessment and scoped resource-access tests. [Reading and daily plan](SYLLABUS.md#week-10--oauth-20).

- [ ] **Day 64:** OAuth roles and grant flows
- [ ] **Day 65:** Register scoped test client and API
- [ ] **Day 66:** Report redacted claims and permissions
- [ ] **Day 67:** Test delegated and app-only boundaries
- [ ] **Day 68:** Repair token-acquisition configuration
- [ ] **Day 69:** Document flows and least privilege
- [ ] **Day 70:** Optional: explain scopes and PKCE

</details>

<details>
<summary>Week 11 · OpenID Connect and API authorization</summary>

Zero Trust assessment: ExpenseHub protected-action allow/deny matrix. [Reading and daily plan](SYLLABUS.md#week-11--openid-connect-and-api-authorization).

- [ ] **Day 71:** OIDC and API authorization
- [ ] **Day 72:** Build portal and protected test API
- [ ] **Day 73:** Create persona request harness
- [ ] **Day 74:** Test roles, audience and self-approval denial
- [ ] **Day 75:** Diagnose authentication vs authorization failure
- [ ] **Day 76:** Document resource enforcement evidence
- [ ] **Day 77:** Optional: explain ID vs access tokens

</details>

<details>
<summary>Week 12 · App registrations, service principals and consent</summary>

Zero Trust assessment: Application grant and ownership assessment. [Reading and daily plan](SYLLABUS.md#week-12--app-registrations-service-principals-and-consent).

- [ ] **Day 78:** App objects and service principals
- [ ] **Day 79:** Review a scoped reporting integration
- [ ] **Day 80:** Inventory actual grants and owners
- [ ] **Day 81:** Test calls within and outside granted scope
- [ ] **Day 82:** Review excessive or missing consent
- [ ] **Day 83:** Publish application permission inventory
- [ ] **Day 84:** Optional: distinguish requested and granted rights

</details>

<details>
<summary>Week 13 · SCIM and application provisioning</summary>

Zero Trust assessment: Provisioning lifecycle assessment with downstream verification. [Reading and daily plan](SYLLABUS.md#week-13--scim-and-application-provisioning).

- [ ] **Day 85:** SCIM and lifecycle provisioning
- [ ] **Day 86:** Configure a test integration or mock
- [ ] **Day 87:** Validate mapping and reconcile state
- [ ] **Day 88:** Test create, update and deactivate
- [ ] **Day 89:** Investigate missing target provisioning
- [ ] **Day 90:** Document data flow and retry behavior
- [ ] **Day 91:** Optional: distinguish SSO from provisioning

</details>

<details>
<summary>Week 14 · On-premises Active Directory</summary>

Zero Trust assessment: AD delegation and policy-scope assessment. [Reading and daily plan](SYLLABUS.md#week-14--on-premises-active-directory).

- [ ] **Day 92:** AD DS, DNS and Group Policy
- [ ] **Day 93:** Build isolated directory lab or fixture
- [ ] **Day 94:** Inventory AD identities and groups
- [ ] **Day 95:** Test share access and scoped policy
- [ ] **Day 96:** Diagnose domain sign-in problems
- [ ] **Day 97:** Document directory topology
- [ ] **Day 98:** Optional: compare AD DS and Entra

</details>

<details>
<summary>Week 15 · Entra Connect, Cloud Sync and hybrid identity</summary>

Zero Trust assessment: Source-authority matrix and hybrid lifecycle assessment. [Reading and daily plan](SYLLABUS.md#week-15--entra-connect-cloud-sync-and-hybrid-identity).

- [ ] **Day 99:** Synchronization and source authority
- [ ] **Day 100:** Pilot scoped hybrid sync or simulation
- [ ] **Day 101:** Reconcile AD and Entra records
- [ ] **Day 102:** Test matching and attribute updates
- [ ] **Day 103:** Investigate missing or mismatched identity
- [ ] **Day 104:** Document hybrid architecture and rollback
- [ ] **Day 105:** Optional: explain source anchors

</details>

### Phase III : Identity governance (Weeks 16–20)

<details>
<summary>Week 16 · Joiner, mover and leaver lifecycle</summary>

Zero Trust assessment: Joiner/mover/leaver control assessment. [Reading and daily plan](SYLLABUS.md#week-16--joiner-mover-and-leaver-lifecycle).

- [ ] **Day 106:** Joiner, mover and leaver transitions
- [ ] **Day 107:** Model hires, transfer and termination
- [ ] **Day 108:** Automate validated lifecycle operations
- [ ] **Day 109:** Test new and removed resource access
- [ ] **Day 110:** Investigate access after termination
- [ ] **Day 111:** Document timing, exceptions and evidence
- [ ] **Day 112:** Optional: distinguish removal mechanisms

</details>

<details>
<summary>Week 17 · Entitlement management</summary>

Zero Trust assessment: Entitlement approval/expiry assessment. [Reading and daily plan](SYLLABUS.md#week-17--entitlement-management).

- [ ] **Day 113:** Catalogs and access packages
- [ ] **Day 114:** Build time-limited project access
- [ ] **Day 115:** Inventory entitlements and expiry
- [ ] **Day 116:** Test approvals, denials and expiry
- [ ] **Day 117:** Investigate residual direct grants
- [ ] **Day 118:** Document approval and separation of duties
- [ ] **Day 119:** Optional: explain package vs assignment

</details>

<details>
<summary>Week 18 · Access reviews and external identities</summary>

Zero Trust assessment: Guest access review and sponsor assessment. [Reading and daily plan](SYLLABUS.md#week-18--access-reviews-and-external-identities).

- [ ] **Day 120:** External identity and reviews
- [ ] **Day 121:** Scope test guest and review workflow
- [ ] **Day 122:** Report sponsors, activity and expiry
- [ ] **Day 123:** Test guest access and review removals
- [ ] **Day 124:** Investigate former contractor access
- [ ] **Day 125:** Document trust and offboarding
- [ ] **Day 126:** Optional: explain invitation vs entitlement

</details>

<details>
<summary>Week 19 · Privileged Identity Management</summary>

Zero Trust assessment: Privileged-access assessment and standing-access register. [Reading and daily plan](SYLLABUS.md#week-19--privileged-identity-management).

- [ ] **Day 127:** Eligible and active privilege
- [ ] **Day 128:** Pilot scoped PIM activation
- [ ] **Day 129:** Inventory privileged assignments
- [ ] **Day 130:** Test before, during and after activation
- [ ] **Day 131:** Diagnose role-plane or scope mismatch
- [ ] **Day 132:** Document privilege and recovery evidence
- [ ] **Day 133:** Optional: explain PIM limits

</details>

<details>
<summary>Week 20 · Enterprise identity architecture and practitioner assessment</summary>

Zero Trust assessment: Workforce Zero Trust IAM assessment and practitioner checkpoint. [Reading and daily plan](SYLLABUS.md#week-20--enterprise-identity-architecture-and-practitioner-assessment).

- [ ] **Day 134:** Review implemented architecture
- [ ] **Day 135:** Demonstrate independent directory operations
- [ ] **Day 136:** Write a small safe automation script
- [ ] **Day 137:** Retest SSO and resource permissions
- [ ] **Day 138:** Solve terminated-user access case
- [ ] **Day 139:** Complete practitioner rubric and workforce portfolio
- [ ] **Day 140:** Optional: assess certification gaps

</details>

### Phase IV : Identity engineering (Weeks 21–27)

<details>
<summary>Week 21 · Identity logging and monitoring</summary>

Zero Trust assessment: Logging coverage assessment and event provenance map. [Reading and daily plan](SYLLABUS.md#week-21--identity-logging-and-monitoring).

- [ ] **Day 141:** Identity log types and coverage
- [ ] **Day 142:** Configure budgeted collection or fixtures
- [ ] **Day 143:** Create identity activity report
- [ ] **Day 144:** Verify expected telemetry
- [ ] **Day 145:** Investigate post-termination activity
- [ ] **Day 146:** Document retention and coverage gaps
- [ ] **Day 147:** Optional: distinguish sign-in and resource logs

</details>

<details>
<summary>Week 22 · KQL and identity threat detection</summary>

Zero Trust assessment: Identity investigation with tested detection logic. [Reading and daily plan](SYLLABUS.md#week-22--kql-and-identity-threat-detection).

- [ ] **Day 148:** KQL and detection concepts
- [ ] **Day 149:** Build baseline detection queries
- [ ] **Day 150:** Automate event triage reports
- [ ] **Day 151:** Measure matches and false positives
- [ ] **Day 152:** Investigate application permission alert
- [ ] **Day 153:** Publish detection pack and runbook
- [ ] **Day 154:** Optional: perform an independent query

</details>

<details>
<summary>Week 23 · Non-human identities and application credentials</summary>

Zero Trust assessment: Non-human identity inventory and risk assessment. [Reading and daily plan](SYLLABUS.md#week-23--non-human-identities-and-application-credentials).

- [ ] **Day 155:** Non-human identities and credentials
- [ ] **Day 156:** Inspect scoped app-only reporting job
- [ ] **Day 157:** Inventory ownership and credential expiry
- [ ] **Day 158:** Test permissions and credential rotation
- [ ] **Day 159:** Diagnose rotation failure
- [ ] **Day 160:** Document NHI lifecycle and risks
- [ ] **Day 161:** Optional: explain app-only authority

</details>

<details>
<summary>Week 24 · Managed identities, Azure RBAC and Key Vault</summary>

Zero Trust assessment: Managed-identity resource-access assessment. [Reading and daily plan](SYLLABUS.md#week-24--managed-identities-azure-rbac-and-key-vault).

- [ ] **Day 162:** Managed identity and Azure role planes
- [ ] **Day 163:** Create scoped disposable resource or fixture
- [ ] **Day 164:** Report principal and resource role scope
- [ ] **Day 165:** Test data-plane permissions
- [ ] **Day 166:** Diagnose authenticated but denied workload
- [ ] **Day 167:** Document architecture and cleanup
- [ ] **Day 168:** Optional: distinguish management and data access

</details>

<details>
<summary>Week 25 · Workload identity federation and CI/CD</summary>

Zero Trust assessment: CI/CD federation assessment and context test matrix. [Reading and daily plan](SYLLABUS.md#week-25--workload-identity-federation-and-cicd).

- [ ] **Day 169:** Federated issuer, subject and audience
- [ ] **Day 170:** Configure restricted GitHub trust
- [ ] **Day 171:** Report federation and deployment scope
- [ ] **Day 172:** Test matching and rejected contexts
- [ ] **Day 173:** Diagnose exchange vs resource failure
- [ ] **Day 174:** Document trust boundaries and rollback
- [ ] **Day 175:** Optional: explain token exchange

</details>

<details>
<summary>Week 26 · Advanced PowerShell and Graph automation</summary>

Zero Trust assessment: Automation control assessment and regression suite. [Reading and daily plan](SYLLABUS.md#week-26--advanced-powershell-and-graph-automation).

- [ ] **Day 176:** Graph paging, delta and retries
- [ ] **Day 177:** Refactor reusable inventory modules
- [ ] **Day 178:** Add dry run, retry and checkpoint logic
- [ ] **Day 179:** Test malformed input and partial failure
- [ ] **Day 180:** Recover an incomplete onboarding batch
- [ ] **Day 181:** Document modules and permissions
- [ ] **Day 182:** Optional: write an independent function

</details>

<details>
<summary>Week 27 · Terraform and IAM as code</summary>

Zero Trust assessment: Configuration drift and continuous-assessment portfolio. [Reading and daily plan](SYLLABUS.md#week-27--terraform-and-iam-as-code).

- [ ] **Day 183:** Terraform state and desired configuration
- [ ] **Day 184:** Define a supported IAM subset
- [ ] **Day 185:** Validate configuration and compare drift
- [ ] **Day 186:** Test repeat plans and drift detection
- [ ] **Day 187:** Reconcile an unintended manual change
- [ ] **Day 188:** Publish automation portfolio and recovery
- [ ] **Day 189:** Optional: explain IaC limits

</details>

### Phase V : AI-agent identity (Weeks 28–29)

<details>
<summary>Week 28 · Microsoft Entra Agent ID</summary>

Zero Trust assessment: Agent identity ownership and lifecycle assessment. [Reading and daily plan](SYLLABUS.md#week-28--microsoft-entra-agent-id).

- [ ] **Day 190:** Agent identity types and availability
- [ ] **Day 191:** Model agent registry and scoped identities
- [ ] **Day 192:** Validate sponsors, tools and grants
- [ ] **Day 193:** Test attribution and resource boundaries
- [ ] **Day 194:** Narrow an excessive agent request
- [ ] **Day 195:** Document agent lifecycle and constraints
- [ ] **Day 196:** Optional: distinguish Agent ID from app mocks

</details>

<details>
<summary>Week 29 · Agent delegation, tool authorization and governance</summary>

Zero Trust assessment: Agent tool authorization and human-approval matrix. [Reading and daily plan](SYLLABUS.md#week-29--agent-delegation-tool-authorization-and-governance).

- [ ] **Day 197:** Delegation and tool authorization
- [ ] **Day 198:** Define read and draft vs approval boundaries
- [ ] **Day 199:** Build agent action test harness
- [ ] **Day 200:** Test allowed and forbidden tool actions
- [ ] **Day 201:** Reject unauthorized action from untrusted content
- [ ] **Day 202:** Document delegation and containment
- [ ] **Day 203:** Optional: explain resource-side enforcement

</details>

### Phase VI : Identity security auditing (Weeks 30–32)

<details>
<summary>Week 30 · Identity security assessment and effective permission graphs</summary>

Zero Trust assessment: Risk-ranked identity assessment with validated findings. [Reading and daily plan](SYLLABUS.md#week-30--identity-security-assessment-and-effective-permission-graphs).

- [ ] **Day 204:** Effective permission relationships
- [ ] **Day 205:** Collect lab metadata and baseline checks
- [ ] **Day 206:** Report ownership, grants and scope
- [ ] **Day 207:** Verify findings with independent evidence
- [ ] **Day 208:** Remediate unnecessary indirect authority
- [ ] **Day 209:** Publish risk-ranked assessment
- [ ] **Day 210:** Optional: compare compliance and reachable access

</details>

<details>
<summary>Week 31 · Identity incident response</summary>

Zero Trust assessment: Identity incident report and containment/recovery tests. [Reading and daily plan](SYLLABUS.md#week-31--identity-incident-response).

- [ ] **Day 211:** Identity incident response concepts
- [ ] **Day 212:** Prepare harmless tabletop incident
- [ ] **Day 213:** Correlate grants and activity timeline
- [ ] **Day 214:** Test containment and residual sessions
- [ ] **Day 215:** Investigate access after disablement
- [ ] **Day 216:** Document restoration and incident findings
- [ ] **Day 217:** Optional: explain revocation mechanisms

</details>

<details>
<summary>Week 32 · Enterprise IAM audit and engineering handover</summary>

Zero Trust assessment: Final Zero Trust IAM assessment, remediation portfolio and handover. [Reading and daily plan](SYLLABUS.md#week-32--enterprise-iam-audit-and-engineering-handover).

- [ ] **Day 218:** Audit scope and evidence quality
- [ ] **Day 219:** Retest workforce and application controls
- [ ] **Day 220:** Run inventory and automation checks
- [ ] **Day 221:** Retest workload and agent controls
- [ ] **Day 222:** Remediate and retest three findings
- [ ] **Day 223:** Deliver final portfolio, audit and handover
- [ ] **Day 224:** Optional: reflect and plan specialization

</details>

## Portfolio milestones

| Milestone | Target |
|---|---|
| Workforce identity portfolio and independent practitioner checkpoint | Week 20; begin job applications when competencies are demonstrated |
| Identity engineering and automation portfolio | Week 27 |
| Identity security, audit, and engineering handover | Week 32 |

Each milestone requires evidence, explanation, troubleshooting, and clear live-versus-simulated status. Premium features depend on lab entitlement and budget; unavailable service behavior remains untested. SC-300 exam timing depends on readiness, including workload identity coverage.

## Run the lab

Use PowerShell 7 from the repository root. No cloud credentials or third-party PowerShell modules are required.

```powershell
.\scripts\Get-RosterSummary.ps1
.\scripts\Test-ExpenseAccess.ps1
```

Expected results:

- Roster: **250 employees across eight departments**.
- Access model: **25/25 tests passed**.

Both scripts read local files. An `Allow` decision does not actually submit or approve an expense. The test runner reports an error if a decision differs from its expected result.

## Explore the work

- [PowerShell reference](notes/powershell-reference.md): commands, explanations, and troubleshooting notes.
- [Microsoft Graph reference](notes/graph-reference.md): sample and live read requests, permission scope, and observed results.
- [Week 1 learning journal](notes/week-01-learning-journal.md): concepts, exercises, evidence, and open work.
- [Week 1 evidence index](evidence/week-01/README.md): captured results, provenance, and reproducible checks.
- [Ticket ledger](tickets/README.md): requirements, findings, verification, and closure status.
- [Identity architecture](architecture/week-01-identity-model.md): implemented local model and planned Entra integration.
- [HR roster](fixtures/hr-roster.csv): clean synthetic baseline.
- [Practice roster](fixtures/hr-roster-practice.csv): repaired Day 5 exercise; findings and verification are recorded in the learning journal.
- [Personas](fixtures/access-personas.csv): explicitly assigned local roles and approval scope.
- [Expenses](fixtures/expenses.csv): synthetic resource owners, statuses, and eligibility.
- [Access tests](fixtures/access-tests.csv): requests and expected decisions, separate from policy facts.

## Modeled expense-access rules

| Action | Required conditions |
|---|---|
| View own expense | Ordinary employee or approver authority; own claim in a valid modeled state |
| View another person's expense | Approver role; matching approval team; submitted and eligible claim |
| Submit expense | Own claim in Draft status |
| Approve expense | Approver role; matching approval team; submitted and eligible claim; no self-approval |

Helpdesk-only authority grants no expense-data access. Unknown requests default to denial. The approver viewing restriction is an explicit exercise policy, not a universal expense-system requirement. Eligibility is fixture data, not a calculation from actual receipts.

## Publishing scope

Only fictional fixtures, reviewed scripts, learning notes, and sanitized evidence belong here. Credentials, tokens, private keys, raw tenant exports, and Terraform state must remain outside the public repository. The ignore file is a precaution, not a substitute for reviewing each commit.
