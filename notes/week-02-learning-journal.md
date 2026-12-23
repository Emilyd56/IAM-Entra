# Week 2 learning journal

## Day 8: tenant and identity-object concepts

Completed a guided introduction to Entra tenants versus Azure subscriptions, tenant IDs versus user object IDs, UPNs versus HR employee IDs, member/guest user types, domains, and Entra versus AD DS. Tenant creation does not create an AD DS domain controller. A display name alone does not identify the correct account for an access change.

The learner requested fewer checks during instruction. Future lessons use connected explanations followed by a short multiple-choice review, with operational questions during setup only when needed.

## Day 9: tenant bootstrap partially implemented

The learner created a personal Microsoft account, completed Azure signup, and accessed the new directory. The learner confirmed Microsoft Entra ID Free in the portal. The exact Azure subscription offer remains unverified. The following live actions are learner-reported rather than assistant-observed portal activity:

- Directory display name: Default Directory; initial onmicrosoft.com domain visible.
- Original signup identity: Member with Global Administrator assigned.
- Created AFT Lab Learner, with UPN prefix aft-learner and no assigned directory roles.
- Learner account completed first sign-in, password change, and Microsoft Authenticator registration.
- Enabled two-step verification on the personal Microsoft signup account and successfully accessed Azure Portal and the directory through a fresh passwordless sign-in. Exact method details remain unverified in the inspected log.
- Confirmed Security defaults is enabled and left it unchanged.

The ordinary learner account is a lab operator identity, separate from the 250 fictional employee records. An empty assigned-role list does not imply absence of all permissions.

## Troubleshooting and evidence

The learner had trouble using the organizational My Account page for the personal signup account. Signing into Azure Portal in Chrome with the original personal account restored access. Personal-account security settings were then used to enable two-step verification.

The inspected Azure Portal sign-in event had Success status but an empty Authentication Details table. This establishes the recorded success, not the precise authentication method or proof that MFA was skipped. The missing detail remains unresolved.

The learner found an Add user audit event with Success status, initiated by the administrator account and targeting aft-learner. This records a directory change rather than a sign-in or expense-access decision.

## Recovery limitation

Only one phone is available; no independent security key or second authentication device is available. No cloud-only emergency accounts with independently tested authentication have been established. Personal account recovery-code storage was advised but has not been confirmed. Do not describe the personal recovery code as tested Entra emergency access.

Preserve Security defaults and existing administrator access. Defer restrictive access-policy changes while independent recovery is unresolved. Day 9 and AFT-IAM-002 remain open. Further read-only learning can continue with this limitation explicitly recorded.

See the [evidence index](../evidence/week-02/README.md) for provenance and the [ticket](../tickets/AFT-IAM-002.md) for outstanding work.

## Day 10: Graph reads verified; lesson review pending

The learner ran GET /me in Graph Explorer sample mode and received 200 OK, then used $select to request id, displayName, and userPrincipalName successfully. After signing in as aft-learner, the same selected-profile request returned 200 OK and the learner confirmed its id matched the portal user Object ID.

The learner then requested the organization's id, displayName, and verifiedDomains. The response was 200 OK; the tenant ID and directory name matched the portal. A separate domain comparison was not reported. The [Graph reference](graph-reference.md) preserves requests and explanations without raw tenant data.

Consent was initially accepted without review. Subsequent permission inspection showed the User.Read description; the full grant inventory remains unverified. The guided exercise did not deliberately add broader scopes. These observations demonstrate specific live reads by the ordinary lab user, not write access or administrator privilege. A short post-lesson review remains pending, so Day 10 stays unchecked for now.
