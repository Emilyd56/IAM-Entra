# Asterlock Financial Technologies: Zero Trust IAM Engineering and Assessment
## A 32-week continuous Zero Trust IAM apprenticeship
**Level:** Beginner to advanced practical foundations | **Pace:** 12–15 hours/week (384–480 planned hours; competency-based) | **Revision:** Zero Trust IAM focus from Week 3; original foundation retained

### Objective
Become capable of analyzing, designing, implementing, operating and assessing identity controls using Zero Trust principles, with Microsoft Entra as the primary lab platform. This is aligned with SC-300, but deliberately goes beyond it into effective authorization, identity security engineering, workload identity, AI agents, and audit evidence. It does not substitute for production experience.

The simulation is one company, **Asterlock Financial Technologies (AFT)** (a fictional 250-employee fintech/Web3 company). You are its first dedicated IAM engineer. Every week begins from the preceding week's environment and adds a business requirement, configuration change, production-style ticket, or security incident.

### Organization
Asterlock Financial Technologies builds blockchain-enabled payment and treasury infrastructure for businesses. Employees collaborate through Microsoft 365 and GitHub, while Azure hosts internal APIs and supporting workloads. The company is composed of remote staff, office staff, contractors, privileged operators, and service/agent owners.

**Your role:** Junior IAM Engineer at the start; by the end you act as the responsible engineer for the simulated identity estate and present findings to the CISO.

**Project stakeholders:** HR owns employment data; IAM owns directory, access policy and identity automation; application owners approve application permissions; Security investigates suspicious identity activity; platform engineering owns cloud deployment; Finance approves sensitive business operations. In the lab, you play these distinct roles with separate test identities and approval records.

**Naming convention:** Use the reserved prefix `AFT-` for test groups and apps, e.g. `AFT-DEPT-Finance`, `AFT-APP-Expense-Users`, and `AFT-WI-GitHub-Dev`. Account names and domains must use the actual test tenant's domain; never assume a public domain belongs to the fictional company.

| Department | Employees |
|---|---:|
| Engineering | 70 |
| Product | 20 |
| Security & IT | 20 |
| Finance | 20 |
| HR & Legal | 15 |
| Sales & Marketing | 50 |
| Customer Success | 40 |
| Leadership | 15 |
| **Total** | **250** |

Additional modeled identities beyond the 250 employees: 30 external partners/contractors; 60 conventional application/service identities; 20 Azure managed identities; 25 CI/CD federated workloads; 12 logical AI-agent identities. These are planning assumptions, not claimed industry ratios. Avoid double-counting app registrations and their corresponding service principals as distinct workloads. Not all modeled entities need to be deployed live. The 250-person roster and workloads are synthetic; no real customer or employee data is used.

Business systems: HRIS, ticketing/ITSM, internal expense application, GitHub, Microsoft 365, Azure resource groups and Key Vault, mock transaction-approval API, partner portal, internal knowledge API, and agent tools. Use test applications or local mocks where subscriptions or connectors are unavailable; don't connect real company data, funds, or production signing keys.

### Lab and budget
- Start with a dedicated nonproduction Entra tenant, synthetic CSV roster, PowerShell 7, Microsoft Graph SDK and Graph Explorer, Azure CLI, Git, VS Code, and the public GitHub learning repository with sanitized evidence. Use dummy data and test identities only.
- Entra Free supports foundational labs. A qualifying Microsoft 365 E5 developer sandbox (25 licenses) is an option for eligible participants, not guaranteed; otherwise investigate the free tenant and appropriate trials. Build a 250-person synthetic inventory and provision synthetic accounts where permitted. Use a small licensed cohort for premium features rather than assuming 250 entitled seats. Only apply licensed features to appropriately licensed identities.
- Consult current licensing and trial expiration before activating any paid plan. Conditional Access generally needs P1; risk-based protection/PIM typically need P2 or applicable governance licensing; lifecycle workflows and enhanced governance capabilities can require an additional governance entitlement. Workload ID Premium is separate. Agent ID and extended agent security/governance features have separate availability and licensing considerations. Plan premium weeks around available trial periods; mark unavailable tasks as simulated, not completed live.
- Azure resources, Log Analytics ingestion, hosted test apps, and test devices can add cost. Use budgets, disposable resources, restricted test scopes, local or synthetic logs as fallback. Never turn off existing safeguards to make a lab work without a tested recovery path. Keep separate emergency accounts and validate policy changes in report-only mode/pilot scopes.
- Store scripts and redacted artifacts in Git. Never commit credentials, bearer tokens, secret Terraform state, real identity data, or raw tenant exports. Use least privilege for tools and review requested permissions before connecting.

### Revision scope and continuity

This is the active syllabus from Week 3 onward. The original 32 weeks and Day 1–224 numbering remain. Weeks 1 and 2 below retain their original tasks; their actual completion and limitations remain in the README, journals, tickets and evidence. No new completion claims are introduced by this revision. Preserve the roster, repaired practice fixture, local ExpenseHub model, tests, live directory users, Graph observations and existing history.

The learner has begun Week 3 concepts. Resume Day 15 with the new Zero Trust context, then continue to the group lab. Do not restart tenant setup or repeat completed exercises merely to relabel them. Carry unresolved Week 2 recovery and unverified practical outcomes forward explicitly. Independent emergency recovery is still unresolved; restrictive authentication/access-policy changes require a tested recovery path first. Read-only and local assessments can proceed.

**Professional direction:** Identity Security / IAM Analyst progressing toward Zero Trust IAM Engineer. Analysis, requirements, implementation, investigation and evidence are complementary competencies. The portfolio represents learning, not production employment or enterprise-wide Zero Trust certification.

### Lesson first, then purposeful practice

Every substantive session starts with a connected beginner-friendly lesson: explain why the topic matters, relate it to prior work, teach the mechanism, and work through an Asterlock example. Assign one short reading excerpt, normally 15–25 minutes within the existing time budget. Explain its terms before expecting the learner to apply it. Optional further reading must be labeled.

Then deliver the complete lab walkthrough in one coherent block: business ticket, required files and their purpose, prerequisites, expected behavior, actions, verification and evidence. Ask for input only when an observation or decision is needed to proceed. A concept-only day may finish with a worked example; do not invent cosmetic changes or forced labs. Reserve a small optional multiple-choice review for after the lesson, only if useful or requested. Transition from guided work to independent investigation with explicit preparation.

Each lab answers: who or what requests which action on which resource; which facts justify it; where the decision is enforced; who can change that authority; how access ends; and what observations support the conclusion. Include both legitimate business access and prohibited access. Use local models until a protected live application exists; membership alone does not prove resource authorization.

### Standards and assessment practice

Use [NIST SP 800-207][ZT1] as the architecture foundation and the [800-63 Revision 4 family][ZT2] for human digital identity assurance. Introduce [SP 1800-35][ZT6] implementation examples when the relevant technologies are understood. Use [SP 800-207A][ZT10] later for cloud-native application and service identity. Read selected [800-53 controls][ZT9] with their [800-53A assessment procedures][ZT7], not entire catalogs as homework. These are tailored learning mappings, not a claim of formal compliance.

[CISA ZTMM][ZT8] provides a scoped maturity vocabulary. Identity is the focus; device, resource, network and application dependencies must still be identified. Do not infer organization-wide maturity from a tenant score. Continuous evaluation is an architectural goal; actual session reevaluation and revocation depend on the service, supported events, timing and configuration. Strong authentication does not replace application authorization.

Every assessment uses the [assessment template](curriculum/assessment-template.md): scope, requirement/source, business risk, examine/interview/test procedure, expected/observed outcomes, evidence, limitation, finding, remediation, rollback and retest. Simulated stakeholder interviews must be labeled. Results can be effective for the tested scope, gap observed, not tested, or not applicable with rationale. Record live, local simulation and tabletop separately. Unknown is not pass.

Start with manual checks in Week 3. Select applicable SCuBA checks and inspect their evidence in Week 20; expand repeatable Maester/ScubaGear use in Weeks 27 and 30 when permissions, modules and entitlement allow it. Tools support analysis rather than replace resource tests. Keep previews, costs and licensing checks at the point of execution. No purchases or trial activation are authorized by this syllabus.

Assessment deliverables replace part of the existing weekly documentation workload; they are not extra mandatory hours. Begin with one meaningful finding or well-supported no-gap result per week, with no requirement to manufacture a defect. Preserve a stable case identifier through remediation and retest.

### The operating model
Asterlock never resets its environment between weeks. The identities, groups, policies, applications, permissions, automation, ticket history, and evidence developed in earlier weeks are the starting point for later work. Give three recurring test personas stable identifiers: Finance employee (FIN-101), Finance approver (FIN-102), and Engineering employee (ENG-101). Use additional test identities for helpdesk, security, application owners, external users, and workload sponsors. All IDs are fictional. The app introduced in Week 9, AFT ExpenseHub, remains our main authorization and lifecycle test case; its protected API is developed in Week 11.

**Weekly pace:** Monday–Friday ~2 hours per day; Saturday 2–4 hours; Sunday optional 0–1 hour for catch-up, review or rest. This is a 12–15 hour target, not a limit on mastery. Split a day into another session if a practical prerequisite takes longer. The 384–480 hours estimate assumes 32 weeks at the planned pace; repeat weeks as needed.

| Day | Activity | Standard evidence |
|---|---|---|
| Monday | Learn core concepts from the week's references | Notes and a mechanism diagram |
| Tuesday | Implement the business requirement | Approved change and before/after state |
| Wednesday | Automate: PowerShell, Graph, or local fixtures | Small script, inputs, permissions and output |
| Thursday | Test positive and negative authorization/control outcomes | Expected vs observed test results |
| Friday | Troubleshoot a production-style ticket independently | Root cause, fix, rollback and retest |
| Saturday | Integrate the week's work; update architecture; brief management | Repository commit, updated design, redacted evidence and short handover |
| Sunday | Optional check, practice questions, catch-up or rest | Identify any gaps before progression |

The daily exercises below identify the specific business context and task. Apply the same workflow and preserve the outputs in the repo. On weeks before a protected app exists, test directory operations and access boundaries using scoped test identities or explicit local business-rule fixtures; do not call a directory membership check an end-to-end application authorization test.

### Proficiency gates
- **Foundation:** Explain concepts and complete a guided lab.
- **Practitioner:** Independently implement the requirement and resolve a seeded support ticket using evidence.
- **Engineering:** Automate the workflow safely; test relevant permissions; explain trust boundaries, residual risk, rollback and control evidence.
- End each week by recording the attained level and blockers. Mark each live task **implemented**, **simulated**, or **not tested**, backed by its evidence. Complete core concepts at practitioner level before entering the Week 20 checkpoint; revisit weak topics before proceeding. Advanced weeks target engineering proficiency, not a claim of production experience. Repeat a day or week instead of advancing automatically.

### Ticket, test and architecture conventions
Each week opens an AFT ticket (e.g., AFT-IAM-001). Record requester, owner/approver, intended business access, affected principal/resource, scope, expected change/outcome, evidence, rollback and final status. Seed harmless failures only within dedicated test resources or fixtures. Attempt the investigation unaided first, then use references if blocked. Never create exploitable exposure, persistent broad privileges or deliberately weaken a real tenant for a lab.

For every application or resource, keep a principal → credential → token → policy → grant → resource/action diagram, actual grants inventory and a test matrix. Building on the local authorization fixtures completed in Week 1 and the protected app/API in Weeks 9–11, test successful **and rejected** resource requests rather than relying on group membership alone.

| Principal | ExpenseHub action | Expected |
|---|---|---|
| FIN-101 (employee) | View assigned/own expenses and submit own claim | Allow |
| FIN-102 (approver) | View eligible team expenses; approve another employee's eligible claim | Allow |
| ENG-101 (engineering) | View Finance records or approve Finance claims | Deny |
| FIN-102 (approver) | Approve own claim | Deny, even when approver role is valid |
| Terminated test user | Fresh access request to protected resource | Deny; measure supported session behavior and document residual access separately |

During SAML and OIDC integration, distinguish successful sign-in, directory app assignment and application-level business rules. Use only synthetic data, mock payment actions and test scopes. Retest these rules as identity lifecycle, PIM, workload and agent capabilities evolve. Each Saturday update the architecture and decision record: identity source, authentication, authorization enforcement, access lifecycle, scope, monitoring, failure recovery and remaining gaps.

### Live vs simulated lab routes
Each exercise has a live route when its prerequisites are available. If feature entitlement, preview status, platform, cost or a third-party app blocks it, use a labeled fixture or mock implementation of the same business requirement and run the same expected/actual tests on that substitute. Record the unavailable product behavior as not tested, and plan to revisit it. This applies throughout: premium CA/PIM/governance, device compliance, hybrid synchronization, workload security, cloud resources, log ingestion and Agent ID. Never claim a successful local simulation demonstrates Microsoft service behavior or enterprise experience. Use a dedicated test tenant and least-privilege credentialed tools; do not authorize charges without deciding on a budget.


## Phase I : Workforce identity foundations

### Week 1 · IAM fundamentals and enterprise architecture

**Production-style ticket:** AFT-IAM-001: HR and Security ask for a shared identity model before any tenant configuration.

**Read this week:** [SC-300 study guide][R1], [official SC-300 labs][R2], [PowerShell getting started][R45].

#### Daily plan

**Day 1 · Monday — Learn (~2h)**

Learn subject, identity, principal, credential, authentication, authorization, provisioning, accounting and the IdP/relying-party model. Draw employee → IdP → protected resource and compare with Okta or a Web3 signer.

**Day 2 · Tuesday — Build (~2h)**

Create the fictional 250-person HR roster with stable employee IDs, managers, departments and start dates. Define HR, IAM, app owner, SOC and Finance responsibilities.

**Day 3 · Wednesday — Automate (~2h)**

Install PowerShell 7 and learn variables, arrays, objects, Get-Help and Import-Csv. Read the roster locally and count users per department without connecting to a tenant.

**Day 4 · Thursday — Test (~2h)**

Define Asterlock's first access matrix: FIN-101, FIN-102, ENG-101 and helpdesk. Test simple allowed/denied decisions using a local expected-outcome fixture; label it as a model.

**Day 5 · Friday — Troubleshoot (~2h)**

Investigate a duplicate employee ID or missing department in a deliberately broken CSV. Explain why identity attributes and source authority matter; repair the fixture.

**Day 6 · Saturday — Integrate, document, present (2–4h)**

Create the private repo, ticket ledger, inventory conventions and first architecture diagram. Present the workforce identity flow and verify 250 unique employee records.

**Day 7 · Sunday — Optional review/catch-up (0–1h)**

Explain authentication vs authorization vs provisioning without notes; inspect any unresolved identity model gaps.

**Weekly completion:** Save the script, ticket, access tests, updated architecture and evidence. Brief the business owner; mark live versus simulated. Revisit any competency not yet demonstrated.

### Week 2 · Entra tenant, directory and identity objects

**Production-style ticket:** AFT-IAM-002: Establish the company identity control plane and tested recovery path.

**Read this week:** [tenant setup and eligibility][R3], [emergency access][R4], [sign-in logs][R5], [Graph Explorer][R46].

#### Daily plan

**Day 8 · Monday — Learn (~2h)**

Learn cloud directory vs AD DS, tenant, verified domain, tenant ID, subscription, UPN, directory object ID, member vs guest and identity object types.

**Day 9 · Tuesday — Build (~2h)**

Create/select an isolated Entra lab tenant. Inspect admin center and domain/tenant settings; separate daily-use and admin identities. Prepare emergency accounts per Microsoft guidance and test recovery.

**Day 10 · Wednesday — Automate (~2h)**

Use Graph Explorer with a sample tenant first, then approved read-only lab scopes; retrieve a user and organizational metadata as permitted. Compare JSON fields with the admin center.

**Day 11 · Thursday — Test (~2h)**

Create eight department representatives within allowed lab scope. Confirm normal user vs scoped admin can/cannot perform approved directory operations. Save evidence of recovery and baseline.

**Day 12 · Friday — Troubleshoot (~2h)**

A new hire's UPN/display name is wrong. Identify the existing directory object and correct the narrow attribute rather than recreating the account.

**Day 13 · Saturday — Integrate, document, present (2–4h)**

Document bootstrap, account naming, licensing choices, tenant configuration and audit-log evidence. Commit sanitized artifacts; establish the baseline.

**Day 14 · Sunday — Optional review/catch-up (0–1h)**

Explain tenant vs subscription, UPN vs object ID, member vs guest and why emergency access is necessary.

**Weekly completion:** Save the script, ticket, access tests, updated architecture and evidence. Brief the business owner; mark live versus simulated. Revisit any competency not yet demonstrated.

### Week 3 · Users, groups and organizational structure

**Production-style ticket:** AFT-IAM-003: Finance and Engineering require different application access, with predictable group lifecycle.

**Read this week:** [SC-300 study guide][R1], [official SC-300 labs][R2], [Entra RBAC][R6], [Graph Explorer][R46], [Graph PowerShell SDK][R47].

**Zero Trust assessment question:** A Finance membership is being mistaken for approval authority. Identify who may change membership and which resource actually enforces the expense rule.

**Assigned standards reading:** [NIST SP 800-207][ZT1], sections 2 and 3: tenets and logical components; introduce the Identity pillar in [CISA ZTMM][ZT8].

**Assessment output:** Group purpose/owner/member matrix and first control assessment. Use the [assessment template](curriculum/assessment-template.md); preserve unknowns and distinguish live from simulated evidence.

#### Daily plan: lesson followed by practice

**Day 15 · Monday : Learn (~2h)**

**Lesson:** Learn user attributes, managers, security vs Microsoft 365 groups, dynamic vs assigned membership, nested membership and group owners. Note product-specific nested-group and license limitations.

**Zero Trust connection:** Explain attributes, authoritative sources, resource access, policy decisions and enforcement.

**Worked example:** Discuss the weekly assessment question using existing Asterlock evidence. Identify the resource, decision, enforcement point and unknowns. No configuration change is required today.

**Day 16 · Tuesday : Build (~2h)**

