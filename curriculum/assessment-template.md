# Zero Trust IAM assessment template

Copy this template for a real lesson assessment. It is not evidence that any control passed. Keep the case identifier stable through remediation and retest. Use synthetic or sanitized data only.

## Scope and question

- Case ID and related AFT ticket:
- Assessor and assessment date/time, including timezone:
- Business request and resource/action being protected:
- Principals in scope and accountable business/resource owner:
- Environment: live lab / local simulation / tabletop:
- What is excluded or unavailable:
- Requirement source, edition/version and exact section:
- Why this requirement applies; any tailoring and rationale:
- Risk if the control fails:

## Control design

- Identity/attribute source and its authority:
- Authentication and relevant context signals:
- Policy decision and enforcement points:
- Entitlement, scope, duration and approval requirements:
- Who can change the policy, entitlement or source attributes:
- Removal/revocation behavior and session dependencies:
- Exceptions, owner, justification and review/expiry date:
- Prerequisites: permissions, entitlement, budget, recovery and rollback:

## Procedure and evidence

Use the relevant examine, interview and test methods. A simulated stakeholder interview is a tabletop assumption, not an actual interview.

| Method | Procedure | Evidence reference | What the evidence can and cannot establish |
|---|---|---|---|
| Examine | Inspect authoritative source, policy or assignment | To collect | To establish |
| Interview, if applicable | Confirm business purpose and approval ownership | To collect; identify simulated stakeholder input | To establish |
| Test | Run an approved operation and a prohibited operation | To collect | To establish |

| Test ID | Principal / action / resource / context | Expected | Observed | Evidence and timestamp | Result |
|---|---|---|---|---|---|
| 01 | Legitimate business case | Define before execution | Not run | None | Not tested |
| 02 | Prohibited or out-of-scope case | Define before execution | Not run | None | Not tested |
| 03, if relevant | Changed membership, expired access or retained session | Define service-specific expectation | Not run | None | Not tested |

Capture the actor/object identifiers in private evidence where needed; publish only sanitized identifiers. Record tool/module version, collection permissions, time window and completeness. Do not store credentials, bearer tokens, private keys or raw tenant exports in this public repository. A tool error or absent log entry is not a passing result.

## Finding and remediation

- Conclusion: effective for tested scope / gap observed / not tested / not applicable with rationale:
- Condition observed and supporting evidence:
- Requirement or expected policy:
- Cause: confirmed / hypothesis / unknown:
- Business impact and severity rationale:
- Smallest appropriate remediation and responsible owner:
- Change scope, recovery prerequisites and rollback:
- Retest: corrected restriction and legitimate access:
- Remaining risk, unsupported behavior and next review:

## Handover

Write a short paragraph explaining what was assessed, what was found, what changed, what the retest established, and what remains unknown. Update the assessment register with a relative evidence link. A local simulation validates the model, not Microsoft service behavior. A configuration baseline pass is not an end-to-end authorization test or an enterprise Zero Trust certification.
