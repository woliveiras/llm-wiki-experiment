In Codex, the setting that decides whether an action may run or retry without a separate approval, independent of what the sandbox permits.

## Definition

An approval policy answers whether an action is authorized now; it does not weaken or strengthen the OS sandbox ([[posts/how-codex-sandboxes-local-commands]]).

## What the blog says

- An approved command can still fail if its profile denies the operation ([[posts/how-codex-sandboxes-local-commands]]).
- A command can run without a prompt and still be limited to what its profile allows ([[posts/how-codex-sandboxes-local-commands]]).
- An approval can broaden the available action for a session without placing an unrelated process under that profile ([[posts/how-codex-sandboxes-local-commands]]).
- An approval prompt should not be mistaken for a sandbox ([[posts/how-codex-sandboxes-local-commands]]).

## Tensions and open questions

- The post does not explain how an approval "broadens" a session's actions while leaving the sandbox unchanged ([[posts/how-codex-sandboxes-local-commands]]).

> Maintainer note: This is a concrete product instance of the agent-level rules in [[concepts/permission-policy]] and the oversight modes in [[concepts/per-action-approval]] and [[concepts/risk-based-escalation]] ([[posts/human-approval-agent-workflows-evidence]]). The Codex post does not cite that evidence or say which mode Codex's policy corresponds to.

## Related

- [[concepts/permission-profile]]
- [[concepts/permission-policy]]
- [[concepts/per-action-approval]]
- [[concepts/risk-based-escalation]]
- [[concepts/human-oversight-of-agents]]
- [[tools/codex]]
- [[sources/openai-agent-approvals-security-docs]]
- [[posts/how-codex-sandboxes-local-commands]]