**Lesson:** Explain department membership versus an explicitly approved application entitlement, with an example before commands or portal steps.

**Lab:** Reuse the existing department representatives. Create assigned AFT department security groups and separately named application-entitlement groups, with purpose and owner recorded. Keep the full 250-person roster modeled locally. Entra Free is the current route; dynamic membership and group-based enterprise-application assignments remain conceptual unless qualifying entitlement is verified. Group creation does not deploy ExpenseHub authorization.

**Day 17 · Wednesday : Automate (~2h)**

**Lesson:** Explain object IDs, direct membership, transitive membership and incomplete inventories, with an example before commands or portal steps.

**Lab:** Use PowerShell objects, foreach, filters and CSV export to validate group membership from fixtures and read lab group membership through Graph Explorer/SDK with appropriate scopes.

**Day 18 · Thursday : Test (~2h)**

**Lesson:** Explain group ownership as authority to change access; legitimate and prohibited operations, with an example before commands or portal steps.

**Lab:** Check direct vs transitive membership and group owner rights. Model permitted exceptions; test authorized vs unauthorized delegated group changes only in lab scopes.

**Assessment lab:** Record at least one legitimate allow case and one prohibited or out-of-scope case where applicable. State which enforcement point was tested, preserve actual output, and explain any untested application or session behavior.

**Day 19 · Friday : Troubleshoot (~2h)**

**Lesson:** Explain same-name groups and stale memberships as evidence problems, with an example before commands or portal steps.

**Lab:** Finance employee appears in the wrong similarly named access group. Compare immutable IDs, membership sources and expected policy; correct the assignment.

**Assessment lab:** Write the evidence-backed cause, business impact and smallest appropriate correction. Retest both the corrected restriction and legitimate access. If the seeded case is local, do not report it as a live incident.

**Day 20 · Saturday : Integrate, document, present (2–4h)**

**Lesson:** Explain finding quality, evidence scope and baseline confidence, with an example before commands or portal steps.

**Lab:** Publish the group/owner/department matrix and updated directory architecture. Demonstrate that duplicate names do not establish identity or permissions.

**Assessment handover:** Complete the group purpose/owner/member matrix and first control assessment; update the [assessment register](curriculum/assessment-register.md) with evidence links, scope, status and remaining work. Present the result in plain language.

**Day 21 · Sunday : Optional review/catch-up (0–1h)**

**Optional review:** Explain where memberships come from and why a group's display name does not prove its effective rights.

**Weekly completion:** Save the script, ticket, access tests, updated architecture and evidence. Brief the business owner; mark live versus simulated. Revisit any competency not yet demonstrated.

### Week 4 · PowerShell and Microsoft Graph foundations

**Production-style ticket:** AFT-IAM-004: Replace inconsistent manual inventory with the first repeatable IAM script.

**Read this week:** [PowerShell getting started][R45], [Graph Explorer][R46], [Graph PowerShell SDK][R47], [Graph delta queries][R29].

**Zero Trust assessment question:** An inventory script reports an empty access list. Establish whether that means no access, inadequate permissions, or incomplete collection.

**Assigned standards reading:** [NIST SP 800-207][ZT1], section 3: policy inputs and decision/enforcement components. Revisit relevant Graph permission documentation.

**Assessment output:** Read-permission inventory and reproducible collection report. Use the [assessment template](curriculum/assessment-template.md); preserve unknowns and distinguish live from simulated evidence.

#### Daily plan: lesson followed by practice

**Day 22 · Monday : Learn (~2h)**

**Lesson:** Learn REST, Microsoft Graph resources, HTTP response codes, JSON, GET vs write methods, delegated vs app-only permission basics, v1.0 vs beta and SDK cmdlet discovery.

**Zero Trust connection:** Explain API access scope and evidence completeness.

**Worked example:** Discuss the weekly assessment question using existing Asterlock evidence. Identify the resource, decision, enforcement point and unknowns. No configuration change is required today.

**Day 23 · Tuesday : Build (~2h)**

**Lesson:** Explain least-privilege delegated reads and consent, with an example before commands or portal steps.

**Lab:** Install the supported Graph PowerShell SDK; use approved delegated read scopes and test a read-first connection. Inspect users/groups and object relationships, select fields and handle paging.

**Day 24 · Wednesday : Automate (~2h)**

**Lesson:** Explain paging, errors, data provenance and repeatability, with an example before commands or portal steps.

**Lab:** Write reusable PowerShell functions for roster normalization, validation and directory inventory. Practice variables, hashtables, pipeline, if/else, functions, CSV/JSON and try/catch.

**Day 25 · Thursday : Test (~2h)**

**Lesson:** Explain positive controls, denied requests and idempotent changes, with an example before commands or portal steps.

**Lab:** Add dry-run and duplicate check to a small approved test-user provisioning workflow. Match by stable ID, not display name; confirm repeat execution does not create duplicates and validate least permission.

**Assessment lab:** Record at least one legitimate allow case and one prohibited or out-of-scope case where applicable. State which enforcement point was tested, preserve actual output, and explain any untested application or session behavior.

**Day 26 · Friday : Troubleshoot (~2h)**

**Lesson:** Explain permission failures versus empty or malformed results, with an example before commands or portal steps.

**Lab:** Seed a malformed row or missing permission. Diagnose input validation or authorization, record the error, fix the narrow issue and re-run.

**Assessment lab:** Write the evidence-backed cause, business impact and smallest appropriate correction. Retest both the corrected restriction and legitimate access. If the seeded case is local, do not report it as a live incident.

**Day 27 · Saturday : Integrate, document, present (2–4h)**

**Lesson:** Explain repeatable evidence collection with explicit blind spots, with an example before commands or portal steps.

**Lab:** Commit a script, sample inputs, sanitized output, error handling, Graph scopes and version notes. Start a weekly automation progression tracker.

**Assessment handover:** Complete the read-permission inventory and reproducible collection report; update the [assessment register](curriculum/assessment-register.md) with evidence links, scope, status and remaining work. Present the result in plain language.

**Day 28 · Sunday : Optional review/catch-up (0–1h)**

**Optional review:** Repeat selected Graph reads without a tutorial. Demonstrate safe dry run and explain the difference between delegated and app-only access.

**Weekly completion:** Save the script, ticket, access tests, updated architecture and evidence. Brief the business owner; mark live versus simulated. Revisit any competency not yet demonstrated.

### Week 5 · RBAC, administrative units and effective authorization

**Production-style ticket:** AFT-IAM-005: Give helpdesk narrowly delegated authority while separating Finance and Engineering.

**Read this week:** [Entra RBAC][R6], [privileged account security operations][R8], [SC-300 study guide][R1], [restricted management administrative units][R52].

**Zero Trust assessment question:** Helpdesk can perform an operation outside its intended scope. Trace all relevant grants and assess a scoped replacement.

**Assigned standards reading:** [NIST SP 800-53][ZT9], selected AC-2, AC-3, AC-5 and AC-6 controls; corresponding assessment objectives in [800-53A][ZT7].

**Assessment output:** Scoped administration finding with before/after operation tests. Use the [assessment template](curriculum/assessment-template.md); preserve unknowns and distinguish live from simulated evidence.

#### Daily plan: lesson followed by practice

**Day 29 · Monday : Learn (~2h)**

**Lesson:** Learn role definitions, assignments, scopes, Entra directory roles vs Azure RBAC vs app roles; administrative units, group/app ownership and privilege through relationships. Study custom roles and restricted management administrative units conceptually.

**Zero Trust connection:** Explain least privilege, separation of duties and effective access.

**Worked example:** Discuss the weekly assessment question using existing Asterlock evidence. Identify the resource, decision, enforcement point and unknowns. No configuration change is required today.

**Day 30 · Tuesday : Build (~2h)**

**Lesson:** Explain administrative scope and ownership boundaries, with an example before commands or portal steps.

**Lab:** Configure a supported narrow helpdesk role scoped to an appropriate test population. If licensed, evaluate administrative units; otherwise model scoped delegation without asserting live behavior.

**Day 31 · Wednesday : Automate (~2h)**

**Lesson:** Explain direct and inherited administrative grants, with an example before commands or portal steps.

**Lab:** Use Graph/PowerShell to report lab role assignments, members, group owners and scope with read-only grants or fixtures. Construct a principal → assignment → entitlement table.

**Day 32 · Thursday : Test (~2h)**

**Lesson:** Explain in-scope allow and out-of-scope deny tests, with an example before commands or portal steps.

**Lab:** Test two approved user-management actions and one prohibited administrative operation; implement the local ExpenseHub role/action matrix as a preliminary authorization fixture.

**Assessment lab:** Record at least one legitimate allow case and one prohibited or out-of-scope case where applicable. State which enforcement point was tested, preserve actual output, and explain any untested application or session behavior.

**Day 33 · Friday : Troubleshoot (~2h)**

**Lesson:** Explain unexpected authority from overlapping assignments, with an example before commands or portal steps.

**Lab:** A helpdesk agent cannot manage an intended test user. Identify whether the role, scope or target management boundary caused the denial; avoid broadening to Global Admin.

**Assessment lab:** Write the evidence-backed cause, business impact and smallest appropriate correction. Retest both the corrected restriction and legitimate access. If the seeded case is local, do not report it as a live incident.

**Day 34 · Saturday : Integrate, document, present (2–4h)**

**Lesson:** Explain risk statements and verified privilege reduction, with an example before commands or portal steps.

**Lab:** Document direct and indirect privilege paths and separation-of-duties design. Commit access matrix and denied-test evidence; present helpdesk delegation architecture.

**Assessment handover:** Complete the scoped administration finding with before/after operation tests; update the [assessment register](curriculum/assessment-register.md) with evidence links, scope, status and remaining work. Present the result in plain language.

**Day 35 · Sunday : Optional review/catch-up (0–1h)**

**Optional review:** Explain role scope, assignment vs ownership, and why successful sign-in does not grant business access.

**Weekly completion:** Save the script, ticket, access tests, updated architecture and evidence. Brief the business owner; mark live versus simulated. Revisit any competency not yet demonstrated.

### Week 6 · Authentication, MFA and passwordless access

**Production-style ticket:** AFT-IAM-006: Improve employee sign-in assurance without compromising safe recovery.

**Read this week:** [SC-300 study guide][R1], [emergency access][R4], [sign-in logs][R5], [privileged account security operations][R8].

**Zero Trust assessment question:** A registered authentication method is being counted as proof of strong authentication. Compare enrollment, actual use and recovery dependencies.

**Assigned standards reading:** [NIST SP 800-63-4][ZT2], assurance selection overview; [800-63B-4][ZT4], authentication assurance, phishing resistance, authenticator lifecycle and recovery topics.

**Assessment output:** Authentication assurance and recovery assessment. Use the [assessment template](curriculum/assessment-template.md); preserve unknowns and distinguish live from simulated evidence.

#### Daily plan: lesson followed by practice

**Day 36 · Monday : Learn (~2h)**

**Lesson:** Learn authentication factors, phishing resistance, FIDO2/passkeys, Windows Hello for Business, TAP, SSPR, registration and authentication method administration.

**Zero Trust connection:** Explain authentication assurance versus successful sign-in.

**Worked example:** Discuss the weekly assessment question using existing Asterlock evidence. Identify the resource, decision, enforcement point and unknowns. No configuration change is required today.

**Day 37 · Tuesday : Build (~2h)**

**Lesson:** Explain phishing resistance, enrollment and supported methods, with an example before commands or portal steps.

**Lab:** Configure methods supported by the test tenant and licensed cohort; enroll a test employee. Design independent privileged and emergency recovery methods. Use documented identity-verification procedure.

**Day 38 · Wednesday : Automate (~2h)**

**Lesson:** Explain method coverage versus evidence of use, with an example before commands or portal steps.

**Lab:** Script or fixture an authentication-method inventory, returning only method types and coverage, not private factor data. Track permission requirements and API support.

**Day 39 · Thursday : Test (~2h)**

**Lesson:** Explain authentication and recovery validation, with an example before commands or portal steps.

**Lab:** Test successful enrolled sign-in, restricted/unavailable methods and recovery where supported; distinguish registration evidence from actual authentication and note logs.

**Assessment lab:** Record at least one legitimate allow case and one prohibited or out-of-scope case where applicable. State which enforcement point was tested, preserve actual output, and explain any untested application or session behavior.

**Day 40 · Friday : Troubleshoot (~2h)**

**Lesson:** Explain lost-factor recovery and identity verification, with an example before commands or portal steps.

**Lab:** A test employee loses an MFA factor. Follow approved identity verification, supported factor recovery and documented restoration without bypassing policies.

**Assessment lab:** Write the evidence-backed cause, business impact and smallest appropriate correction. Retest both the corrected restriction and legitimate access. If the seeded case is local, do not report it as a live incident.

**Day 41 · Saturday : Integrate, document, present (2–4h)**

**Lesson:** Explain exceptions, independent recovery and residual risks, with an example before commands or portal steps.

**Lab:** Publish AFT's method rollout/recovery policy and enrollment evidence; record risks, method expiry/retirement, restore path and coverage.

**Assessment handover:** Complete the authentication assurance and recovery assessment; update the [assessment register](curriculum/assessment-register.md) with evidence links, scope, status and remaining work. Present the result in plain language.

**Day 42 · Sunday : Optional review/catch-up (0–1h)**

**Optional review:** Explain MFA vs phishing resistance, recovery risks, TAP bootstrap and why factor registration does not prove factor use.

**Weekly completion:** Save the script, ticket, access tests, updated architecture and evidence. Brief the business owner; mark live versus simulated. Revisit any competency not yet demonstrated.

### Week 7 · Conditional Access

**Production-style ticket:** AFT-IAM-007: Require appropriate authentication and restrict sensitive employee and admin access.

**Read this week:** [Conditional Access What If][R9], [CA troubleshooting][R10], [Entra licensing][R23], [emergency access][R4].

**Zero Trust assessment question:** An intended access restriction misses a test persona because of policy scope or an exclusion. Explain and correct the coverage gap in a safe pilot.

**Assigned standards reading:** [NIST SP 800-207][ZT1], policy decision/enforcement components; [800-63B-4][ZT4], authentication and session considerations.

**Assessment output:** Conditional Access decision matrix and exclusion register. Use the [assessment template](curriculum/assessment-template.md); preserve unknowns and distinguish live from simulated evidence.

#### Daily plan: lesson followed by practice

**Day 43 · Monday : Learn (~2h)**

**Lesson:** Learn assignment, resource, condition, grant vs session control, exclusions, risk conditions, security defaults, report-only and What If. Review lockout prevention and entitlement prerequisites.

**Zero Trust connection:** Explain contextual access signals and policy combinations.

**Worked example:** Discuss the weekly assessment question using existing Asterlock evidence. Identify the resource, decision, enforcement point and unknowns. No configuration change is required today.

**Day 44 · Tuesday : Build (~2h)**

**Lesson:** Explain report-only evaluation, pilot scope and recovery, with an example before commands or portal steps.

**Lab:** Draft AFT MFA/admin/sensitive-resource policies. Use scoped licensed pilot identities; pilot report-only and What If before enforcement, and validate emergency access and rollback.

**Day 45 · Wednesday : Automate (~2h)**

**Lesson:** Explain policy inventory and exception ownership, with an example before commands or portal steps.

**Lab:** Export or inventory available CA policies with authorized read-only Graph scopes; use fixtures if unavailable. Report target identities/resources, exclusions, state and control requirements.

**Day 46 · Thursday : Test (~2h)**

**Lesson:** Explain matched and unmatched conditions with expected outcomes, with an example before commands or portal steps.

**Lab:** Test assigned and excluded persona scenarios using What If and report-only outcomes; if appropriate, limited enforcement with allowed/denied sign-ins. Note prediction vs actual behavior.

**Assessment lab:** Record at least one legitimate allow case and one prohibited or out-of-scope case where applicable. State which enforcement point was tested, preserve actual output, and explain any untested application or session behavior.

**Day 47 · Friday : Troubleshoot (~2h)**

**Lesson:** Explain policy exclusion and assignment troubleshooting, with an example before commands or portal steps.

**Lab:** A remote employee is blocked unexpectedly. Trace actual sign-in or fixture policy outcomes and correlation IDs; fix the narrow mismatch without a blanket exclusion.

**Assessment lab:** Write the evidence-backed cause, business impact and smallest appropriate correction. Retest both the corrected restriction and legitimate access. If the seeded case is local, do not report it as a live incident.

**Day 48 · Saturday : Integrate, document, present (2–4h)**

**Lesson:** Explain policy coverage, change impact and rollback evidence, with an example before commands or portal steps.

**Lab:** Record CA policies, exclusion justification, test matrix, staged rollout, rollback and updated trust diagram. Present policy coverage and unresolved risks.

**Assessment handover:** Complete the conditional access decision matrix and exclusion register; update the [assessment register](curriculum/assessment-register.md) with evidence links, scope, status and remaining work. Present the result in plain language.

**Day 49 · Sunday : Optional review/catch-up (0–1h)**

**Optional review:** Given a principal/resource/context, predict policy applicability and explain evaluation and exceptions.

**Weekly completion:** Save the script, ticket, access tests, updated architecture and evidence. Brief the business owner; mark live versus simulated. Revisit any competency not yet demonstrated.

### Week 8 · Device identities, session security and Intune

**Production-style ticket:** AFT-IAM-008: Restrict sensitive access on unmanaged endpoints and understand session persistence.

**Read this week:** [device identity][R48], [Intune compliance and CA][R49], [CAE troubleshooting][R11], [token protection][R12].

**Zero Trust assessment question:** A disabled user or changed device state appears to retain a session. Determine what was reevaluated and what remains accessible.

**Assigned standards reading:** [NIST SP 800-207][ZT1], resource/session access and posture concepts; selected identity/device examples in [SP 1800-35][ZT6]; [800-63B-4][ZT4], session management.

**Assessment output:** Device/session assessment with observed timing and limitations. Use the [assessment template](curriculum/assessment-template.md); preserve unknowns and distinguish live from simulated evidence.

