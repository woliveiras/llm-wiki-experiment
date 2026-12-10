The rule that decides whether an agent action may run or be retried without a separate approval, kept distinct from the OS sandbox that limits what the process can do.

## Definition

- **Approval policy:** the answer to "is this action authorized now?" It decides whether Codex may execute or retry an action without a separate approval ([[posts/how-codex-sandboxes-local-commands]]).
- It does not strengthen or weaken the OS sandbox. A permission profile answers a different question: which operations are possible after authorization ([[posts/how-codex-sandboxes-local-commands]]).

## What the blog says

- Approval and profile produce different outcomes. A command can be approved and still fail if its profile denies the operation ([[posts/how-codex-sandboxes-local-commands]]).
- A command can run without an approval prompt and still perform only the operations its profile allows ([[posts/how-codex-sandboxes-local-commands]]).
- An approval can broaden the available action for a session without making an unrelated process subject to that profile ([[posts/how-codex-sandboxes-local-commands]]).
- The post recommends treating an approval prompt as separate from the sandbox when diagnosing failures, so that the two are not mistaken for each other ([[posts/how-codex-sandboxes-local-commands]]).
- The OpenAI docs on agent approvals and security are listed in the post's references ([[sources/openai-agent-approvals-security]], [[posts/how-codex-sandboxes-local-commands]]).

## Tensions and open questions

- The post says an approval "does not weaken or strengthen" the sandbox, and also that an approval can "broaden" the action for a session. It does not explain how a session approval broadens an action without changing the profile ([[posts/how-codex-sandboxes-local-commands]]).
- The post does not name the approval policy values or say who answers an approval request in a Codex session ([[posts/how-codex-sandboxes-local-commands]]).

> Maintainer note: My synthesis. The split between authorization and capability matches the wiki's distinction between authority and execution in [[concepts/execution-authority-accountability]]. The post does not make that link. An approval record also does not show what the approver checked, which is the question in [[concepts/approval-evidence]]. The post does not address that either.

## Related

- [[concepts/permission-profile]]
- [[concepts/execution-authority-accountability]]
- [[concepts/approval-evidence]]
- [[concepts/human-oversight-strategies]]
- [[sources/openai-agent-approvals-security]]
- [[posts/how-codex-sandboxes-local-commands]]
