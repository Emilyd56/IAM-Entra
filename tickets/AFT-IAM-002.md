# AFT-IAM-002: lab tenant and recovery baseline

| Field | Value |
|---|---|
| Requester | HR and Security, fictional exercise stakeholders |
| Owner | Learner acting as IAM engineer |
| Scope | Dedicated lab directory bootstrap, ordinary identity, administrator authentication, and recovery planning |
| Approval | Learner performed guided lab setup; no external stakeholder approval claimed |
| Status | In progress; independent emergency recovery unresolved |

## Requirement

Establish the lab identity control plane with separated ordinary and administrative use, documented identity properties, and a tested recovery path before restrictive policy changes.

## Implemented or observed

- [x] Learner accessed new directory and inspected tenant properties.
- [x] Learner inspected bootstrap administrator's user type and role.
- [x] Learner created ordinary account and verified first sign-in, password change, and Authenticator registration.
- [x] Learner enabled personal-account two-step verification and successfully tested fresh administrator sign-in.
- [x] Learner confirmed Security defaults enabled.
- [x] Learner inspected successful sign-in and Add user audit events.
- [x] Learner ran sample and live Graph reads, matching the lab user and tenant IDs with the portal; post-lesson review pending.

These are live learner-reported observations. See [evidence and limits](../evidence/week-02/README.md).

## Outstanding

- [x] Learner confirmed Microsoft Entra ID Free.
- [ ] Confirm actual Azure subscription offer.
- [ ] Verify authentication-method details where logs provide them.
- [ ] Establish independent emergency credentials and required emergency accounts.
- [ ] Test emergency sign-in and relevant administrative recovery operations.
- [ ] Complete remaining Week 2 directory, Graph, troubleshooting, and handover exercises.

## Recovery and change constraints

The learner has one phone and no independent authentication device. Additional accounts relying on that same phone would not solve device-loss recovery. Do not disable Security defaults, remove the working administrator, or enforce restrictive access policies to complete a lab. Read-only inspection can continue. Personal account recovery mechanisms are distinct from a tested cloud-only Entra emergency-access plan.

Account creation can be reversed through a scoped, approved lab-user removal after reviewing dependencies; no removal is currently requested. No recovery scenario has been demonstrated, and no closure or independent proficiency is claimed.