#### Daily plan: lesson followed by practice

**Day 50 · Monday : Learn (~2h)**

**Lesson:** Learn registered, joined and hybrid-joined devices, compliance vs identity, Intune relationship, sign-in risk vs user risk, CAE, token protection and session controls.

**Zero Trust connection:** Explain device identity, compliance and session enforcement.

**Worked example:** Discuss the weekly assessment question using existing Asterlock evidence. Identify the resource, decision, enforcement point and unknowns. No configuration change is required today.

**Day 51 · Tuesday : Build (~2h)**

**Lesson:** Explain device signals and supported application integration, with an example before commands or portal steps.

**Lab:** Model personal vs managed endpoints; if a dedicated licensed test device is available, register/enroll and configure appropriate pilot compliance. Otherwise use explicit device state fixtures.

**Day 52 · Wednesday : Automate (~2h)**

**Lesson:** Explain session timestamps and policy evidence, with an example before commands or portal steps.

**Lab:** Create a device inventory/report showing join type, ownership and compliance information when available; include unsupported/unknown states and required Graph scopes.

**Day 53 · Thursday : Test (~2h)**

**Lesson:** Explain fresh access versus existing session behavior, with an example before commands or portal steps.

**Lab:** Compare approved/unmanaged-device access and supported session controls in lab or simulated policy outcomes. Measure actual token/session behavior only with supported clients/resources.

**Assessment lab:** Record at least one legitimate allow case and one prohibited or out-of-scope case where applicable. State which enforcement point was tested, preserve actual output, and explain any untested application or session behavior.

**Day 54 · Friday : Troubleshoot (~2h)**

**Lesson:** Explain propagation, token lifetime and unsupported reevaluation, with an example before commands or portal steps.

**Lab:** An enrolled test employee is reported as noncompliant. Investigate device record, compliance evidence and CA outcomes; correct the intended cause or label fixture remediation.

**Assessment lab:** Write the evidence-backed cause, business impact and smallest appropriate correction. Retest both the corrected restriction and legitimate access. If the seeded case is local, do not report it as a live incident.

**Day 55 · Saturday : Integrate, document, present (2–4h)**

**Lesson:** Explain measured revocation behavior and recovery gaps, with an example before commands or portal steps.

**Lab:** Document device and session architecture, policy scope, support limits and recovery workflow. Retest privileged account access with rollback safeguards.

**Assessment handover:** Complete the device/session assessment with observed timing and limitations; update the [assessment register](curriculum/assessment-register.md) with evidence links, scope, status and remaining work. Present the result in plain language.

**Day 56 · Sunday : Optional review/catch-up (0–1h)**

**Optional review:** Explain device registration vs join vs compliance and why revocation is resource/client/session dependent.

**Weekly completion:** Save the script, ticket, access tests, updated architecture and evidence. Brief the business owner; mark live versus simulated. Revisit any competency not yet demonstrated.

## Phase II : Applications and hybrid identity

### Week 9 · SAML and enterprise SSO

**Production-style ticket:** AFT-IAM-009: Finance adopts AFT ExpenseHub through SAML-based single sign-on.

**Read this week:** [SAML setup][R13], [SAML troubleshooting][R14], [app/service principal model][R7].

**Zero Trust assessment question:** Successful SSO is being reported as proof that expense authorization works. Test application entry and a protected action separately.

**Assigned standards reading:** [NIST SP 800-63C-4][ZT5], federation roles, trust agreements and assertions; revisit [800-207][ZT1] resource protection.

**Assessment output:** Federation trust inventory and SSO versus authorization findings. Use the [assessment template](curriculum/assessment-template.md); preserve unknowns and distinguish live from simulated evidence.

#### Daily plan: lesson followed by practice

**Day 57 · Monday : Learn (~2h)**

**Lesson:** Learn SAML IdP/SP, Entity ID, ACS URL, metadata, NameID, claims, certificates, assertions and SP-/IdP-initiated flow; diagram the transaction.

**Zero Trust connection:** Explain federation trust versus application authorization.

**Worked example:** Discuss the weekly assessment question using existing Asterlock evidence. Identify the resource, decision, enforcement point and unknowns. No configuration change is required today.

**Day 58 · Tuesday : Build (~2h)**

**Lesson:** Explain identity-provider and relying-party responsibilities, with an example before commands or portal steps.

**Lab:** Use a supported SAML test application or harmless mock for ExpenseHub; configure tenant metadata, identifiers, claim mapping and explicit app assignment for Finance users.

**Day 59 · Wednesday : Automate (~2h)**

**Lesson:** Explain assignment and assertion evidence, with an example before commands or portal steps.

**Lab:** Build an app onboarding inventory script using Graph reads or fixtures to list enterprise app identifiers, owner and assignment requirements. Record certificate expiry from supported metadata.

**Day 60 · Thursday : Test (~2h)**

**Lesson:** Explain assigned/unassigned access and in-app boundaries, with an example before commands or portal steps.

**Lab:** Verify assigned vs unassigned login through the SAML lab; inspect redacted claims and separately test available resource rules or the local role fixture. Do not equate SSO with record authorization.

**Assessment lab:** Record at least one legitimate allow case and one prohibited or out-of-scope case where applicable. State which enforcement point was tested, preserve actual output, and explain any untested application or session behavior.

**Day 61 · Friday : Troubleshoot (~2h)**

**Lesson:** Explain identifier and SAML configuration mismatches, with an example before commands or portal steps.

**Lab:** A test application rejects an assertion due to identifier/claim mismatch or synthetic expired signing metadata. Trace error, restore correct configuration and re-test.

**Assessment lab:** Write the evidence-backed cause, business impact and smallest appropriate correction. Retest both the corrected restriction and legitimate access. If the seeded case is local, do not report it as a live incident.

**Day 62 · Saturday : Integrate, document, present (2–4h)**

**Lesson:** Explain SSO trust diagram and separate resource enforcement evidence, with an example before commands or portal steps.

**Lab:** Commit SAML sequence, app onboarding checklist, certificate rollover plan, assignment matrix, success/failure evidence and rollback.

**Assessment handover:** Complete the federation trust inventory and sso versus authorization findings; update the [assessment register](curriculum/assessment-register.md) with evidence links, scope, status and remaining work. Present the result in plain language.

**Day 63 · Sunday : Optional review/catch-up (0–1h)**

**Optional review:** Explain who issues the assertion and what the SP validates; distinguish directory app assignment from business authorization.

**Weekly completion:** Save the script, ticket, access tests, updated architecture and evidence. Brief the business owner; mark live versus simulated. Revisit any competency not yet demonstrated.

### Week 10 · OAuth 2.0

**Production-style ticket:** AFT-IAM-010: A reporting client needs narrowly delegated access to a test resource.

**Read this week:** [RFC 9700 OAuth security BCP][R15], [app/service principal model][R7].

**Zero Trust assessment question:** A client has broader authorization than its business purpose requires. Review scope, consent and resource boundaries using supported libraries.

**Assigned standards reading:** [RFC 9700][R15], relevant OAuth deployment guidance; [NIST SP 800-207][ZT1], policy and resource boundaries. Read 800-63C only for federation context; OAuth alone is not authentication.

**Assessment output:** OAuth grant assessment and scoped resource-access tests. Use the [assessment template](curriculum/assessment-template.md); preserve unknowns and distinguish live from simulated evidence.

#### Daily plan: lesson followed by practice

**Day 64 · Monday : Learn (~2h)**

**Lesson:** Learn resource owner, client, authorization server, resource server, authorization code + PKCE, client credentials, refresh tokens, scopes and redirect URI. Read modern security guidance.

**Zero Trust connection:** Explain delegated authorization, clients and resource servers.

**Worked example:** Discuss the weekly assessment question using existing Asterlock evidence. Identify the resource, decision, enforcement point and unknowns. No configuration change is required today.

**Day 65 · Tuesday : Build (~2h)**

**Lesson:** Explain scoped client registration and standard library flows, with an example before commands or portal steps.

**Lab:** Register a dedicated test client/API using a supported sample or SDK; diagram endpoints and select a narrowly scoped harmless resource, with exact redirects where applicable.

**Day 66 · Wednesday : Automate (~2h)**

**Lesson:** Explain granted scopes and consent inventory, with an example before commands or portal steps.

**Lab:** Write a script to produce a redacted claims/permission report from synthetic tokens or your locally issued test tokens; never store raw bearer tokens. Use safe JSON parsing and validate required record fields.

**Day 67 · Thursday : Test (~2h)**

**Lesson:** Explain expected resource access and insufficient-scope denial, with an example before commands or portal steps.

**Lab:** Compare appropriate delegated and app-only requests using authorized lab clients, or a resource fixture where unavailable. Verify denied mismatched resource/scope; distinguish issuance from enforcement.

**Assessment lab:** Record at least one legitimate allow case and one prohibited or out-of-scope case where applicable. State which enforcement point was tested, preserve actual output, and explain any untested application or session behavior.

**Day 68 · Friday : Troubleshoot (~2h)**

**Lesson:** Explain configuration errors in redirects, scopes and consent, with an example before commands or portal steps.

**Lab:** A test client cannot acquire an access token due to a safe configuration mismatch. Diagnose grant type, consent or redirect/client error and restore intended configuration using supported SDKs.

**Assessment lab:** Write the evidence-backed cause, business impact and smallest appropriate correction. Retest both the corrected restriction and legitimate access. If the seeded case is local, do not report it as a live incident.

**Day 69 · Saturday : Integrate, document, present (2–4h)**

**Lesson:** Explain minimum grants and documented authorization boundaries, with an example before commands or portal steps.

**Lab:** Publish OAuth flow diagrams, grant-selection decision, least-privilege scope inventory, error matrix and a short explanation of the RFC 9700 security assumptions.

**Assessment handover:** Complete the oauth grant assessment and scoped resource-access tests; update the [assessment register](curriculum/assessment-register.md) with evidence links, scope, status and remaining work. Present the result in plain language.

**Day 70 · Sunday : Optional review/catch-up (0–1h)**

**Optional review:** Explain why OAuth is authorization, why an access token is for a resource, and what PKCE protects.

**Weekly completion:** Save the script, ticket, access tests, updated architecture and evidence. Brief the business owner; mark live versus simulated. Revisit any competency not yet demonstrated.

### Week 11 · OpenID Connect and API authorization

**Production-style ticket:** AFT-IAM-011: Build ExpenseHub's OIDC portal and protected expense-record API.

**Read this week:** [RFC 9700 OAuth security BCP][R15], [app/service principal model][R7], [OAuth On-Behalf-Of flow][R36].

**Zero Trust assessment question:** ExpenseHub authenticates a valid user but must still reject self-approval and out-of-scope claims.

**Assigned standards reading:** [NIST SP 800-63C-4][ZT5], federation/assertion processing; [800-207][ZT1], application enforcement; relevant OIDC/API implementation documentation.

**Assessment output:** ExpenseHub protected-action allow/deny matrix. Use the [assessment template](curriculum/assessment-template.md); preserve unknowns and distinguish live from simulated evidence.

#### Daily plan: lesson followed by practice

**Day 71 · Monday : Learn (~2h)**

**Lesson:** Learn OIDC, ID vs access token, state, nonce, issuer, audience, expiry, JWKS/signature validation, scopes vs roles, and application resource/action checks.

**Zero Trust connection:** Explain OIDC authentication versus access-token authorization.

**Worked example:** Discuss the weekly assessment question using existing Asterlock evidence. Identify the resource, decision, enforcement point and unknowns. No configuration change is required today.

**Day 72 · Tuesday : Build (~2h)**

**Lesson:** Explain API enforcement using established validation libraries, with an example before commands or portal steps.

**Lab:** Configure a supported OIDC test portal and separate protected expense API. Use approved SDKs to validate tokens, define appropriate scopes/roles and implement own/team expense access.

**Day 73 · Wednesday : Automate (~2h)**

**Lesson:** Explain claims, permissions and protected-operation evidence, with an example before commands or portal steps.

**Lab:** Create a test harness to call harmless API endpoints for the FIN-101, FIN-102 and ENG-101 personas using supported authentication or explicitly synthetic authorized fixtures. Record request type and outcome, not raw tokens.

**Day 74 · Thursday : Test (~2h)**

**Lesson:** Explain role, ownership, eligibility and status checks, with an example before commands or portal steps.

**Lab:** Test expected allow/deny matrix, including Engineering viewing Finance records, wrong audience, missing scope/role and approver self-approval. Demonstrate resource-side checks beyond successful sign-in.

**Assessment lab:** Record at least one legitimate allow case and one prohibited or out-of-scope case where applicable. State which enforcement point was tested, preserve actual output, and explain any untested application or session behavior.

**Day 75 · Friday : Troubleshoot (~2h)**

**Lesson:** Explain wrong resource or missing authorization configuration, with an example before commands or portal steps.

**Lab:** An authenticated user is rejected by the API. Diagnose 401 vs 403 based on validation vs authorization evidence, repair the narrow issue and regression test the matrix.

**Assessment lab:** Write the evidence-backed cause, business impact and smallest appropriate correction. Retest both the corrected restriction and legitimate access. If the seeded case is local, do not report it as a live incident.

**Day 76 · Saturday : Integrate, document, present (2–4h)**

**Lesson:** Explain end-to-end decision traces and regression evidence, with an example before commands or portal steps.

**Lab:** Document the identity-to-resource enforcement diagram, validation choices, access tests, residual session limits and troubleshooting notes. Present proof of resource-side authorization.

**Assessment handover:** Complete the expensehub protected-action allow/deny matrix; update the [assessment register](curriculum/assessment-register.md) with evidence links, scope, status and remaining work. Present the result in plain language.

**Day 77 · Sunday : Optional review/catch-up (0–1h)**

**Optional review:** Explain ID token vs access token, how issuer/audience are validated and why a valid token does not override a business rule.

**Weekly completion:** Save the script, ticket, access tests, updated architecture and evidence. Brief the business owner; mark live versus simulated. Revisit any competency not yet demonstrated.

### Week 12 · App registrations, service principals and consent

**Production-style ticket:** AFT-IAM-012: A third-party reporting integration requests access to sensitive directory data.

**Read this week:** [app/service principal model][R7], [consent policies][R17], [Midnight Blizzard case study][R18], [Graph PowerShell SDK][R47].

**Zero Trust assessment question:** An integration has an unnecessary grant and no accountable owner. Assess who can consent and what the integration can actually do.

**Assigned standards reading:** [NIST SP 800-207][ZT1], resource and non-person access concepts; [800-53][ZT9], selected AC-6 and account-management controls.

**Assessment output:** Application grant and ownership assessment. Use the [assessment template](curriculum/assessment-template.md); preserve unknowns and distinguish live from simulated evidence.

#### Daily plan: lesson followed by practice

**Day 78 · Monday : Learn (~2h)**

**Lesson:** Learn application object vs local service principal, client vs object ID, single vs multitenant apps, delegated consent vs app-only role assignments, requested vs granted permissions, publisher/app ownership.

**Zero Trust connection:** Explain app registrations, service principals and delegated/app-only grants.

**Worked example:** Discuss the weekly assessment question using existing Asterlock evidence. Identify the resource, decision, enforcement point and unknowns. No configuration change is required today.

**Day 79 · Tuesday : Build (~2h)**

**Lesson:** Explain consent authority and approved application purpose, with an example before commands or portal steps.

**Lab:** Inspect Week 9–11 app/service-principal objects; approve only a harmless test reporting integration with necessary authority. Design user/admin consent and app-owner review process.

**Day 80 · Wednesday : Automate (~2h)**

**Lesson:** Explain owners, credentials and grants inventory, with an example before commands or portal steps.

**Lab:** Use read-only Graph/PowerShell to inventory local service principals, delegated grants and app-role assignments separately from requested permissions; track owners and scopes.

**Day 81 · Thursday : Test (~2h)**

**Lesson:** Explain permission removal and legitimate-operation regression, with an example before commands or portal steps.

**Lab:** Validate approved app-only/delegated test calls and denial outside grant scope. Check actual grants and resource-side controls independently; distinguish app assignment from API consent.

**Assessment lab:** Record at least one legitimate allow case and one prohibited or out-of-scope case where applicable. State which enforcement point was tested, preserve actual output, and explain any untested application or session behavior.

**Day 82 · Friday : Troubleshoot (~2h)**

**Lesson:** Explain stale consent and independently retained grants, with an example before commands or portal steps.

**Lab:** Reporting vendor requests unnecessary directory-wide rights, or client lacks a required grant. Investigate actual consent, tenant and resource, narrow/deny the request and verify intended operation.

**Assessment lab:** Write the evidence-backed cause, business impact and smallest appropriate correction. Retest both the corrected restriction and legitimate access. If the seeded case is local, do not report it as a live incident.

**Day 83 · Saturday : Integrate, document, present (2–4h)**

**Lesson:** Explain application-owner attestation and remediation evidence, with an example before commands or portal steps.

**Lab:** Publish application inventory, effective API permission matrix, vendor due-diligence checklist and before/after grants. Document indirect ownership authority; use Microsoft incident case study for lessons.

**Assessment handover:** Complete the application grant and ownership assessment; update the [assessment register](curriculum/assessment-register.md) with evidence links, scope, status and remaining work. Present the result in plain language.

**Day 84 · Sunday : Optional review/catch-up (0–1h)**

**Optional review:** Explain why app principal, app registration, requested API permissions and granted permissions are distinct.

**Weekly completion:** Save the script, ticket, access tests, updated architecture and evidence. Brief the business owner; mark live versus simulated. Revisit any competency not yet demonstrated.

### Week 13 · SCIM and application provisioning

**Production-style ticket:** AFT-IAM-013: HR employee changes must correctly create, update or disable ExpenseHub accounts.

**Read this week:** [inbound provisioning API][R19], [identity governance][R21], [official SC-300 labs][R2], [SCIM endpoint tutorial][R59].

**Zero Trust assessment question:** HR marks an employee inactive while a downstream account remains enabled. Locate the provisioning failure and verify the target state.

