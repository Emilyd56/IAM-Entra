# Week 3, Day 4: Testing group ownership in Entra

Tested delegated group management in my Asterlock Entra learning lab.

Before my learner account became a group owner, Add members was disabled. After assigning ownership of a dedicated test group, the learner successfully added an Engineering representative. The audit log showed the learner performing the change.

The same account still couldn't add members to the Finance department group.

I then removed the temporary ownership, signed back in, and confirmed Add members was disabled again. The owner-removal event also appeared in the audit log.

My takeaway: ownership is an access-management permission with a scope and a lifecycle. It matters who can change the membership list, as well as who is on it.

This was a guided lab. The blocked cases demonstrated portal restrictions; I did not test direct API denials or application access.

Project: https://github.com/Emilyd56/IAM-Entra

#MicrosoftEntra #IAM #AccessControl #LearningInPublic
