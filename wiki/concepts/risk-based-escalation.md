Risk-based escalation lets an agent continue within defined boundaries and calls a person in only when a mechanism flags a higher-risk or out-of-scope action.

## Definition

The contrast the post draws: with approval for every action, the agent stops and waits before each action the policy covers. With risk-based escalation, the agent continues within boundaries, and a mechanism must identify the actions that need a person. ([[posts/human-approval-agent-workflows-evidence]])

## What the blog says

- The escalation mechanism is part of the workflow. If it misses an action, no one is asked; if it flags almost everything, the person is interrupted constantly. ([[posts/human-approval-agent-workflows-evidence]])
- Escalation is not a permission policy. A policy can allow, block, or ask, but that alone does not say how the system decides which actions need approval. ([[posts/human-approval-agent-workflows-evidence]], [[concepts/permission-versus-sandbox]])
- An alternative is to approve a plan before the agent starts, so the person reviews the proposed sequence instead of each action. ([[posts/human-approval-agent-workflows-evidence]], [[concepts/human-authorization-gate]])
- In Yan's study, automated routing was set before the sessions and escalated all seven out-of-scope actions to a person. It was not a real-time detector. ([[sources/yan-user-authored-permission-policies-2026]], [[posts/human-approval-agent-workflows-evidence]])
- In 81.4% of user-authored rules, participants chose "ask" rather than delegating the decision to a rule. ([[sources/yan-user-authored-permission-policies-2026]], [[posts/human-approval-agent-workflows-evidence]])
- In Chen et al., risk-based escalation and approval for every action had the same observed uncorrected-failure rate, 64.6%. ([[sources/chen-human-oversight-computer-use-agents-2026]], [[posts/human-approval-agent-workflows-evidence]])
- Candidate interrupt triggers are a change in scope, access to data outside the task, a request for more permission, or an important condition the agent cannot verify. The post offers them for a team to evaluate, not as a validated checklist. ([[posts/human-approval-agent-workflows-evidence]])
- OpenAI's auto-review evaluation studies a model that decides when to escalate actions. It evaluates that control in company-selected tests, not the quality of the delivered software. ([[sources/openai-auto-review-2026]], [[posts/human-approval-agent-workflows-evidence]])
- The approval point should follow who holds information that could change the decision. A standard eligible refund can run on a clear rule, while a disputed delivery may need a person to reconcile evidence. Approving reads whose result is easy to verify wastes reviewer time. ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## Tensions and open questions

> Maintainer note: The post's own search found no direct comparison of approval for every action and risk-based escalation in real software development tasks. The Chen study covers computer-use navigation, and the Yan study covers simulated personal tasks. Neither supports a claim about coding agents.

> Maintainer note: The post does not say how to build the flagging mechanism or how to measure its miss rate. None of the reviewed studies tests a real-time detector against labelled out-of-scope actions, as far as the post reports.

> Maintainer note: The Chen planning conditions had fewer problematic actions, but the approved plan also became agent instructions. Plan approval and per-action escalation therefore cannot be separated from the post's data. See [[concepts/human-authorization-gate]] for the start-of-work gate pattern.

> Maintainer note: The agent-autonomy post's per-decision split (approve money movements, let the agent read and plan) is a synthesis-level proposal and cites no study. Its advice not to approve easy reads sits close to [[concepts/habituation-in-review]], which the post does not cite. See [[concepts/agent-autonomy]].

## Related

- [[concepts/human-authorization-gate]]
- [[concepts/permission-versus-sandbox]]
- [[concepts/habituation-in-review]]
- [[concepts/execution-authority-accountability]]
- [[concepts/stop-conditions]]
- [[posts/human-approval-agent-workflows-evidence]]
- [[posts/coding-agent-execution-boundaries]]
- [[concepts/agent-autonomy]]
- [[concepts/delegation-contract]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