**Assigned standards reading:** [NIST SP 800-53][ZT9], AC-2 account lifecycle; [800-53A][ZT7], selected account-management assessment objectives; SCIM documentation.

**Assessment output:** Provisioning lifecycle assessment with downstream verification. Use the [assessment template](curriculum/assessment-template.md); preserve unknowns and distinguish live from simulated evidence.

#### Daily plan: lesson followed by practice

**Day 85 · Monday : Learn (~2h)**

**Lesson:** Learn SSO vs provisioning, SCIM user/group operations, attributes, source/target mapping, matching identifiers, provisioning scope and error handling.

**Zero Trust connection:** Explain provisioning versus authentication and authorization.

**Worked example:** Discuss the weekly assessment question using existing Asterlock evidence. Identify the resource, decision, enforcement point and unknowns. No configuration change is required today.

**Day 86 · Tuesday : Build (~2h)**

**Lesson:** Explain attribute mappings, scope and authoritative sources, with an example before commands or portal steps.

**Lab:** Create a small supported SCIM integration or local SCIM-compatible mock; map synthetic Entra/HR identity attributes to the target with stable identifiers. Test a create/update/deactivate lifecycle.

**Day 87 · Wednesday : Automate (~2h)**

**Lesson:** Explain provisioning events and target inventory, with an example before commands or portal steps.

**Lab:** Build a PowerShell mapping validator and reconciliation report: source ID, expected target state, returned result, discrepancies and retry flags. Use mock fixtures if no supported connector is available.

**Day 88 · Thursday : Test (~2h)**

**Lesson:** Explain create/update/disable outcomes and failure reporting, with an example before commands or portal steps.

**Lab:** Verify an assigned employee is provisioned and can access their records, an unassigned employee cannot, and deactivation reaches the target. Document what the target does with existing sessions.

**Assessment lab:** Record at least one legitimate allow case and one prohibited or out-of-scope case where applicable. State which enforcement point was tested, preserve actual output, and explain any untested application or session behavior.

**Day 89 · Friday : Troubleshoot (~2h)**

**Lesson:** Explain matching errors, quarantine and stale target accounts, with an example before commands or portal steps.

**Lab:** A new user signs in successfully but is not provisioned. Trace mapping, scoping and target record; correct the root cause, reprocess and confirm state without a duplicate.

**Assessment lab:** Write the evidence-backed cause, business impact and smallest appropriate correction. Retest both the corrected restriction and legitimate access. If the seeded case is local, do not report it as a live incident.

**Day 90 · Saturday : Integrate, document, present (2–4h)**

**Lesson:** Explain source-to-target lifecycle evidence and unresolved delays, with an example before commands or portal steps.

**Lab:** Document HR-to-Entra-to-app data flow, matching assumptions, provisioning logs, failure/retry behavior and source authority; commit test results.

**Assessment handover:** Complete the provisioning lifecycle assessment with downstream verification; update the [assessment register](curriculum/assessment-register.md) with evidence links, scope, status and remaining work. Present the result in plain language.

**Day 91 · Sunday : Optional review/catch-up (0–1h)**

**Optional review:** Explain why SAML/OIDC authentication success does not establish lifecycle provisioning or complete offboarding.

**Weekly completion:** Save the script, ticket, access tests, updated architecture and evidence. Brief the business owner; mark live versus simulated. Revisit any competency not yet demonstrated.

### Week 14 · On-premises Active Directory

**Production-style ticket:** AFT-IAM-014: Asterlock's acquired team uses AD DS, not a cloud-only directory.

**Read this week:** [AD DS overview][R50], [AD DS DNS][R51], [Group Policy][R53].

**Zero Trust assessment question:** A directory structure is assumed to be a security boundary. Establish which AD permissions and policies actually enforce access.

**Assigned standards reading:** [NIST SP 800-207][ZT1], enterprise assets and trust boundaries; [800-53][ZT9], selected account and least-privilege controls.

**Assessment output:** AD delegation and policy-scope assessment. Use the [assessment template](curriculum/assessment-template.md); preserve unknowns and distinguish live from simulated evidence.

#### Daily plan: lesson followed by practice

**Day 92 · Monday : Learn (~2h)**

**Lesson:** Learn forest, domain, domain controller, DNS, LDAP, Kerberos, NTLM concepts, OU, group scope, UPN vs sAMAccountName and Group Policy.

**Zero Trust connection:** Explain AD DS objects, directory structure and security boundaries.

**Worked example:** Discuss the weekly assessment question using existing Asterlock evidence. Identify the resource, decision, enforcement point and unknowns. No configuration change is required today.

**Day 93 · Tuesday : Build (~2h)**

**Lesson:** Explain scoped lab administration and policy application, with an example before commands or portal steps.

**Lab:** If compatible virtualization and test Windows Server are available, build a small isolated AD DS lab with domain/DNS; create a test OU, synthetic users and security groups. Otherwise use a labeled topology/fixture.

**Day 94 · Wednesday : Automate (~2h)**

**Lesson:** Explain group, delegation and policy inventory, with an example before commands or portal steps.

**Lab:** Practice scoped AD PowerShell reads/CSV exports or work from fixtures; compare AD object identifiers/UPN with Entra identifiers. Produce group-membership inventory.

**Day 95 · Thursday : Test (~2h)**

**Lesson:** Explain permitted and prohibited delegated operations, with an example before commands or portal steps.

**Lab:** Demonstrate permitted vs denied access to a lab share or mock resource by group. Test a harmless OU-scoped GPO if available and document application scope separately from directory roles.

**Assessment lab:** Record at least one legitimate allow case and one prohibited or out-of-scope case where applicable. State which enforcement point was tested, preserve actual output, and explain any untested application or session behavior.

**Day 96 · Friday : Troubleshoot (~2h)**

**Lesson:** Explain DNS, policy scope and permission troubleshooting, with an example before commands or portal steps.

**Lab:** A synthetic domain user cannot sign in or locate the DC. Diagnose DNS, account or policy clues in the lab/fixtures; document the root cause and safe correction.

**Assessment lab:** Write the evidence-backed cause, business impact and smallest appropriate correction. Retest both the corrected restriction and legitimate access. If the seeded case is local, do not report it as a live incident.

**Day 97 · Saturday : Integrate, document, present (2–4h)**

**Lesson:** Explain hybrid dependencies and local directory risks, with an example before commands or portal steps.

**Lab:** Draw the acquired AD forest, domain controller/DNS, OUs, groups and Group Policy; record access scope, lab constraints and planned cloud integration.

**Assessment handover:** Complete the ad delegation and policy-scope assessment; update the [assessment register](curriculum/assessment-register.md) with evidence links, scope, status and remaining work. Present the result in plain language.

**Day 98 · Sunday : Optional review/catch-up (0–1h)**

**Optional review:** Explain how AD DS differs from Entra ID and how DNS and Kerberos relate to on-premises sign-in.

**Weekly completion:** Save the script, ticket, access tests, updated architecture and evidence. Brief the business owner; mark live versus simulated. Revisit any competency not yet demonstrated.

### Week 15 · Entra Connect, Cloud Sync and hybrid identity

**Production-style ticket:** AFT-IAM-015: Integrate a scoped portion of the acquired AD directory without duplicating employees.

**Read this week:** [password hash synchronization][R20], [Cloud Sync][R54], [synchronization tool comparison][R55], [SC-300 study guide][R1].

**Zero Trust assessment question:** A cloud attribute correction is overwritten by synchronization. Identify the authoritative source and assess matching and lifecycle controls.

**Assigned standards reading:** [NIST SP 800-63-4][ZT2], identity-system roles; [800-53][ZT9], account lifecycle; relevant hybrid source-authority documentation.

**Assessment output:** Source-authority matrix and hybrid lifecycle assessment. Use the [assessment template](curriculum/assessment-template.md); preserve unknowns and distinguish live from simulated evidence.

#### Daily plan: lesson followed by practice

**Day 99 · Monday : Learn (~2h)**

**Lesson:** Learn Connect Sync vs Cloud Sync capabilities, PHS vs PTA vs federation, source anchor, stable matching, source of authority and sync scope; compare current support and prerequisites.

**Zero Trust connection:** Explain source authority, matching and identity continuity.

**Worked example:** Discuss the weekly assessment question using existing Asterlock evidence. Identify the resource, decision, enforcement point and unknowns. No configuration change is required today.

**Day 100 · Tuesday : Build (~2h)**

**Lesson:** Explain safe sync scope and excluded privileged accounts, with an example before commands or portal steps.

**Lab:** Plan a scoped nonproduction synchronization route and validate supported prerequisites. If feasible, sync a small isolated test OU; otherwise simulate mapping/flows and explicitly mark live sync untested.

**Day 101 · Wednesday : Automate (~2h)**

**Lesson:** Explain source/target comparisons and sync evidence, with an example before commands or portal steps.

**Lab:** Write a reconciliation script comparing approved AD and Entra exports/fixtures: stable IDs, UPN, enabled status, authoritative source and differences.

**Day 102 · Thursday : Test (~2h)**

**Lesson:** Explain updates, disabled users and matching outcomes, with an example before commands or portal steps.

**Lab:** Test in-scope vs out-of-scope records and an attribute update flowing from the correct source. Do not overwrite cloud identities without matching validation. Verify intended state where live.

**Assessment lab:** Record at least one legitimate allow case and one prohibited or out-of-scope case where applicable. State which enforcement point was tested, preserve actual output, and explain any untested application or session behavior.

**Day 103 · Friday : Troubleshoot (~2h)**

**Lesson:** Explain mismatch and synchronization error diagnosis, with an example before commands or portal steps.

**Lab:** A synced employee is missing or incorrectly matched. Review source/target IDs, UPN, scope, status and sync/provisioning errors; demonstrate a safe resolution or fixture replay.

**Assessment lab:** Write the evidence-backed cause, business impact and smallest appropriate correction. Retest both the corrected restriction and legitimate access. If the seeded case is local, do not report it as a live incident.

**Day 104 · Saturday : Integrate, document, present (2–4h)**

**Lesson:** Explain hybrid trust dependencies and recovery limitations, with an example before commands or portal steps.

**Lab:** Update hybrid architecture and migration waves. Document source authority, PHS/PTA/federation trade-offs, sync failure runbook, rollback and observed limitations.

**Assessment handover:** Complete the source-authority matrix and hybrid lifecycle assessment; update the [assessment register](curriculum/assessment-register.md) with evidence links, scope, status and remaining work. Present the result in plain language.

**Day 105 · Sunday : Optional review/catch-up (0–1h)**

**Optional review:** Explain source anchors, matching, synchronization vs authentication, and why changing a cloud-side attribute may not persist for a synchronized identity.

**Weekly completion:** Save the script, ticket, access tests, updated architecture and evidence. Brief the business owner; mark live versus simulated. Revisit any competency not yet demonstrated.

## Phase III : Identity governance

### Week 16 · Joiner, mover and leaver lifecycle

**Production-style ticket:** AFT-IAM-016: HR reports five hires, one Finance-to-Engineering transfer, and one immediate termination.

**Read this week:** [identity governance][R21], [inbound provisioning API][R19], [sign-in logs][R5], [Graph delta queries][R29].

**Zero Trust assessment question:** A mover retains a former approval entitlement and a leaver retains a downstream session. Investigate these as distinct lifecycle failures.

**Assigned standards reading:** [NIST SP 800-63A-4][ZT3], proofing/enrollment roles and evidence concepts; [800-53][ZT9], AC-2 lifecycle; [800-63B-4][ZT4], authenticator lifecycle. An HR roster alone is not identity proofing.

**Assessment output:** Joiner/mover/leaver control assessment. Use the [assessment template](curriculum/assessment-template.md); preserve unknowns and distinguish live from simulated evidence.

#### Daily plan: lesson followed by practice

**Day 106 · Monday : Learn (~2h)**

**Lesson:** Learn birthright vs requested access, authoritative HR events, JML state transitions, access-removal SLA, downstream reconciliation and exceptions.

**Zero Trust connection:** Explain employment facts, identity proofing and entitlement approvals.

**Worked example:** Discuss the weekly assessment question using existing Asterlock evidence. Identify the resource, decision, enforcement point and unknowns. No configuration change is required today.

**Day 107 · Tuesday : Build (~2h)**

**Lesson:** Explain joiner/mover/leaver requirements and ownership, with an example before commands or portal steps.

**Lab:** Create lifecycle events from the synthetic roster; use licensed lifecycle workflows or approved Graph/PowerShell orchestration. Configure joiner and mover group decisions and a leaver state.

**Day 108 · Wednesday : Automate (~2h)**

**Lesson:** Explain lifecycle automation with approvals and evidence, with an example before commands or portal steps.

**Lab:** Automate dry-run and approved JML operations with stable IDs, safe retries, idempotency, structured logs and an error queue; start with fixtures before scoped changes.

**Day 109 · Thursday : Test (~2h)**

**Lesson:** Explain old-access removal and legitimate new-access tests, with an example before commands or portal steps.

**Lab:** Test each new hire's expected access, mover loses previous Finance records, leaver blocked on fresh resource requests, and downstream target state. Record session/token limitations separately.

**Assessment lab:** Record at least one legitimate allow case and one prohibited or out-of-scope case where applicable. State which enforcement point was tested, preserve actual output, and explain any untested application or session behavior.

**Day 110 · Friday : Troubleshoot (~2h)**

**Lesson:** Explain downstream grants versus retained sessions, with an example before commands or portal steps.

**Lab:** A terminated employee retains ExpenseHub access. Trace actual group/direct assignments, SCIM state, consent and resource enforcement; remediate the relevant path and verify at the resource.

**Assessment lab:** Write the evidence-backed cause, business impact and smallest appropriate correction. Retest both the corrected restriction and legitimate access. If the seeded case is local, do not report it as a live incident.

**Day 111 · Saturday : Integrate, document, present (2–4h)**

**Lesson:** Explain completion timing, residual access and retest evidence, with an example before commands or portal steps.

**Lab:** Commit JML automation, state diagram, completion time, retry logic, exceptions, approvals and positive/negative tests. Present HR-to-resource lifecycle to Security.

**Assessment handover:** Complete the joiner/mover/leaver control assessment; update the [assessment register](curriculum/assessment-register.md) with evidence links, scope, status and remaining work. Present the result in plain language.

**Day 112 · Sunday : Optional review/catch-up (0–1h)**

**Optional review:** Explain the difference between disablement, removing entitlements, downstream deprovisioning and session revocation.

**Weekly completion:** Save the script, ticket, access tests, updated architecture and evidence. Brief the business owner; mark live versus simulated. Revisit any competency not yet demonstrated.

### Week 17 · Entitlement management

**Production-style ticket:** AFT-IAM-017: Staff must request time-limited project access instead of receiving permanent broad access.

**Read this week:** [identity governance][R21], [Entra licensing][R23], [SC-300 study guide][R1].

**Zero Trust assessment question:** A temporary assignment becomes indefinite. Assess request approval, expiration and removal at the resource.

**Assigned standards reading:** [NIST SP 800-53][ZT9], AC-2, AC-5 and AC-6; [800-53A][ZT7], selected access-control assessment objectives.

**Assessment output:** Entitlement approval/expiry assessment. Use the [assessment template](curriculum/assessment-template.md); preserve unknowns and distinguish live from simulated evidence.

#### Daily plan: lesson followed by practice

**Day 113 · Monday : Learn (~2h)**

**Lesson:** Learn catalogs, access packages, resources, request policies, approvals, expiration/renewal, automatic assignment conditions and resource roles.

**Zero Trust connection:** Explain entitlements, justification and separation of duties.

**Worked example:** Discuss the weekly assessment question using existing Asterlock evidence. Identify the resource, decision, enforcement point and unknowns. No configuration change is required today.

**Day 114 · Tuesday : Build (~2h)**

**Lesson:** Explain request eligibility, approval and expiration, with an example before commands or portal steps.

**Lab:** Build an AFT project access package with scoped resources and distinct approvals using licensed capabilities, or a local workflow with the same decisions. Record owner and expiration.

**Day 115 · Wednesday : Automate (~2h)**

**Lesson:** Explain assignment inventory and exception tracking, with an example before commands or portal steps.

**Lab:** Script or simulate a read-only entitlement and assignment inventory listing requester, approver, source, resource and expiration; flag missing owner and expired exceptions.

**Day 116 · Thursday : Test (~2h)**

**Lesson:** Explain approved, rejected and expired access outcomes, with an example before commands or portal steps.

**Lab:** Test approved vs denied requests, timely expiry and residual direct grants. Verify resource access after approved assignment, and denial after removal where supported.

**Assessment lab:** Record at least one legitimate allow case and one prohibited or out-of-scope case where applicable. State which enforcement point was tested, preserve actual output, and explain any untested application or session behavior.

**Day 117 · Friday : Troubleshoot (~2h)**

**Lesson:** Explain missing approvers and lingering downstream access, with an example before commands or portal steps.

**Lab:** A project member retains access after package expiry. Trace whether direct group/app assignment or downstream state remains; remediate and re-test.

**Assessment lab:** Write the evidence-backed cause, business impact and smallest appropriate correction. Retest both the corrected restriction and legitimate access. If the seeded case is local, do not report it as a live incident.

**Day 118 · Saturday : Integrate, document, present (2–4h)**

**Lesson:** Explain time-bounded access findings and remediation, with an example before commands or portal steps.

**Lab:** Publish catalog/approval model and evidence. Add segregation-of-duties rules (e.g. no ExpenseHub self-approval), exception register, removal SLA and governance diagram.

**Assessment handover:** Complete the entitlement approval/expiry assessment; update the [assessment register](curriculum/assessment-register.md) with evidence links, scope, status and remaining work. Present the result in plain language.

**Day 119 · Sunday : Optional review/catch-up (0–1h)**

**Optional review:** Explain package entitlement vs underlying assignment, policy expiration and why a direct grant can outlive a package.

**Weekly completion:** Save the script, ticket, access tests, updated architecture and evidence. Brief the business owner; mark live versus simulated. Revisit any competency not yet demonstrated.

### Week 18 · Access reviews and external identities

