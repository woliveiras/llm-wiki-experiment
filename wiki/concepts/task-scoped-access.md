Giving an agent only the files, accounts, network routes, and time a specific task needs, rather than everything its user can reach.

## Definition

An agent should not receive access that exceeds the task. The boundary must be narrow enough for the task: for one CSV, a copy of that file in a fresh directory, not the folder it came from ([[posts/running-a-bot-without-access-to-personal-files]]).

## What the blog says

- Read access can expose documents to model context, logs, or later output even when nothing is modified; write access adds the risk of overwriting or deleting originals ([[posts/running-a-bot-without-access-to-personal-files]]).
- A read-only mount protects files from modification but does not restrict which files in the directory the agent can read ([[posts/running-a-bot-without-access-to-personal-files]]).
- A backup can recover an overwritten file but cannot undo a document already sent elsewhere ([[posts/running-a-bot-without-access-to-personal-files]]).
- The question to ask of any agent: what can it reach when it makes a mistake? ([[posts/running-a-bot-without-access-to-personal-files]]).
- One-shot execution suits a one-off task; recurring work needs run limits and spending caps ([[posts/running-a-bot-without-access-to-personal-files]]).
- For the CSV task the smallest useful boundary is a file copy in a disposable guest, no shared host directories, no personal account, no unnecessary network route ([[posts/running-a-bot-without-access-to-personal-files]]).
- Isolation is a continuing access decision: smallest permission set, shortest necessary time, review what can cross the boundary before it happens ([[posts/running-a-bot-without-access-to-personal-files]]).
- Sending results later is a separate permission decision: which account sends, who receives, whether recipient and attachment can be reviewed first ([[posts/running-a-bot-without-access-to-personal-files]]).

> Maintainer note: The post cites OWASP LLM06:2025 Excessive Agency ([[sources/owasp-2025-llm06-excessive-agency]]) under References; this page is the closest match, but the post never uses the term "excessive agency" in the body, and it does not use "least privilege" either. The page name is mine.

- For a support agent, scope is one order for the authenticated customer; an order ID supplied in conversation carries no authority, and authorization is checked in the service that owns the resource ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Per-operation caps need a task-level volume limit to bound many small actions ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

## Tensions and open questions

- Deleting the VM removes the guest disk but not effects that already left it: data at a model provider, an email in a recipient's inbox ([[posts/running-a-bot-without-access-to-personal-files]]).

> Maintainer note: This extends [[concepts/shared-host-resources]] from host resources (mounts, ports) to remote accounts and providers. The earlier sandbox posts frame access per resource the workload needs; this post frames it per task. Same idea, different unit; synthesis.

## Related

- [[concepts/shared-host-resources]]
- [[concepts/authenticated-session]]
- [[concepts/model-provider-data-exposure]]
- [[concepts/prompt-injection]]
- [[concepts/permission-profile]]
- [[concepts/virtual-machine-isolation]]
- [[sources/owasp-2025-llm06-excessive-agency]]
- [[posts/running-a-bot-without-access-to-personal-files]]
- [[concepts/agent-autonomy]]
- [[concepts/delegation-contract]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
