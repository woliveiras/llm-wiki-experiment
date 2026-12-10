The permissions an agent inherits from signed-in browser sessions, API tokens, and forwarded credentials that already exist in the environment where it runs, separate from the password or the task text.

## Definition

- **Ambient account access:** the account's permissions apply when an agent uses a session or token that is already available to it. The post's point is that a password manager protects a credential but does not end an existing browser session ([[posts/running-a-bot-without-access-to-personal-files]]).
- Maintainer note: the post does not use "ambient." The term is my label for the post's point that authority comes from what is present in the environment, not from what the task asks for.

## What the blog says

- A browser profile signed into email or another service can read messages, change account settings, or send requests as the user ([[posts/running-a-bot-without-access-to-personal-files]]).
- OpenBot's security advisory GHSA-x95w-7q8q-gwx5 reports that a team member denied access to an agent could still view that agent's authenticated browser tabs in releases before 0.74.0 ([[posts/running-a-bot-without-access-to-personal-files]]). See [[sources/openbot-advisory-ghsa-x95w-7q8q-gwx5]].
- For this experiment, the post avoids a browser signed into a personal mailbox. If a task needs email, it suggests a test account with narrow permissions ([[posts/running-a-bot-without-access-to-personal-files]]).
- Recurring work needs run limits and spending caps so a single mistake does not repeat unattended. One-off tasks can use one-shot execution ([[posts/running-a-bot-without-access-to-personal-files]]).
- A token scoped to read one repository can support a review without reaching unrelated repositories. A token with write access turns a mistaken command into a remote side effect ([[posts/running-a-bot-without-access-to-personal-files]]).
- The account's permissions still apply when the command runs inside a VM ([[posts/running-a-bot-without-access-to-personal-files]]).

## Tensions and open questions

- The post's examples are a signed-in browser, a repository token, and a mailbox. It does not give a general method for finding every session or token that an environment holds.
- The Lima setup also needs an email account to receive the OpenBot login code. The post says to use a dedicated test account, but it does not name the mailbox that receives the code. See [[posts/running-a-bot-without-access-to-personal-files]] and [[tools/openbot]].

## Related

- [[concepts/indirect-prompt-injection]]
- [[concepts/least-privilege-boundary]]
- [[concepts/resource-exposure]]
- [[concepts/provider-data-disclosure]]
- [[posts/running-a-bot-without-access-to-personal-files]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
- [[concepts/delegation-contract]]