**Production-style ticket:** AFT-IAM-018: Thirty modeled contractors/partners need governed access with a sponsor and expiry.

**Read this week:** [identity governance][R21], [cross-tenant access][R22], [Entra licensing][R23], [sign-in logs][R5].

**Zero Trust assessment question:** A contractor has no active sponsor but retains access. Evaluate guest trust, review decisions and removal evidence.

**Assigned standards reading:** [NIST SP 800-207][ZT1], no implicit trust from ownership/location; [800-63C-4][ZT5], federation trust context; [800-53][ZT9], account review.

**Assessment output:** Guest access review and sponsor assessment. Use the [assessment template](curriculum/assessment-template.md); preserve unknowns and distinguish live from simulated evidence.

#### Daily plan: lesson followed by practice

**Day 120 · Monday : Learn (~2h)**

**Lesson:** Learn B2B guests, partner identity and redemption, sponsors, external access settings, cross-tenant trust of MFA/device claims, access reviews and reviewer responsibility.

**Zero Trust connection:** Explain external identity, sponsorship and trust settings.

**Worked example:** Discuss the weekly assessment question using existing Asterlock evidence. Identify the resource, decision, enforcement point and unknowns. No configuration change is required today.

**Day 121 · Tuesday : Build (~2h)**

**Lesson:** Explain scoped invitations and explicit cross-tenant assumptions, with an example before commands or portal steps.

**Lab:** Invite an authorized lab guest; restrict it to a partner/project resource. Configure licensed review policies and, if possible, a second test-tenant trust scenario; otherwise model it.

**Day 122 · Wednesday : Automate (~2h)**

**Lesson:** Explain guest ownership and access-review inventory, with an example before commands or portal steps.

**Lab:** Create guest/entitlement review report using Graph/fixtures with last activity where available, sponsor/owner, access source, expiry and due review. Distinguish missing activity data from inactivity.

**Day 123 · Thursday : Test (~2h)**

**Lesson:** Explain review decisions and actual access removal, with an example before commands or portal steps.

**Lab:** Test guest assigned vs denied resource access; run approval/removal review decisions on the cohort or mock and verify the resource outcome. Validate cross-tenant assumptions separately.

**Assessment lab:** Record at least one legitimate allow case and one prohibited or out-of-scope case where applicable. State which enforcement point was tested, preserve actual output, and explain any untested application or session behavior.

**Day 124 · Friday : Troubleshoot (~2h)**

**Lesson:** Explain stale guests and unsupported trust assumptions, with an example before commands or portal steps.

**Lab:** A former contractor retains a direct group or app grant after review or package expiry. Reconstruct the remaining authorization path, remove it and verify denial.

**Assessment lab:** Write the evidence-backed cause, business impact and smallest appropriate correction. Retest both the corrected restriction and legitimate access. If the seeded case is local, do not report it as a live incident.

**Day 125 · Saturday : Integrate, document, present (2–4h)**

**Lesson:** Explain external-access findings with accountable owners, with an example before commands or portal steps.

**Lab:** Document review cadence, approval/denial evidence, external trust decisions, owner reassignment and offboarding runbook; update partner access architecture.

**Assessment handover:** Complete the guest access review and sponsor assessment; update the [assessment register](curriculum/assessment-register.md) with evidence links, scope, status and remaining work. Present the result in plain language.

**Day 126 · Sunday : Optional review/catch-up (0–1h)**

**Optional review:** Explain guest invitation vs app entitlement and review vs actual removal; discuss cross-tenant trust risks.

**Weekly completion:** Save the script, ticket, access tests, updated architecture and evidence. Brief the business owner; mark live versus simulated. Revisit any competency not yet demonstrated.

### Week 19 · Privileged Identity Management

**Production-style ticket:** AFT-IAM-019: Reduce standing privileged access while preserving on-call administration and recovery.

**Read this week:** [PIM for Groups][R24], [privileged account security operations][R8], [Entra RBAC][R6], [Entra licensing][R23].

**Zero Trust assessment question:** An eligible administrator is mistaken for an active one, while a separate standing grant remains. Assess all privilege paths.

**Assigned standards reading:** [NIST SP 800-53][ZT9], AC-5 and AC-6; [800-53A][ZT7], selected assessment objectives; [800-63B-4][ZT4], strong authentication context.

**Assessment output:** Privileged-access assessment and standing-access register. Use the [assessment template](curriculum/assessment-template.md); preserve unknowns and distinguish live from simulated evidence.

#### Daily plan: lesson followed by practice

**Day 127 · Monday : Learn (~2h)**

**Lesson:** Learn eligible vs active privilege, time-bound activation, approvals, MFA/context, PIM for Groups, role-assignable group constraints and Entra vs Azure role assignments.

**Zero Trust connection:** Explain eligible, active, standing and emergency privileges.

**Worked example:** Discuss the weekly assessment question using existing Asterlock evidence. Identify the resource, decision, enforcement point and unknowns. No configuration change is required today.

**Day 128 · Tuesday : Build (~2h)**

**Lesson:** Explain activation scope, approval, duration and recovery, with an example before commands or portal steps.

**Lab:** Configure a licensed pilot eligible lab group/role or simulate activation/approval/expiry. Preserve tested permanent emergency access. Record approval duration and scope.

**Day 129 · Wednesday : Automate (~2h)**

**Lesson:** Explain privilege-path inventory and alerts, with an example before commands or portal steps.

**Lab:** Script/fixture inventory of standing, eligible and active assignments, expiration, group/app owners and recovery exceptions; distinguish these data types in output.

**Day 130 · Thursday : Test (~2h)**

**Lesson:** Explain before/during/after activation operation tests, with an example before commands or portal steps.

**Lab:** Test eligible user before activation, during valid activation and after expiry through supported operations. Test an unauthorized request and validate recovery independently.

**Assessment lab:** Record at least one legitimate allow case and one prohibited or out-of-scope case where applicable. State which enforcement point was tested, preserve actual output, and explain any untested application or session behavior.

**Day 131 · Friday : Troubleshoot (~2h)**

**Lesson:** Explain standing assignments and group-based authority, with an example before commands or portal steps.

**Lab:** A user has an activated directory role but still cannot manage a resource. Investigate role plane, resource scope and active assignment rather than granting broader privileges.

**Assessment lab:** Write the evidence-backed cause, business impact and smallest appropriate correction. Retest both the corrected restriction and legitimate access. If the seeded case is local, do not report it as a live incident.

**Day 132 · Saturday : Integrate, document, present (2–4h)**

**Lesson:** Explain privilege exposure, exceptions and expiry evidence, with an example before commands or portal steps.

**Lab:** Document privileged access graph, standing-role baseline vs target, settings, approvals, expiry and rollback proof. Present administrative blast-radius reduction.

**Assessment handover:** Complete the privileged-access assessment and standing-access register; update the [assessment register](curriculum/assessment-register.md) with evidence links, scope, status and remaining work. Present the result in plain language.

**Day 133 · Sunday : Optional review/catch-up (0–1h)**

**Optional review:** Explain why PIM reduces standing authority but does not replace least privilege or emergency access.

**Weekly completion:** Save the script, ticket, access tests, updated architecture and evidence. Brief the business owner; mark live versus simulated. Revisit any competency not yet demonstrated.

### Week 20 · Enterprise identity architecture and practitioner assessment

**Production-style ticket:** AFT-IAM-020: Leadership asks you to prove the identity environment can be operated independently.

**Read this week:** [SC-300 study guide][R1], [official SC-300 labs][R2], [Entra RBAC][R6], [identity governance][R21], [privileged account security operations][R8], [workload CAE][R44].

**Zero Trust assessment question:** An independent reviewer must determine what workforce identity controls are effective and what remains unverified.

**Assigned standards reading:** [CISA ZTMM][ZT8], Identity pillar and cross-cutting capabilities; [NIST SP 800-53A][ZT7], assessment planning and results; [800-207][ZT1], architecture review.

**Baseline exercise:** Select a few applicable SCuBA identity requirements, inspect their configuration manually, and distinguish a configuration finding from a tested resource-access result. Automated collection is optional and requires reviewed scopes.

**Assessment output:** Workforce Zero Trust IAM assessment and practitioner checkpoint. Use the [assessment template](curriculum/assessment-template.md); preserve unknowns and distinguish live from simulated evidence.

#### Daily plan: lesson followed by practice

**Day 134 · Monday : Learn (~2h)**

**Lesson:** Review the current portfolio without following earlier lab instructions. Draw AFT identity source, authentication, application/resource authorization, access governance, hybrid identity and telemetry using actual implemented state and labeled gaps.

**Zero Trust connection:** Explain assessment scope, criteria, evidence and confidence.

**Worked example:** Discuss the weekly assessment question using existing Asterlock evidence. Identify the resource, decision, enforcement point and unknowns. No configuration change is required today.

**Day 135 · Tuesday : Build (~2h)**

**Lesson:** Explain independent business-scenario implementation, with an example before commands or portal steps.

**Lab:** Independently create and update a lab identity, assign narrowly scoped access, and demonstrate MFA/CA configuration or licensed simulation. Verify recovery; show the role/source of authority.

**Day 136 · Wednesday : Automate (~2h)**

**Lesson:** Explain reproducible control evidence and inventory, with an example before commands or portal steps.

**Lab:** Independently write a small validated PowerShell/Graph provisioning or group-assignment script with dry-run and safe repeat behavior. Explain scopes, inputs, error handling and rollback.

**Day 137 · Thursday : Test (~2h)**

**Lesson:** Explain fresh positive/negative tests across workforce controls, with an example before commands or portal steps.

**Lab:** Integrate or reconfigure an isolated existing SAML/OIDC app and run access matrix tests, including a denied ExpenseHub action; explain granted vs requested permissions and effective role scope.

**Assessment lab:** Record at least one legitimate allow case and one prohibited or out-of-scope case where applicable. State which enforcement point was tested, preserve actual output, and explain any untested application or session behavior.

**Day 138 · Friday : Troubleshoot (~2h)**

**Lesson:** Explain root cause and remediation of selected findings, with an example before commands or portal steps.

**Lab:** Solve the seeded case: a terminated Finance employee still accesses an application. Identify the remaining authorization path, validate at the resource, remediate safely, and explain JML/PIM design.

**Assessment lab:** Write the evidence-backed cause, business impact and smallest appropriate correction. Retest both the corrected restriction and legitimate access. If the seeded case is local, do not report it as a live incident.

**Day 139 · Saturday : Integrate, document, present (2–4h)**

**Lesson:** Explain technical report, executive briefing and maturity limitations, with an example before commands or portal steps.

**Lab:** Complete the formal checkpoint rubric below, give an architecture/handover presentation and assemble the workforce portfolio. If practitioner standard is met, draft resume bullets and target junior IAM roles; otherwise create a remediation week.

**Assessment handover:** Complete the workforce zero trust iam assessment and practitioner checkpoint; update the [assessment register](curriculum/assessment-register.md) with evidence links, scope, status and remaining work. Present the result in plain language.

**Day 140 · Sunday : Optional review/catch-up (0–1h)**

**Optional review:** Optional reflection: identify SC-300 gaps using current objectives, plan remaining work and avoid representing simulated features as live implementation.

**Weekly completion:** Save the script, ticket, access tests, updated architecture and evidence. Brief the business owner; mark live versus simulated. Revisit any competency not yet demonstrated.

## Phase IV : Identity engineering

### Week 21 · Identity logging and monitoring

**Production-style ticket:** AFT-IAM-021: Security needs visibility across workforce, provisioning and non-human identity activity.

**Read this week:** [sign-in logs][R5], [service principal sign-ins][R25], [privileged account security operations][R8], [SC-300 study guide][R1].

**Zero Trust assessment question:** A successful token issuance event is being used as proof of a business transaction. Determine which logs can establish each action.

**Assigned standards reading:** [NIST SP 800-53][ZT9], selected AU-2, AU-6 and AU-12 controls; [800-53A][ZT7], audit assessment objectives; [800-207][ZT1], telemetry inputs.

**Assessment output:** Logging coverage assessment and event provenance map. Use the [assessment template](curriculum/assessment-template.md); preserve unknowns and distinguish live from simulated evidence.

#### Daily plan: lesson followed by practice

**Day 141 · Monday : Learn (~2h)**

**Lesson:** Learn interactive/noninteractive users, service principal, managed identity, audit, provisioning and resource logs; actor, client, target, status, timestamps and correlation ID.

**Zero Trust connection:** Explain event sources, identifiers, retention and observation limits.

**Worked example:** Discuss the weekly assessment question using existing Asterlock evidence. Identify the resource, decision, enforcement point and unknowns. No configuration change is required today.

**Day 142 · Tuesday : Build (~2h)**

**Lesson:** Explain minimal collection scope and cost controls, with an example before commands or portal steps.

**Lab:** Inventory existing lab log types; configure budgeted diagnostic routing and retention if available, or use synthetic fixtures with explicit provenance. Record what has never been logged.

**Day 143 · Wednesday : Automate (~2h)**

**Lesson:** Explain sanitized event collection and correlation, with an example before commands or portal steps.

**Lab:** Use scoped Graph/PowerShell or local fixtures to generate a structured identity activity report for selected identities, filtering timestamps and deduplicating rows; no raw identity tokens.

**Day 144 · Thursday : Test (~2h)**

**Lesson:** Explain known-event detection and missing-event checks, with an example before commands or portal steps.

**Lab:** Verify a benign directory change produces the expected audit record and a sign-in produces relevant telemetry; prove that sign-in evidence does not necessarily establish resource activity.

**Assessment lab:** Record at least one legitimate allow case and one prohibited or out-of-scope case where applicable. State which enforcement point was tested, preserve actual output, and explain any untested application or session behavior.

**Day 145 · Friday : Troubleshoot (~2h)**

**Lesson:** Explain time, ingestion and log-source gaps, with an example before commands or portal steps.

**Lab:** Security sees activity after termination. Differentiate noninteractive refresh, app-only principal and normal user activity based on available events; note unknowns rather than guessing.

**Assessment lab:** Write the evidence-backed cause, business impact and smallest appropriate correction. Retest both the corrected restriction and legitimate access. If the seeded case is local, do not report it as a live incident.

**Day 146 · Saturday : Integrate, document, present (2–4h)**

**Lesson:** Explain visibility coverage and evidence retention assessment, with an example before commands or portal steps.

**Lab:** Create telemetry architecture, retention/cost and coverage matrix, collection permissions and evidence index. Map app/resource activity gaps and owners.

**Assessment handover:** Complete the logging coverage assessment and event provenance map; update the [assessment register](curriculum/assessment-register.md) with evidence links, scope, status and remaining work. Present the result in plain language.

**Day 147 · Sunday : Optional review/catch-up (0–1h)**

**Optional review:** Explain which log type answers who changed an entitlement vs who authenticated vs what a resource accepted.

**Weekly completion:** Save the script, ticket, access tests, updated architecture and evidence. Brief the business owner; mark live versus simulated. Revisit any competency not yet demonstrated.

### Week 22 · KQL and identity threat detection

**Production-style ticket:** AFT-IAM-022: SOC needs actionable identity detections, not simply raw logs.

**Read this week:** [sign-in logs][R5], [service principal sign-ins][R25], [privileged account security operations][R8], [Midnight Blizzard case study][R18], [SC-300 study guide][R1], [KQL for Sentinel tutorial][R60].

**Zero Trust assessment question:** A suspicious sign-in alert lacks supporting context. Correlate evidence, test benign explanations and document confidence.

**Assigned standards reading:** [NIST SP 800-207][ZT1], telemetry supporting policy decisions; [800-53A][ZT7], test evidence; relevant KQL documentation.

**Assessment output:** Identity investigation with tested detection logic. Use the [assessment template](curriculum/assessment-template.md); preserve unknowns and distinguish live from simulated evidence.

#### Daily plan: lesson followed by practice

**Day 148 · Monday : Learn (~2h)**

**Lesson:** Learn KQL time windows, where/project/extend, summarize, joins and aggregation; Microsoft Sentinel concepts and log-table differences. Use budgeted workspace or realistic fixtures.

**Zero Trust connection:** Explain identity detections, hypotheses and false positives.

**Worked example:** Discuss the weekly assessment question using existing Asterlock evidence. Identify the resource, decision, enforcement point and unknowns. No configuration change is required today.

**Day 149 · Tuesday : Build (~2h)**

**Lesson:** Explain synthetic cases and known expected observations, with an example before commands or portal steps.

**Lab:** Create baseline queries for privileged assignments, credential changes, consent grants, repeated failed authentication and emergency-account use. Identify required columns and source logs.

**Day 150 · Wednesday : Automate (~2h)**

**Lesson:** Explain KQL correlation and repeatable queries, with an example before commands or portal steps.

**Lab:** Build a PowerShell/Graph or fixture tool to export selected events into a triage report; maintain queries and test records in Git. Avoid exposing identity identifiers outside the lab.

**Day 151 · Thursday : Test (~2h)**

**Lesson:** Explain detection matches, misses and benign controls, with an example before commands or portal steps.

**Lab:** Run detections against known benign and simulated suspicious events. Measure true/false matches, threshold rationale, logging gaps and alert severity; do not equate absence of results with absence of risk.

**Assessment lab:** Record at least one legitimate allow case and one prohibited or out-of-scope case where applicable. State which enforcement point was tested, preserve actual output, and explain any untested application or session behavior.

**Day 152 · Friday : Troubleshoot (~2h)**

**Lesson:** Explain query errors and unsupported conclusions, with an example before commands or portal steps.

**Lab:** A newly granted application permission triggers an alert. Correlate audit, app principal, consent and subsequent sign-in/resource events using timestamps and IDs; document confidence and limitations.

**Assessment lab:** Write the evidence-backed cause, business impact and smallest appropriate correction. Retest both the corrected restriction and legitimate access. If the seeded case is local, do not report it as a live incident.

**Day 153 · Saturday : Integrate, document, present (2–4h)**

**Lesson:** Explain investigation timeline and detection-quality report, with an example before commands or portal steps.

