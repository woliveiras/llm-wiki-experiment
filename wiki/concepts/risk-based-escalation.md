Oversight mode where the agent proceeds within boundaries and a mechanism calls a person only for higher-risk or out-of-scope actions.

## Definition

The agent continues within defined boundaries; a mechanism must call in a person when it identifies a higher-risk or out-of-scope action ([[posts/human-approval-agent-workflows-evidence]]).

## What the blog says

- The escalation mechanism is a critical part: if it misses an action, nobody is asked; if it flags almost everything, interruptions return ([[posts/human-approval-agent-workflows-evidence]]).
- Its effectiveness depends on what identifies an exception ([[posts/human-approval-agent-workflows-evidence]]).
- In Chen et al., it matched per-action approval on uncorrected failures (64.6%) ([[posts/human-approval-agent-workflows-evidence]]).
- In Yan's study, automated routing was configured before sessions and escalated all seven out-of-scope actions; it was not a real-time detector that could miss one ([[posts/human-approval-agent-workflows-evidence]]).
- The post found no evidence that risk-based escalation solves the oversight problem ([[posts/human-approval-agent-workflows-evidence]]).
- Proposed (unvalidated) interrupt criteria: scope change, access to data outside the task, request for more permission, inability to verify an important condition ([[posts/human-approval-agent-workflows-evidence]]).
- OpenAI's auto-review evaluation is cited as evidence about a model that decides when to escalate, tested on company-selected cases ([[posts/human-approval-agent-workflows-evidence]]).
- A later post encodes approval points and stop conditions in a [[concepts/delegation-contract]]: approval for refunds, stop when budget expires or an action falls outside scope ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

> Maintainer note: That contract is presented as a starting point, not evaluated, so it does not answer the earlier post's open question about detecting misses. It does suggest counting policy-rejected proposals separately from unauthorized effects that occurred ([[concepts/delegated-work-evaluation]]), which is one way to observe the mechanism.

## Tensions and open questions

- How a team detects that the mechanism misses exactly the cases it should catch remains open ([[posts/human-approval-agent-workflows-evidence]]).

## Related

- [[concepts/per-action-approval]]
- [[concepts/permission-policy]]
- [[concepts/approval-policy]]
- [[concepts/human-oversight-of-agents]]
- [[sources/chen-2026-comparing-human-oversight-strategies]]
- [[sources/yan-2026-user-authored-permission-policies]]
- [[sources/openai-2026-auto-review-agent-actions]]
- [[posts/human-approval-agent-workflows-evidence]]
- [[concepts/delegation-contract]]
- [[concepts/delegated-work-evaluation]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
