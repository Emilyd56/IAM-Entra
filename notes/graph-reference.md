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