**Lab:** Publish a detection pack, alert ownership/triage runbook, query test data and investigation timeline; brief Security on priority controls.

**Assessment handover:** Complete the identity investigation with tested detection logic; update the [assessment register](curriculum/assessment-register.md) with evidence links, scope, status and remaining work. Present the result in plain language.

**Day 154 · Sunday : Optional review/catch-up (0–1h)**

**Optional review:** Demonstrate a KQL investigation without step-by-step instructions and explain the source coverage/false-positive trade-offs.

**Weekly completion:** Save the script, ticket, access tests, updated architecture and evidence. Brief the business owner; mark live versus simulated. Revisit any competency not yet demonstrated.

### Week 23 · Non-human identities and application credentials

**Production-style ticket:** AFT-IAM-023: Inventory service identities and reduce unused or long-lived credentials.

**Read this week:** [Workload ID FAQ][R26], [workload CA][R27], [service principal sign-ins][R25], [app/service principal model][R7].

**Zero Trust assessment question:** A service principal has no owner and permissions beyond its task. Assess lifecycle, credential exposure and reachable resources.

**Assigned standards reading:** [NIST SP 800-207A][ZT10], application/service identities and access policy; [800-53][ZT9], selected account/least-privilege controls.

**Assessment output:** Non-human identity inventory and risk assessment. Use the [assessment template](curriculum/assessment-template.md); preserve unknowns and distinguish live from simulated evidence.

#### Daily plan: lesson followed by practice

**Day 155 · Monday : Learn (~2h)**

**Lesson:** Learn service accounts, app registrations/service principals, certificates vs secrets, workload identities, app-only permissions, owners, creation, rotation, expiration and supported workload-risk/CA eligibility.

**Zero Trust connection:** Explain human versus workload identity and control differences.

**Worked example:** Discuss the weekly assessment question using existing Asterlock evidence. Identify the resource, decision, enforcement point and unknowns. No configuration change is required today.

**Day 156 · Tuesday : Build (~2h)**

**Lesson:** Explain ownership, business purpose and credential lifecycle, with an example before commands or portal steps.

**Lab:** Register or inspect a tightly scoped app-only test reporting job; compare supported secret/certificate authentication in isolated test resources with no sensitive data. Review only needed permissions.

**Day 157 · Wednesday : Automate (~2h)**

**Lesson:** Explain NHI grants, credential expiry and sign-in inventory, with an example before commands or portal steps.

**Lab:** Expand Graph/PowerShell inventory to owner, purpose, credential metadata/expiry, actual grants and activity if available. Never collect/export private key material or secret values.

**Day 158 · Thursday : Test (~2h)**

**Lesson:** Explain intended resource allow and out-of-scope deny, with an example before commands or portal steps.

**Lab:** Test permitted read vs denied write on a harmless API/resource; rotate a restricted test credential and verify old credential cannot obtain new access tokens (record existing-token behavior separately).

**Assessment lab:** Record at least one legitimate allow case and one prohibited or out-of-scope case where applicable. State which enforcement point was tested, preserve actual output, and explain any untested application or session behavior.

**Day 159 · Friday : Troubleshoot (~2h)**

**Lesson:** Explain expired credentials and unexplained permissions, with an example before commands or portal steps.

**Lab:** The reporting job fails after rotation. Use service-principal logs and credential metadata to locate the cause, recover intended service and confirm old grant/credential removal where applicable.

**Assessment lab:** Write the evidence-backed cause, business impact and smallest appropriate correction. Retest both the corrected restriction and legitimate access. If the seeded case is local, do not report it as a live incident.

**Day 160 · Saturday : Integrate, document, present (2–4h)**

**Lesson:** Explain NHI findings with owner and containment plan, with an example before commands or portal steps.

**Lab:** Publish AFT's modeled NHI inventory and live subset, owners, purposes, lifecycle/rotation controls, workload CA/ID Protection coverage and risks.

**Assessment handover:** Complete the non-human identity inventory and risk assessment; update the [assessment register](curriculum/assessment-register.md) with evidence links, scope, status and remaining work. Present the result in plain language.

**Day 161 · Sunday : Optional review/catch-up (0–1h)**

**Optional review:** Explain when app-only authentication is required, why human MFA does not apply, and how ownerless identities amplify risk.

**Weekly completion:** Save the script, ticket, access tests, updated architecture and evidence. Brief the business owner; mark live versus simulated. Revisit any competency not yet demonstrated.

### Week 24 · Managed identities, Azure RBAC and Key Vault

**Production-style ticket:** AFT-IAM-024: Azure workloads need scoped resource access without application-managed credentials.

**Read this week:** [Entra RBAC][R6], [workload federation][R28], [Workload ID FAQ][R26], [AZ-104 study guide][R56].

**Zero Trust assessment question:** A secretless workload still has excessive resource rights. Assess the identity-to-resource assignment and correct scope.

**Assigned standards reading:** [NIST SP 800-207A][ZT10], service identity and enforcement; selected workload examples in [SP 1800-35][ZT6].

**Assessment output:** Managed-identity resource-access assessment. Use the [assessment template](curriculum/assessment-template.md); preserve unknowns and distinguish live from simulated evidence.

#### Daily plan: lesson followed by practice

**Day 162 · Monday : Learn (~2h)**

**Lesson:** Learn system- vs user-assigned managed identities; Azure subscription/resource group/resource scopes, management vs data plane roles, Key Vault authorization and credential ownership.

**Zero Trust connection:** Explain managed identities versus authorization scope.

**Worked example:** Discuss the weekly assessment question using existing Asterlock evidence. Identify the resource, decision, enforcement point and unknowns. No configuration change is required today.

**Day 163 · Tuesday : Build (~2h)**

**Lesson:** Explain resource boundaries and least-privilege roles, with an example before commands or portal steps.

**Lab:** Create a disposable Azure resource and supported compute identity if within budget. Assign one minimal data-plane role for a dummy object; otherwise model permissions and use harmless fixtures.

**Day 164 · Wednesday : Automate (~2h)**

**Lesson:** Explain identity attachments and resource-grant evidence, with an example before commands or portal steps.

**Lab:** Write a PowerShell/Azure CLI and/or Graph report joining principal/resource IDs, role assignments, scope and intended data-plane access. Record cost controls and scope.

**Day 165 · Thursday : Test (~2h)**

**Lesson:** Explain allowed dummy operation and denied unrelated operation, with an example before commands or portal steps.

**Lab:** Test managed identity allowed read vs denied write/broader-resource access. Verify resource-side enforcement and compare with an Entra directory role that has no corresponding Azure role.

**Assessment lab:** Record at least one legitimate allow case and one prohibited or out-of-scope case where applicable. State which enforcement point was tested, preserve actual output, and explain any untested application or session behavior.

**Day 166 · Friday : Troubleshoot (~2h)**

**Lesson:** Explain wrong identity, audience, scope or propagation, with an example before commands or portal steps.

**Lab:** A test workload authenticates but cannot read the dummy vault/resource. Check resource audience, identity attachment, RBAC plane/scope and propagation where relevant; apply only required authorization.

**Assessment lab:** Write the evidence-backed cause, business impact and smallest appropriate correction. Retest both the corrected restriction and legitimate access. If the seeded case is local, do not report it as a live incident.

**Day 167 · Saturday : Integrate, document, present (2–4h)**

**Lesson:** Explain secretless design benefits and remaining access risk, with an example before commands or portal steps.

**Lab:** Document Azure identity-to-resource architecture, system/user lifecycle, least-privilege role set, budget and cleanup/rollback plan. Present the two-role-plane difference.

**Assessment handover:** Complete the managed-identity resource-access assessment; update the [assessment register](curriculum/assessment-register.md) with evidence links, scope, status and remaining work. Present the result in plain language.

**Day 168 · Sunday : Optional review/catch-up (0–1h)**

**Optional review:** Explain why Key Vault management privileges differ from data permissions and how a managed identity obtains authorized access.

**Weekly completion:** Save the script, ticket, access tests, updated architecture and evidence. Brief the business owner; mark live versus simulated. Revisit any competency not yet demonstrated.

### Week 25 · Workload identity federation and CI/CD

**Production-style ticket:** AFT-IAM-025: Move GitHub deployments from persistent secrets to restricted Entra federation.

**Read this week:** [workload federation][R28], [Entra RBAC][R6], [Workload ID FAQ][R26].

**Zero Trust assessment question:** A deployment trust accepts a broader repository context than intended. Narrow the trust and verify approved and unapproved test contexts.

**Assigned standards reading:** [NIST SP 800-207A][ZT10], workload trust and policy; [800-63C-4][ZT5] for federation concepts only, not workload assurance claims; provider federation documentation.

**Assessment output:** CI/CD federation assessment and context test matrix. Use the [assessment template](curriculum/assessment-template.md); preserve unknowns and distinguish live from simulated evidence.

#### Daily plan: lesson followed by practice

**Day 169 · Monday : Learn (~2h)**

**Lesson:** Learn OIDC external issuer, subject, audience, federated credential matching, token exchange, repository/branch/environment boundaries and separate development/production-like identities.

**Zero Trust connection:** Explain issuer, subject, audience and workload trust boundaries.

**Worked example:** Discuss the weekly assessment question using existing Asterlock evidence. Identify the resource, decision, enforcement point and unknowns. No configuration change is required today.

**Day 170 · Tuesday : Build (~2h)**

**Lesson:** Explain repository/environment restrictions and resource scope, with an example before commands or portal steps.

**Lab:** Create a test GitHub deployment identity with a narrowly scoped Azure role. Configure approved repo/environment trust and a harmless OIDC-authenticated workflow; keep dummy resources only.

**Day 171 · Wednesday : Automate (~2h)**

**Lesson:** Explain federated trust and deployment-permission inventory, with an example before commands or portal steps.

**Lab:** Use Graph/PowerShell/Azure CLI to report federated credentials, identity owner and role scope; compare expected issuer/subject/audience with approved workflow context without exposing tokens.

**Day 172 · Thursday : Test (~2h)**

**Lesson:** Explain approved context allow and nonmatching context deny, with an example before commands or portal steps.

**Lab:** Test authorized context succeeds, nonmatching context fails to federate, and broad-resource operations are denied; use synthetic fixtures where workflow or cloud access is unavailable.

**Assessment lab:** Record at least one legitimate allow case and one prohibited or out-of-scope case where applicable. State which enforcement point was tested, preserve actual output, and explain any untested application or session behavior.

**Day 173 · Friday : Troubleshoot (~2h)**

**Lesson:** Explain trust mismatch versus resource permission failure, with an example before commands or portal steps.

**Lab:** A workflow fails token exchange or resource authorization. Investigate exact trust parameters and resource scope, distinguish token acquisition from resource permission and re-test.

**Assessment lab:** Write the evidence-backed cause, business impact and smallest appropriate correction. Retest both the corrected restriction and legitimate access. If the seeded case is local, do not report it as a live incident.

**Day 174 · Saturday : Integrate, document, present (2–4h)**

**Lesson:** Explain credential reduction and federation-boundary evidence, with an example before commands or portal steps.

**Lab:** Publish secretless CI workflow, trust diagram, test evidence, environment approvals and rollback. Show who may alter trust or scope and why that affects blast radius.

**Assessment handover:** Complete the ci/cd federation assessment and context test matrix; update the [assessment register](curriculum/assessment-register.md) with evidence links, scope, status and remaining work. Present the result in plain language.

**Day 175 · Sunday : Optional review/catch-up (0–1h)**

**Optional review:** Explain GitHub-issued token vs Entra token, what the federation binds and where Azure ultimately authorizes requests.

**Weekly completion:** Save the script, ticket, access tests, updated architecture and evidence. Brief the business owner; mark live versus simulated. Revisit any competency not yet demonstrated.

### Week 26 · Advanced PowerShell and Graph automation

**Production-style ticket:** AFT-IAM-026: Refactor Asterlock's brittle scripts into safe reusable identity engineering modules.

**Read this week:** [Graph delta queries][R29], [Graph PowerShell SDK][R47], [PowerShell getting started][R45], [consent policies][R17].

**Zero Trust assessment question:** A successful automation run silently skips failures. Assess completeness, privilege, error handling and repeat execution.

**Assigned standards reading:** [NIST SP 800-53A][ZT7], repeatable assessment methods; [800-207][ZT1], telemetry and policy feedback.

**Assessment output:** Automation control assessment and regression suite. Use the [assessment template](curriculum/assessment-template.md); preserve unknowns and distinguish live from simulated evidence.

#### Daily plan: lesson followed by practice

**Day 176 · Monday : Learn (~2h)**

**Lesson:** Review Graph delegated/app-only authentication, least permissions, v1.0/beta, filtering, pagination, delta queries, throttling/Retry-After and typed errors. Revisit PowerShell functions, objects, testing and modules.

**Zero Trust connection:** Explain automation identity, evidence completeness and failure states.

**Worked example:** Discuss the weekly assessment question using existing Asterlock evidence. Identify the resource, decision, enforcement point and unknowns. No configuration change is required today.

**Day 177 · Tuesday : Build (~2h)**

**Lesson:** Explain bounded changes, approval and dry-run controls, with an example before commands or portal steps.

**Lab:** Refactor roster and entitlement inventory into reusable modules with structured input/output; implement supported pagination/delta tracking and stable identifier matching.

**Day 178 · Wednesday : Automate (~2h)**

**Lesson:** Explain paging, retries, validation and structured results, with an example before commands or portal steps.

**Lab:** Build error handling, dry-run, idempotent apply, checkpoint/retry and test fixtures. Use app-only authorization only for a scoped, justified test purpose; keep credentials out of source.

**Day 179 · Thursday : Test (~2h)**

**Lesson:** Explain partial failure, rerun and unauthorized change tests, with an example before commands or portal steps.

**Lab:** Run positive and negative module tests (malformed record, missing permission, partial failure and no-change rerun); validate that repeated calls do not duplicate identities or grants.

**Assessment lab:** Record at least one legitimate allow case and one prohibited or out-of-scope case where applicable. State which enforcement point was tested, preserve actual output, and explain any untested application or session behavior.

**Day 180 · Friday : Troubleshoot (~2h)**

**Lesson:** Explain silent skips and unexpected data changes, with an example before commands or portal steps.

**Lab:** A partial onboarding batch fails after some approved changes. Identify completed operations, resume safely, reconcile actual state and document remaining exceptions.

**Assessment lab:** Write the evidence-backed cause, business impact and smallest appropriate correction. Retest both the corrected restriction and legitimate access. If the seeded case is local, do not report it as a live incident.

**Day 181 · Saturday : Integrate, document, present (2–4h)**

**Lesson:** Explain automation assurance report and operating instructions, with an example before commands or portal steps.

**Lab:** Commit module README, function tests, least-privilege permission table, change logs and rollback; demonstrate a recurring job using the repo's supported authentication pattern.

**Assessment handover:** Complete the automation control assessment and regression suite; update the [assessment register](curriculum/assessment-register.md) with evidence links, scope, status and remaining work. Present the result in plain language.

**Day 182 · Sunday : Optional review/catch-up (0–1h)**

**Optional review:** Independently write a small query or idempotent function and explain why requested vs effective permissions and efficient paging matter.

**Weekly completion:** Save the script, ticket, access tests, updated architecture and evidence. Brief the business owner; mark live versus simulated. Revisit any competency not yet demonstrated.

### Week 27 · Terraform and IAM as code

**Production-style ticket:** AFT-IAM-027: Move a supported subset of directory configuration to reviewed, reproducible infrastructure as code.

**Read this week:** [Terraform AzureAD provider][R30], [EntraExporter][R31], [Maester][R41], [workload federation][R28].

**Zero Trust assessment question:** A manual tenant change diverges from the approved baseline. Detect drift, explain impact and review a bounded repair.

**Assigned standards reading:** [NIST SP 800-53][ZT9], selected CM-3 and CM-6; [800-53A][ZT7], change/configuration assessment; [SCuBA][ZT11] and [Maester][ZT12] methodology.

**Assessment output:** Configuration drift and continuous-assessment portfolio. Use the [assessment template](curriculum/assessment-template.md); preserve unknowns and distinguish live from simulated evidence.

#### Daily plan: lesson followed by practice

**Day 183 · Monday : Learn (~2h)**

**Lesson:** Learn Terraform azuread vs azurerm purpose, providers, version pinning, state sensitivity, import, plan/apply, drift, CI validation and approval workflows.

**Zero Trust connection:** Explain desired state, change authority and sensitive state files.

**Worked example:** Discuss the weekly assessment question using existing Asterlock evidence. Identify the resource, decision, enforcement point and unknowns. No configuration change is required today.

**Day 184 · Tuesday : Build (~2h)**

**Lesson:** Explain reviewed plans and least-privilege deployment, with an example before commands or portal steps.

**Lab:** Define a small lab group/app or supported policy using versioned Terraform and restricted permissions. Review plan; apply only after scope/rollback/approval checks, or demonstrate a fixture plan.

**Day 185 · Wednesday : Automate (~2h)**

**Lesson:** Explain baseline checks and versioned evidence, with an example before commands or portal steps.

**Lab:** Write a PowerShell config diff or validation helper against sanitized desired/observed state. Export Graph-visible configuration with EntraExporter where authorized; do not assume export is full restore.

**Day 186 · Thursday : Test (~2h)**

**Lesson:** Explain drift detection and legitimate-change regression, with an example before commands or portal steps.

**Lab:** Test intended plan change, unchanged repeat plan, detected drift and denied unapproved modification where supported. Protect state and never publish it or embedded credentials.

**Assessment lab:** Record at least one legitimate allow case and one prohibited or out-of-scope case where applicable. State which enforcement point was tested, preserve actual output, and explain any untested application or session behavior.

**Day 187 · Friday : Troubleshoot (~2h)**

**Lesson:** Explain provider gaps, partial applies and false positives, with an example before commands or portal steps.

**Lab:** A manual test-group change creates drift. Inspect plan and intended design, decide whether to import/reconcile/roll back, and verify the corrected state.

**Assessment lab:** Write the evidence-backed cause, business impact and smallest appropriate correction. Retest both the corrected restriction and legitimate access. If the seeded case is local, do not report it as a live incident.

