# Microsoft Graph reference

Run these requests in [Graph Explorer](https://developer.microsoft.com/en-us/graph/graph-explorer), not in a PowerShell terminal. Use GET and v1.0. GET reads data; it does not update the requested records.

## Week 2: sample and live reads

| Request URL | Purpose | Observed result reported by learner |
|---|---|---|
| `https://graph.microsoft.com/v1.0/me` | Read the current user's profile | Sample mode: 200 OK; displayName and id present |
| `https://graph.microsoft.com/v1.0/me?$select=id,displayName,userPrincipalName` | Return selected profile fields | Sample mode: 200 OK; live aft-learner session: 200 OK and id matches portal user Object ID |
| `https://graph.microsoft.com/v1.0/organization?$select=id,displayName,verifiedDomains` | Read basic organization metadata | Live aft-learner session: 200 OK; organization id and name match portal Tenant ID and directory name |

`/me` refers to the user represented by the current authentication context. In sample mode it refers to a sample user; after lab sign-in it refers to aft-learner. `$select` chooses returned properties, not permissions. An `@odata.context` field is normal metadata. The organization list response places its organization object inside the `value` array.

## Identifiers and permissions

- `/me` object's `id`: the user's directory object ID.
- `/organization` object's `id`: the tenant ID.
- `displayName`: a readable label, not a unique identifier.
- `userPrincipalName`: the user sign-in name, distinct from the object ID.
- `User.Read`: delegated permission for own-profile reading and the documented basic organization properties. It is not unrestricted directory access.

The learner accepted Graph Explorer consent before reviewing it. Subsequent inspection showed the User.Read description. This is not a complete inventory of every granted scope; initial consent contents were not captured. No broad read/write scope was deliberately added during the guided exercise.

## Evidence and limits

All results above are learner-reported live/sample observations, not assistant-executed calls or saved raw responses. Full user and tenant identifiers, domains, and tokens are intentionally excluded. The learner confirmed the tenant ID and name match; a separate verified-domain comparison was not explicitly reported.

A 200 OK confirms success for that particular request. It does not prove write permission, directory administrator status, application business authorization, or safe access for all other requests. Expected results and observations must stay distinct.

Before consenting to an application, compare its requested permissions with the task. If a request fails, inspect the error rather than automatically granting broader access. Never publish the contents of Graph Explorer's Access token tab.

References: [Get user](https://learn.microsoft.com/graph/api/user-get), [List organizations](https://learn.microsoft.com/graph/api/organization-list), [Graph Explorer](https://learn.microsoft.com/graph/graph-explorer/graph-explorer-overview).

## Week 3: tenant-targeted Graph Explorer sign-in

Verified in the guided lab on 2026-12-24. For administrator reads in this tenant, open the following in the browser address bar, replacing YOUR-TENANT-ID locally with Entra ID > Overview > Properties > Tenant ID:

```text
https://developer.microsoft.com/en-us/graph/graph-explorer?tenant=YOUR-TENANT-ID
```

Sign in with the existing personal Microsoft account that holds the tenant administrator role. A private browser window was used to avoid the previous personal-context session. Keep the working Entra administrator portal available. The account type and its directory role are distinct: personal-context Graph requests failed with an MSA error, while tenant-targeted sign-in allowed directory reads. An external-style UPN alone does not establish administrator privileges.

Run GET https://graph.microsoft.com/v1.0/me and compare its id locally with the intended administrator user's Entra object ID. Then run the required read request. Use the ordinary learner identity for exercises that specifically test ordinary-user access; successful administrator reads do not prove learner access. Do not use an administrator for every future task automatically.

The learner confirmed consenting to delegated GroupMember.Read.All for this exercise. It permits membership reads across the directory rather than only the three lab groups. Review individual requested permissions before consent; do not use the enterprise application's application-wide Grant admin consent button as a shortcut for a single query. No extra permission is needed merely to populate display names when IDs suffice. Consent may persist; do not grant it again routinely. The final tenant-wide versus user-specific scope of the new consent was not separately verified.

| GET request | Purpose | Learner-reported result |
|---|---|---|
| https://graph.microsoft.com/v1.0/groups/GROUP-ID/members | Direct membership; substitute each group's object ID | Finance 1, Engineering 1, Submitters 2; user IDs matched intended representatives |
| https://graph.microsoft.com/v1.0/groups/GROUP-ID/transitiveMembers | Flattened membership including nested members | Submitters IDs matched direct membership |

The supplied response contained a user id and null profile properties. Limited member-property visibility is distinct from an empty membership list or blank directory profile. Check every response for @odata.nextLink and retrieve remaining pages before claiming a complete inventory; the learner subsequently confirmed that none of the checked responses contained @odata.nextLink. The @odata.context property is response metadata, not a pagination link.

These were live administrator-session reads, reported by the learner. They do not establish application authorization or permission to change membership. Reference: [List group members](https://learn.microsoft.com/en-us/graph/api/group-list-members?view=graph-rest-1.0), [List transitive members](https://learn.microsoft.com/en-us/graph/api/group-list-transitivemembers?view=graph-rest-1.0).
