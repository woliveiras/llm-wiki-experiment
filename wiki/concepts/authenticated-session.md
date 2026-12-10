An already signed-in browser profile, connector, or API token that lets an agent act with the user's account permissions, independent of the machine it runs on.

## Definition

Authenticated sessions carry permissions beyond a password: a browser profile signed into email or another service can read messages, change account settings, or send requests as the user ([[posts/running-a-bot-without-access-to-personal-files]]).

## What the blog says

- A password manager protects the credential but does not remove the browser's existing session ([[posts/running-a-bot-without-access-to-personal-files]]).
- Browser isolation must also consider which agent or user can access an authenticated tab; OpenBot releases before 0.74.0 let a team member denied access to an agent still view its authenticated browser tabs ([[posts/running-a-bot-without-access-to-personal-files]]).
- If a task needs email, a test account with narrow permissions is safer than the personal mailbox ([[posts/running-a-bot-without-access-to-personal-files]]).
- API tokens carry the same risk in less visible form: a token scoped to read one repository vs. one with write access that gives a mistaken command a remote side effect ([[posts/running-a-bot-without-access-to-personal-files]]).
- The account's permissions still apply even when the command runs inside a VM ([[posts/running-a-bot-without-access-to-personal-files]]).
- A separate OS user gets a fresh browser profile, but signing into the same accounts brings their permissions back ([[posts/running-a-bot-without-access-to-personal-files]]).
- The tutorial uses a dedicated OpenBot test account and a fresh browser profile, and keeps personal connectors out of the agent ([[posts/running-a-bot-without-access-to-personal-files]]).

## Tensions and open questions

- The tutorial has two browsers: the host browser showing the control interface and the agent's embedded browser inside the VM. Signing a personal account into the remote one would deliberately add access ([[posts/running-a-bot-without-access-to-personal-files]]).

> Maintainer note: This is a [[concepts/shared-host-resources]] case that host isolation cannot remove, because the authority lives at the remote service, not on the host. Synthesis.

## Related

- [[concepts/task-scoped-access]]
- [[concepts/shared-host-resources]]
- [[concepts/prompt-injection]]
- [[tools/openbot]]
- [[sources/openbot-advisory-ghsa-x95w-7q8q-gwx5]]
- [[posts/running-a-bot-without-access-to-personal-files]]