**Day 188 · Saturday : Integrate, document, present (2–4h)**

**Lesson:** Explain continuous assessment results and exception handling, with an example before commands or portal steps.

**Lab:** Add reviewed IAM CI checks, provider pinning, least-privilege deployment plan, evidence and recovery documentation. Publish engineering portfolio milestone combining Weeks 23–27.

**Assessment handover:** Complete the configuration drift and continuous-assessment portfolio; update the [assessment register](curriculum/assessment-register.md) with evidence links, scope, status and remaining work. Present the result in plain language.

**Day 189 · Sunday : Optional review/catch-up (0–1h)**

**Optional review:** Explain state, import, drift, configuration review, and why policy-as-code cannot prove all runtime authorization properties.

**Weekly completion:** Save the script, ticket, access tests, updated architecture and evidence. Brief the business owner; mark live versus simulated. Revisit any competency not yet demonstrated.

## Phase V : AI-agent identity

### Week 28 · Microsoft Entra Agent ID

**Production-style ticket:** AFT-IAM-028: Approve twelve modeled internal agents with accountable owners and scoped runtime identities.

**Read this week:** [agent identity architecture][R32], [agent blueprints][R33], [Agent ID overview][R34], [agent licensing/discovery][R35], [agent management][R38].

**Zero Trust assessment question:** An agent identity lacks a sponsor or clear purpose. Determine the supported object model, owner and resource authority.

**Assigned standards reading:** [NIST SP 800-207A][ZT10], service identities as background; [800-207][ZT1], explicit authorization. Apply these principles to supported agent features without implying agent-specific NIST certification.

**Assessment output:** Agent identity ownership and lifecycle assessment. Use the [assessment template](curriculum/assessment-template.md); preserve unknowns and distinguish live from simulated evidence.

#### Daily plan: lesson followed by practice

**Day 190 · Monday : Learn (~2h)**

**Lesson:** Learn Agent ID vs app/service principal vs agent user account; blueprint, blueprint principal, single-/multi-instance approaches, sponsorship, explicit/inherited permissions and feature/preview constraints.

**Zero Trust connection:** Explain agent identity, sponsor and lifecycle accountability.

**Worked example:** Discuss the weekly assessment question using existing Asterlock evidence. Identify the resource, decision, enforcement point and unknowns. No configuration change is required today.

**Day 191 · Tuesday : Build (~2h)**

**Lesson:** Explain supported preview/licensing boundaries and safe lab scope, with an example before commands or portal steps.

**Lab:** Define agent registry across Finance, HR, Support, Engineering and Security. Choose identity type/blueprint pattern and provision a supported subset if available; otherwise use labeled ordinary app-principal mocks.

**Day 192 · Wednesday : Automate (~2h)**

**Lesson:** Explain agent inventory and permissions evidence, with an example before commands or portal steps.

**Lab:** Build a registry validation/inventory script joining agent, blueprint, sponsor, approved tools, grants, status and owner; query only available authorized supported Graph data, preserving mock distinctions.

**Day 193 · Thursday : Test (~2h)**

**Lesson:** Explain supported lifecycle and access-boundary tests, with an example before commands or portal steps.

**Lab:** Test distinct agent attribution and scoped harmless resource access where available; demonstrate missing/unapproved permission denial. Document agent user account vs agent identity CA/licensing boundaries.

**Assessment lab:** Record at least one legitimate allow case and one prohibited or out-of-scope case where applicable. State which enforcement point was tested, preserve actual output, and explain any untested application or session behavior.

**Day 194 · Friday : Troubleshoot (~2h)**

**Lesson:** Explain missing ownership and misunderstood object relationships, with an example before commands or portal steps.

**Lab:** A new HR or research agent requests broad Graph access. Determine purpose and authority, reject/narrow unnecessary request, confirm actual grants and sponsor approval workflow.

**Assessment lab:** Write the evidence-backed cause, business impact and smallest appropriate correction. Retest both the corrected restriction and legitimate access. If the seeded case is local, do not report it as a live incident.

**Day 195 · Saturday : Integrate, document, present (2–4h)**

**Lesson:** Explain agent control inventory and untested capabilities, with an example before commands or portal steps.

**Lab:** Publish twelve-agent registry, blueprint design, lifecycle/sponsor reassignment, permission constraints and discovery gaps. Keep agent platform preview-specific behavior explicitly marked.

**Assessment handover:** Complete the agent identity ownership and lifecycle assessment; update the [assessment register](curriculum/assessment-register.md) with evidence links, scope, status and remaining work. Present the result in plain language.

**Day 196 · Sunday : Optional review/catch-up (0–1h)**

**Optional review:** Explain why an ordinary app registration is not Agent ID and how individual logical-agent identity improves accountability.

**Weekly completion:** Save the script, ticket, access tests, updated architecture and evidence. Brief the business owner; mark live versus simulated. Revisit any competency not yet demonstrated.

### Week 29 · Agent delegation, tool authorization and governance

**Production-style ticket:** AFT-IAM-029: Finance agent may read and draft mock payments but cannot approve or execute.

**Read this week:** [OAuth On-Behalf-Of flow][R36], [agent Conditional Access][R37], [agent management][R38], [RFC 9700 OAuth security BCP][R15], [MCP authorization security considerations][R61].

**Zero Trust assessment question:** An agent can call a tool but must not approve its own or unauthorized expenses. Assess delegated and app-only authority independently.

**Assigned standards reading:** [NIST SP 800-207][ZT1], per-resource authorization; [800-207A][ZT10], service policy; supported OBO and MCP authorization guidance.

**Assessment output:** Agent tool authorization and human-approval matrix. Use the [assessment template](curriculum/assessment-template.md); preserve unknowns and distinguish live from simulated evidence.

#### Daily plan: lesson followed by practice

**Day 197 · Monday : Learn (~2h)**

**Lesson:** Learn autonomous app-only access vs delegated access, OAuth OBO, resource/audience binding, tool-level action checks, prompt injection as a confused-deputy risk, human approvals and MCP authorization concepts.

**Zero Trust connection:** Explain user delegation, app authority and tool enforcement.

**Worked example:** Discuss the weekly assessment question using existing Asterlock evidence. Identify the resource, decision, enforcement point and unknowns. No configuration change is required today.

**Day 198 · Tuesday : Build (~2h)**

**Lesson:** Explain bounded tool actions and human approval requirements, with an example before commands or portal steps.

**Lab:** Use the protected ExpenseHub/invoice mock API. Define user → agent → API/tool chain and enforce read/draft vs restricted approvals, separate human authorization and resource-specific trust.

**Day 199 · Wednesday : Automate (~2h)**

**Lesson:** Explain principal/action/resource traces without sensitive tokens, with an example before commands or portal steps.

**Lab:** Build a scoped authorization test harness with synthetic test inputs, agent/actor identity, required action, expected result and actual response. Validate data handling without exposing tokens or real payments.

**Day 200 · Thursday : Test (~2h)**

**Lesson:** Explain allowed action, forbidden action and approval tests, with an example before commands or portal steps.

**Lab:** Run allowed read/draft, denied approve/execute, wrong audience, missing scope, unrelated-user context and revoked-identity tests where supported. Compare agent CA control coverage with application enforcement; note API-key bypass boundary.

**Assessment lab:** Record at least one legitimate allow case and one prohibited or out-of-scope case where applicable. State which enforcement point was tested, preserve actual output, and explain any untested application or session behavior.

**Day 201 · Friday : Troubleshoot (~2h)**

**Lesson:** Explain confused-deputy assumptions and missing action checks, with an example before commands or portal steps.

**Lab:** An untrusted synthetic document requests an unauthorized approval tool action. Verify the resource rejects it even when the agent authenticates; investigate whether policy/grant or application layer is responsible.

**Assessment lab:** Write the evidence-backed cause, business impact and smallest appropriate correction. Retest both the corrected restriction and legitimate access. If the seeded case is local, do not report it as a live incident.

**Day 202 · Saturday : Integrate, document, present (2–4h)**

**Lesson:** Explain agent authorization assessment and containment evidence, with an example before commands or portal steps.

**Lab:** Publish delegated/automatic action architecture, agent approval matrix, action logs, containment runbook and measured revocation limitations, preserving platform vs mock distinctions.

**Assessment handover:** Complete the agent tool authorization and human-approval matrix; update the [assessment register](curriculum/assessment-register.md) with evidence links, scope, status and remaining work. Present the result in plain language.

**Day 203 · Sunday : Optional review/catch-up (0–1h)**

**Optional review:** Explain why a valid agent token is insufficient to authorize business actions, and what evidence proves a prohibited operation was denied.

**Weekly completion:** Save the script, ticket, access tests, updated architecture and evidence. Brief the business owner; mark live versus simulated. Revisit any competency not yet demonstrated.

## Phase VI : Identity security auditing

### Week 30 · Identity security assessment and effective permission graphs

**Production-style ticket:** AFT-IAM-030: Audit wants to know what any identity can actually reach, including indirect authority.

**Read this week:** [graph-based identity security research][R39], [AzureHound][R40], [Maester][R41], [CISA ScubaGear][R42], [CISA SCuBA baselines][ZT11], [EntraExporter][R31].

**Zero Trust assessment question:** A posture score hides an indirect privilege path. Validate selected findings against actual grants and protected actions.

**Assigned standards reading:** [NIST SP 800-53A][ZT7], assessment analysis; [CISA ZTMM][ZT8], maturity evidence; [SCuBA][ZT11] and [Maester][ZT12], documented check coverage.

**Assessment output:** Risk-ranked identity assessment with validated findings. Use the [assessment template](curriculum/assessment-template.md); preserve unknowns and distinguish live from simulated evidence.

#### Daily plan: lesson followed by practice

**Day 204 · Monday : Learn (~2h)**

**Lesson:** Read the Microsoft cloud permission-graph paper. Learn nodes, edges, role assignment/ownership/consent relationships, reachable authority and independent configuration baselines.

**Zero Trust connection:** Explain configuration posture versus effective resource access.

**Worked example:** Discuss the weekly assessment question using existing Asterlock evidence. Identify the resource, decision, enforcement point and unknowns. No configuration change is required today.

**Day 205 · Tuesday : Build (~2h)**

**Lesson:** Explain read-only assessment scope and tool permissions, with an example before commands or portal steps.

**Lab:** Collect read-only approved lab security metadata or use graph fixtures; optionally use AzureHound/BloodHound on the isolated authorized lab. Run scoped Maester/SCuBA checks where supported.

**Day 206 · Wednesday : Automate (~2h)**

**Lesson:** Explain permission relationships and reproducible baseline checks, with an example before commands or portal steps.

**Lab:** Write Graph/PowerShell or local graph analysis to report relationships such as group ownership and membership, app ownership/grants and role scope; add checks for ownerless NHIs, excessive grants and undocumented CA exclusions.

**Day 207 · Thursday : Test (~2h)**

**Lesson:** Explain manual validation and false-positive assessment, with an example before commands or portal steps.

**Lab:** Verify a modeled indirect permission relationship and confirm relevant controls with independent evidence. Run custom tests for valid and invalid configurations; compare baseline results to AFT requirements.

**Assessment lab:** Record at least one legitimate allow case and one prohibited or out-of-scope case where applicable. State which enforcement point was tested, preserve actual output, and explain any untested application or session behavior.

**Day 208 · Friday : Troubleshoot (~2h)**

**Lesson:** Explain risk-ranked remediation of confirmed findings, with an example before commands or portal steps.

**Lab:** An ordinary-looking test identity is flagged because of a modeled indirect ownership path. Establish reachable business impact without performing privilege escalation, remove unnecessary ownership and verify rerun.

**Assessment lab:** Write the evidence-backed cause, business impact and smallest appropriate correction. Retest both the corrected restriction and legitimate access. If the seeded case is local, do not report it as a live incident.

**Day 209 · Saturday : Integrate, document, present (2–4h)**

**Lesson:** Explain coverage, uncertainty and justified maturity conclusions, with an example before commands or portal steps.

**Lab:** Publish a risk-ranked assessment with scope, evidence, direct/indirect permissions, justified findings, remediation tests and remaining blind spots. Update identity architecture and control inventory.

**Assessment handover:** Complete the risk-ranked identity assessment with validated findings; update the [assessment register](curriculum/assessment-register.md) with evidence links, scope, status and remaining work. Present the result in plain language.

**Day 210 · Sunday : Optional review/catch-up (0–1h)**

**Optional review:** Explain why configuration compliance, direct assignments and reachable authority are different, and demonstrate the independently checked finding.

**Weekly completion:** Save the script, ticket, access tests, updated architecture and evidence. Brief the business owner; mark live versus simulated. Revisit any competency not yet demonstrated.

### Week 31 · Identity incident response

**Production-style ticket:** AFT-IAM-031: Simulated compromised enterprise integration may retain access to sensitive mock data.

**Read this week:** [Midnight Blizzard case study][R18], [workload CAE][R44], [CAE troubleshooting][R11], [service principal sign-ins][R25], [privileged account security operations][R8].

**Zero Trust assessment question:** A simulated compromised integration retains an independent access path after a user is disabled. Contain and verify each path.

**Assigned standards reading:** [NIST SP 800-207][ZT1], threat assumptions and access decisions; [800-53][ZT9], selected IR-4/IR-5; [800-53A][ZT7], assessment evidence.

**Assessment output:** Identity incident report and containment/recovery tests. Use the [assessment template](curriculum/assessment-template.md); preserve unknowns and distinguish live from simulated evidence.

#### Daily plan: lesson followed by practice

**Day 211 · Monday : Learn (~2h)**

**Lesson:** Study Microsoft Midnight Blizzard guidance; learn human vs NHI compromise triage, impact, credential/consent changes, containment, preservation and resource-side activity vs token issuance.

**Zero Trust connection:** Explain assume compromise, evidence preservation and business impact.

**Worked example:** Discuss the weekly assessment question using existing Asterlock evidence. Identify the resource, decision, enforcement point and unknowns. No configuration change is required today.

**Day 212 · Tuesday : Build (~2h)**

**Lesson:** Explain safe incident tabletop with known synthetic events, with an example before commands or portal steps.

**Lab:** Set up a harmless lab/tabletop incident with known synthetic events, timestamps, app grants and baseline. Preserve evidence and establish business impact questions; do not compromise real identities.

**Day 213 · Wednesday : Automate (~2h)**

**Lesson:** Explain identity/resource correlation and incident timeline, with an example before commands or portal steps.

**Lab:** Use KQL and PowerShell/Graph or fixtures to correlate principal, client, credential change, grants, actor and resource activity; output a timeline with confirmed vs unknown events.

**Day 214 · Thursday : Test (~2h)**

**Lesson:** Explain fresh-request denial and existing-session observations, with an example before commands or portal steps.

**Lab:** Safely restrict the affected isolated account/principal, revoke applicable sessions/consents, remove unnecessary test credentials and verify fresh requests are denied; measure supported cached token/session behavior separately.

**Assessment lab:** Record at least one legitimate allow case and one prohibited or out-of-scope case where applicable. State which enforcement point was tested, preserve actual output, and explain any untested application or session behavior.

**Day 215 · Friday : Troubleshoot (~2h)**

**Lesson:** Explain independent app-only authority and residual grants, with an example before commands or portal steps.

**Lab:** Incident ticket: apparent compromise remains after a user is disabled. Distinguish existing token behavior, independent app-only access, direct grants and downstream authorization, then test the actual remaining path.

**Assessment lab:** Write the evidence-backed cause, business impact and smallest appropriate correction. Retest both the corrected restriction and legitimate access. If the seeded case is local, do not report it as a live incident.

**Day 216 · Saturday : Integrate, document, present (2–4h)**

**Lesson:** Explain restoration, lessons learned and verified containment, with an example before commands or portal steps.

**Lab:** Restore legitimate service under approved least privilege, record incident timeline, residual access, prevention/detection controls, rollback and verified remediation. Give technical and executive briefings.

**Assessment handover:** Complete the identity incident report and containment/recovery tests; update the [assessment register](curriculum/assessment-register.md) with evidence links, scope, status and remaining work. Present the result in plain language.

**Day 217 · Sunday : Optional review/catch-up (0–1h)**

**Optional review:** Explain why credential removal, consent removal, disabling a principal and token expiry/CAE are related but distinct operations.

**Weekly completion:** Save the script, ticket, access tests, updated architecture and evidence. Brief the business owner; mark live versus simulated. Revisit any competency not yet demonstrated.

### Week 32 · Enterprise IAM audit and engineering handover

**Production-style ticket:** AFT-IAM-032: Leadership needs a defensible audit of the same identity environment developed over the program.

**Read this week:** [SC-300 study guide][R1], [identity governance][R21], [workload federation][R28], [graph-based identity security research][R39], [Maester][R41], [CISA SCuBA baselines][ZT11].

**Zero Trust assessment question:** Leadership needs a defensible assessment of the same environment, including improvements, unresolved risks and unsupported claims.

**Assigned standards reading:** [NIST SP 800-207][ZT1], architecture review; [800-53A][ZT7], reporting and evidence; [CISA ZTMM][ZT8], scoped maturity comparison; revisit relevant [SP 1800-35][ZT6] examples.

**Assessment output:** Final Zero Trust IAM assessment, remediation portfolio and handover. Use the [assessment template](curriculum/assessment-template.md); preserve unknowns and distinguish live from simulated evidence.

#### Daily plan: lesson followed by practice

**Day 218 · Monday : Learn (~2h)**

**Lesson:** Define audit scope, evidence freshness, control coverage, exceptions, live vs simulated features and risk criteria. Revisit the original HR roster and initial configuration baseline.

**Zero Trust connection:** Explain assessment scope, sampled controls and evidence freshness.

**Worked example:** Discuss the weekly assessment question using existing Asterlock evidence. Identify the resource, decision, enforcement point and unknowns. No configuration change is required today.

**Day 219 · Tuesday : Build (~2h)**

**Lesson:** Explain independent workforce and application retesting, with an example before commands or portal steps.

