The practice of granting a sandboxed process only the specific resources it needs, identified from the process and the resource rather than from the error it produced.

## Definition

- **Least-privilege boundary:** a profile that allows the operations a command needs to succeed, and no others. A sandbox should not grant every capability that the host account has ([[posts/how-codex-sandboxes-local-commands]]).
- The post's procedure: identify the process, identify the exact path or service it needs, allow that resource in the profile used to launch the process, and keep unrelated paths and network access outside the profile ([[posts/how-codex-sandboxes-local-commands]]).

## What the blog says

- A test suite that writes reports, reads a shared SDK cache, and connects to a local database has three separate requirements. A workspace profile can cover the report writes, and narrower rules can cover the cache and the database connection ([[posts/how-codex-sandboxes-local-commands]]).
- Broad host access would satisfy all three requirements at once, but every other command launched with that profile would also gain them ([[posts/how-codex-sandboxes-local-commands]]).
- Widening access should follow the resource, not the error message ([[posts/how-codex-sandboxes-local-commands]]).
- The post recommends comparing a failing process with the same process outside the sandbox only when that comparison is safe and authorized ([[posts/how-codex-sandboxes-local-commands]]).
- The autonomy post applies the same idea to business actions. Authorization is checked in the service that owns the record or commits the action, using the authenticated identity and the actual resource ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

## Tensions and open questions

- The post does not give a test for when a narrower rule is safe. It gives a procedure for finding the resource, not for judging the risk of granting it ([[posts/how-codex-sandboxes-local-commands]]).
- Network access needs its own decision. A process can be isolated from one directory and still reach a network service, or be blocked from the network while keeping its file access ([[posts/how-codex-sandboxes-local-commands]]).
- For a CSV reconciliation, the post narrows the input to one copy of the file in a fresh directory, with write access only if needed, instead of the folder that holds the originals ([[posts/running-a-bot-without-access-to-personal-files]]).
- The post's working rules are the smallest permission set and the shortest necessary run time, with a review of what can cross the boundary before it happens ([[posts/running-a-bot-without-access-to-personal-files]]).

> Maintainer note: "Least privilege" is not a term the post uses. I use it as the label for the post's principle that the sandbox should allow only what the command needs. This is my synthesis. The bot-access post applies the same principle to accounts and tokens, which is why [[concepts/ambient-account-access]] covers the parts the sandbox does not.

## Related

- [[concepts/permission-profile]]
- [[concepts/resource-exposure]]
- [[concepts/execution-boundary-scope]]
- [[concepts/process-sandbox]]
- [[concepts/ambient-account-access]]
- [[concepts/indirect-prompt-injection]]
- [[posts/how-codex-sandboxes-local-commands]]
- [[posts/running-a-bot-without-access-to-personal-files]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
- [[concepts/delegation-contract]]