**Lab:** Independently retest workforce, SSO, API authorization, CA, JML, PIM, external identity and hybrid controls. Complete the ExpenseHub allowed/denied matrix and record actual or simulated evidence.

**Day 220 · Wednesday : Automate (~2h)**

**Lesson:** Explain repeatable posture, inventory and authorization checks, with an example before commands or portal steps.

**Lab:** Run the automation modules, NHI/agent inventory, selected security checks and terraform validation. Verify output, false positives, scopes, state handling and change approvals.

**Day 221 · Thursday : Test (~2h)**

**Lesson:** Explain workload/agent boundaries and containment regression, with an example before commands or portal steps.

**Lab:** Retest workload federation and resource permissions, agent tool authorization and containment; compare effective-access graph and control evidence to baseline.

**Assessment lab:** Record at least one legitimate allow case and one prohibited or out-of-scope case where applicable. State which enforcement point was tested, preserve actual output, and explain any untested application or session behavior.

**Day 222 · Friday : Troubleshoot (~2h)**

**Lesson:** Explain remediation and independent retest of three findings, with an example before commands or portal steps.

**Lab:** Select three reproducible case findings, prioritize by business impact and reachable access, remediate under change control, and perform regression tests. Record any simulation or unavailable behavior honestly.

**Assessment lab:** Write the evidence-backed cause, business impact and smallest appropriate correction. Retest both the corrected restriction and legitimate access. If the seeded case is local, do not report it as a live incident.

**Day 223 · Saturday : Integrate, document, present (2–4h)**

**Lesson:** Explain executive briefing, technical handover and competency evidence, with an example before commands or portal steps.

**Lab:** Complete the graduation competency rubric and three linked portfolio projects. Deliver an executive summary, technical audit report, runbooks and 10-minute walkthrough; perform an approved test change with rollback.

**Assessment handover:** Complete the final zero trust iam assessment, remediation portfolio and handover; update the [assessment register](curriculum/assessment-register.md) with evidence links, scope, status and remaining work. Present the result in plain language.

**Day 224 · Sunday : Optional review/catch-up (0–1h)**

**Optional review:** Optional final retrospective: list remaining gaps, compare measured outcomes, plan interviews/certification follow-up and select one deeper specialization.

**Weekly completion:** Save the script, ticket, access tests, updated architecture and evidence. Brief the business owner; mark live versus simulated. Revisit any competency not yet demonstrated.

## Formal Week 20 practitioner and employment checkpoint

Use a fresh synthetic scenario, no tutorial open during the first attempt. Documentation is allowed during the real engineering repair but distinguish independent solution from guided completion. Aim for **practitioner** in all eight core competencies before progressing. Score each item 0 = unattempted, 1 = explain/guided, 2 = independent implementation/troubleshooting, 3 = independently automate/test/defend; do not label a simulated premium feature as live. For license-blocked tasks, show simulated competence and record the specific unverified live behavior.

| Competency | Independent demonstration |
|---|---|
| Directory administration | Create/update a synthetic employee, assign least privilege, and identify scope/owner. |
| Authentication and CA | Design and test a scoped policy, explain policy decision, recovery and limitations. |
| App integration | Integrate or reconfigure SAML/OIDC test app; verify application assignment and a protected operation. |
| Effective authorization | Trace actual grants and validate at the resource using a positive and negative request. |
| Troubleshooting | Identify why the terminated Finance employee still has an authorization path; show the evidence and re-test. |
| Automation | Write a small Graph/PowerShell provisioning or reporting task with least privileges and idempotent/dry-run controls. |
| JML and governance | Design and test onboarding/transfer/termination, review access, identify stale grants, and explain external access. |
| PIM and recovery | Explain scope, eligibility, active role, expiry, emergency access, ownership and separation of duties. |

The checkpoint is a progression gate, not a fixed exam date. If a task is below practitioner or test evidence is missing, spend targeted catch-up sessions on the weak topic and retest before advancing. Score simulation honestly; seek access to a suitable licensed lab when possible.

**Employment checkpoint:** If core competencies are demonstrated, assemble Project 1, three short case studies and a resume tailored to junior IAM engineer, IAM analyst, identity operations engineer, Entra administrator, IAM support engineer or junior identity security engineer roles. Begin applications after Week 20, continuing Weeks 21–32 while applying. Do not wait for the end of the program. Explain what you actually implemented, simulated and independently troubleshot. Paid enterprise experience is not implied by a portfolio.

## Graduation: competency and evidence checklist

Mark each item only after independently explaining, implementing, troubleshooting and demonstrating evidence (with live vs simulated status explicit). Engineering level means repeating/automating the change with access and failure tests, documenting design trade-offs and rollback.

- [ ] Entra administration (objects, groups, roles, scopes, admin delegation).
- [ ] Authentication security (MFA, methods, CA, device/session boundaries, recovery).
- [ ] Application identity (SAML, OAuth/OIDC, consent, service principals and actual grants).
- [ ] Governance (joiner/mover/leaver, reviews, access packages, external identities, PIM).
- [ ] Hybrid identity (AD DS/DNS/OUs, sync, matching and source authority).
- [ ] Automation (PowerShell, Graph, paging/retries, idempotency, Terraform/IaC controls).
- [ ] Workload identity (certificates, managed identity, federated trusts, scope).
- [ ] Security operations (identity logs, KQL, correlation, investigation and containment).
- [ ] Authorization engineering (effective grants, indirect authority, resource/action enforcement, agent delegation).
- [ ] Engineering assurance (allowed/denied tests, rollback, documentation, remediation and evidence).

Track actual JML completion time, stale/ownerless identities, privileged standing assignments (document recovery exceptions), broad app grants, expiring credentials, policy exceptions, review completion, detection accuracy, agent permission exceptions and regression results. Use the same measurement definitions at baseline and graduation; these are proposed measures, not claimed results.

## Final portfolio: three interconnected projects

| Project | Deliverables | Milestone |
|---|---|---|
| 1. Enterprise workforce identity management | Tenant architecture; user/group administration; CA/MFA; SAML/OIDC/SCIM; hybrid identity; JML; access reviews; PIM; scoped authorization and support tickets | Week 20 |
| 2. Identity engineering and automation | PowerShell/Graph modules; NHI inventory; credential lifecycle; monitoring; managed identity; GitHub federation; Terraform/IaC review; test automation | Week 27 |
| 3. Identity security and audit | Effective permission and privilege graphs; threat detection; agent authorization; incident case study; privileged access assessment; remediation/retest and executive briefing | Week 32 |

All three are parts of the same Asterlock company simulation and repository, not three disconnected demos. Advanced topics are integral specialization rather than optional certification extras; Agent ID is emerging technology, so emphasize durable resource authorization, delegation and evidence over a particular preview feature.


## Portfolio repository
```text
asterlock-entra-iam/
  architecture/        # diagrams, tenant model, decision records
  fixtures/            # synthetic HR roster and log fixtures
  tickets/             # weekly problem, investigation, resolution
  terraform/           # supported resources; no state or secrets
  scripts/             # Graph, JML, inventory, validation
  policies/            # redacted CA / PIM / consent design
  governance/          # access packages, SoD, reviews
  workloads/           # identity inventory and federation design
  agents/              # sponsors, blueprints, authorization tests
  detections/          # KQL and documented data prerequisites
  tests/               # Maester or custom regression tests
  evidence/            # sanitized, dated results and screenshots
  audit/               # findings, severity rationale, remediation
  runbooks/            # operational and incident handover
```


## Certification strategy

- **SC-300:** Primary Entra implementation credential. Prepare through the labs; confirm the current official exam outline and assess readiness, including workload identity, before scheduling. No fixed exam date.
- **[CSA CCZT][ZT13]:** Primary vendor-neutral Zero Trust credential. Study alongside architecture and assessment lessons; use the official preparation material and readiness checks. Passing it does not demonstrate implementation by itself.
- **[Okta Professional then Administrator][ZT14]:** Planned second-platform credentials. Add bounded comparison exercises for SSO, lifecycle and policy when lab access is available; retain Entra as the main 32-week environment. Do not assume an Okta sandbox or add an entire second mandatory workload. Check current prerequisites before registration.
- **Optional later:** SC-200 for identity investigation/detection; ISC2 Zero Trust Strategy or Forrester for advisory work; GDSA for broader defensive architecture. These are electives, not completion requirements. SC-100 is not part of the planned path. No certification purchase is authorized by this document.

## Curated sources

This reading list preserves the original project research and adds more explicit PowerShell, Graph, Active Directory, device, hybrid and certification resources for the expanded program. Microsoft feature availability and licensing change; verify prerequisites in the actual tenant.

### Official documentation, standards and training
[R1]: https://learn.microsoft.com/en-us/certifications/resources/study-guides/sc-300
[R2]: https://github.com/MicrosoftLearning/SC-300-Identity-and-Access-Administrator
[R3]: https://learn.microsoft.com/en-us/entra/verified-id/how-to-create-a-free-developer-account
[R4]: https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/security-emergency-access
[R5]: https://learn.microsoft.com/azure/active-directory/reports-monitoring/concept-sign-ins
[R6]: https://learn.microsoft.com/entra/identity/role-based-access-control/custom-overview
[R7]: https://learn.microsoft.com/en-us/entra/identity-platform/how-applications-are-added
[R8]: https://learn.microsoft.com/en-us/entra/architecture/security-operations-privileged-accounts
[R9]: https://learn.microsoft.com/en-us/entra/identity/conditional-access/what-if-tool
[R10]: https://learn.microsoft.com/en-us/azure/active-directory/conditional-access/troubleshoot-conditional-access
[R11]: https://learn.microsoft.com/en-us/entra/identity/conditional-access/howto-continuous-access-evaluation-troubleshoot
[R12]: https://learn.microsoft.com/entra/identity/conditional-access/deployment-guide-token-protection-windows
[R13]: https://learn.microsoft.com/en-us/entra/identity/enterprise-apps/add-application-portal-setup-sso
[R14]: https://learn.microsoft.com/en-us/entra/identity/enterprise-apps/troubleshoot-saml-based-sso
[R15]: https://datatracker.ietf.org/doc/html/rfc9700/
[R17]: https://learn.microsoft.com/en-us/entra/identity/enterprise-apps/manage-app-consent-policies
[R18]: https://www.microsoft.com/en-us/security/blog/2024/01/25/midnight-blizzard-guidance-for-responders-on-nation-state-attack/
[R19]: https://learn.microsoft.com/en-us/azure/active-directory/app-provisioning/inbound-provisioning-api-faqs
[R20]: https://learn.microsoft.com/en-us/entra/identity/hybrid/connect/whatis-phs
[R21]: https://learn.microsoft.com/en-us/entra/id-governance/identity-governance-overview
[R22]: https://learn.microsoft.com/en-us/entra/external-id/cross-tenant-access-settings-b2b-collaboration
[R23]: https://learn.microsoft.com/entra/fundamentals/licensing
[R24]: https://learn.microsoft.com/en-us/entra/id-governance/privileged-identity-management/concept-pim-for-groups
[R25]: https://learn.microsoft.com/en-us/entra/identity/monitoring-health/concept-service-principal-sign-ins
[R26]: https://learn.microsoft.com/en-us/entra/workload-id/workload-identities-faqs
[R27]: https://learn.microsoft.com/en-gb/entra/identity/conditional-access/workload-identity
[R28]: https://learn.microsoft.com/en-us/entra/workload-id/workload-identity-federation
[R29]: https://learn.microsoft.com/en-us/graph/delta-query-overview
[R30]: https://registry.terraform.io/providers/hashicorp/azuread/latest/docs
[R31]: https://github.com/microsoft/EntraExporter
[R32]: https://learn.microsoft.com/en-us/entra/agent-id/how-to-plan-agent-identity-architecture
[R33]: https://learn.microsoft.com/en-us/entra/agent-id/agent-blueprint
[R34]: https://learn.microsoft.com/en-us/entra/agent-id/agent-identities
[R35]: https://learn.microsoft.com/en-us/entra/agent-id/discovered-agents
[R36]: https://learn.microsoft.com/en-us/entra/identity-platform/v2-oauth2-on-behalf-of-flow
[R37]: https://learn.microsoft.com/en-us/entra/identity/conditional-access/agent-id
[R38]: https://learn.microsoft.com/en-us/entra/agent-id/manage-agent-identities-organization
[R39]: https://link.springer.com/article/10.1007/s10207-023-00751-6
[R40]: https://github.com/SpecterOps/AzureHound
[R41]: https://github.com/maester365/maester
[R42]: https://github.com/cisagov/ScubaGear
[R43]: https://github.com/cisagov/ScubaGear
[R44]: https://learn.microsoft.com/en-us/entra/identity/conditional-access/concept-continuous-access-evaluation-workload
[R45]: https://learn.microsoft.com/en-us/powershell/scripting/learn/ps101/01-getting-started
[R46]: https://learn.microsoft.com/en-us/graph/graph-explorer/graph-explorer-overview
[R47]: https://learn.microsoft.com/en-us/powershell/microsoftgraph/get-started
[R48]: https://learn.microsoft.com/en-us/entra/identity/devices/overview
[R49]: https://learn.microsoft.com/en-us/entra/identity/conditional-access/policy-alt-all-users-compliant-hybrid-or-mfa
[R50]: https://learn.microsoft.com/en-us/windows-server/identity/ad-ds/active-directory-domain-services
[R51]: https://learn.microsoft.com/en-us/windows-server/identity/ad-ds/plan/dns-and-ad-ds
[R52]: https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/admin-units-restricted-management
[R53]: https://learn.microsoft.com/en-us/windows-server/identity/ad-ds/manage/group-policy/group-policy-overview
[R54]: https://learn.microsoft.com/en-us/entra/identity/hybrid/cloud-sync/what-is-cloud-sync
[R55]: https://learn.microsoft.com/en-us/entra/identity/hybrid/sync-tools
[R56]: https://learn.microsoft.com/certifications/resources/study-guides/az-104
[R57]: https://learn.microsoft.com/en-us/credentials/certifications/exams/SC-200
[R58]: https://learn.microsoft.com/en-us/certifications/identity-and-access-administrator/
[R59]: https://learn.microsoft.com/en-us/entra/identity/app-provisioning/use-scim-to-provision-users-and-groups
[R60]: https://learn.microsoft.com/en-us/kusto/query/tutorials/common-tasks-microsoft-sentinel?view=microsoft-sentinel
[R61]: https://modelcontextprotocol.org/specification/2026-07-28/basic/authorization/security-considerations

- SC-300 exam outline and [official labs][R2] are the core reference.
- [OAuth 2.0 Security BCP][R15] : modern protocol requirements and why older practices are unsafe.
- [CISA SCuBA Entra baseline][R43] : independent configuration baseline (adapt to organizational risk).
- [Microsoft licensing matrix][R23] : consult before buying or activating features.

### Academic research (look up these exact titles in Google Scholar)
- [Start thinking in graphs: using graphs to address critical attack paths in a Microsoft cloud tenant][R39], Elmiger et al., International Journal of Information Security 23 (2024), 467–485. Apply the graph methodology to effective permissions and remediation.

### Industry case study and open-source projects
- [Microsoft's Midnight Blizzard responder guidance][R18] : audit OAuth grants, app-only authority and service principals.
- [Maester][R41] and [ScubaGear][R42] : automated posture assessments and test customization; pin supported versions.
- [EntraExporter][R31] : Graph-visible configuration inventory; do not assume an export is a full restore.
- [AzureHound][R40] : data collection for permitted lab permission-graph analysis.
- [Terraform provider][R30] : versioned directory configuration.
- [ROADtools documentation](https://github.com/dirkjanm/ROADtools/wiki/roadlib) : advanced reference for understanding identity/token data models; use only on your own isolated, authorized lab.

### Employer signals reviewed
The following example roles informed priorities rather than serving as a statistical labor-market survey:
- [Kalles Group Entra ID Engineer Consultant](https://builtin.com/job/entra-id-engineer-consultant-access-management-identity-governance/11824897): CA, governance, SSO, SCIM, migration, Graph, automation, hybrid identity.
- [RELEX Senior IAM Engineer](https://builtin.com/job/senior-iam-engineer-entra-id/11252723): identity operations, Graph automation, monitoring, CI/CD/IaC, governance, incident response.
- [IAM Experts Entra ID Specialist](https://iamexperts.consulting/wp-content/uploads/2025/05/IAM-Experts_Microsoft-Entra-ID-Specialist_May-2025.pdf#page=2): federation protocols, PIM, access reviews, scripting, synchronization and troubleshooting.

Job postings, licensing, previews and product functionality may change. This is a drafted curriculum; the labs have not yet been executed, and premium/preview functionality must be verified in the tenant before implementation.

### Zero Trust reading and assessment references

[ZT1]: https://csrc.nist.gov/pubs/sp/800/207/final
[ZT2]: https://csrc.nist.gov/pubs/sp/800/63/4/final
[ZT3]: https://csrc.nist.gov/pubs/sp/800/63/a/4/final
[ZT4]: https://csrc.nist.gov/pubs/sp/800/63/b/4/final
[ZT5]: https://csrc.nist.gov/pubs/sp/800/63/c/4/final
[ZT6]: https://csrc.nist.gov/pubs/sp/1800/35/final
[ZT7]: https://csrc.nist.gov/pubs/sp/800/53/a/r5/final
[ZT8]: https://www.cisa.gov/sites/default/files/2023-04/zero_trust_maturity_model_v2_508.pdf
[ZT9]: https://csrc.nist.gov/pubs/sp/800/53/r5/upd1/final
[ZT10]: https://csrc.nist.gov/pubs/sp/800/207/a/final
[ZT11]: https://github.com/cisagov/ScubaGear
[ZT12]: https://maester.dev/
[ZT13]: https://cloudsecurityalliance.org/education/cczt/
[ZT14]: https://certification.okta.com/page/core-certification-exams

Use the final publications and their current errata. Weekly assignments select topics rather than require entire publications. Before extracting a normative requirement, record the exact edition and section used in the assessment. An analogy to a framework is not proof of conformance.
