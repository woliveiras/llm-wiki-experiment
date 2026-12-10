Post (2026-10-22) reviewing studies on human approval in agent workflows and arguing for oversight organized around specific decisions rather than approval counts.

## Claim

Counting how often a system asks a person for approval does not show whether that person can catch a problem or change the outcome. The available studies do not validate either per-action approval or risk-based escalation for real software development, so the author proposes starting from the decision that needs to be made and the evidence that would support it ([[posts/human-approval-agent-workflows-evidence]]).

## Key points

- Metadata: title "Human Approval in Agent Workflows: What the Evidence Shows", published 2026-10-22, tags ai-agents, engineering-practices, software-engineering, code-review ([[posts/human-approval-agent-workflows-evidence]]).
- Presented as a continuation of the earlier post on code review in the AI era ([[posts/human-approval-agent-workflows-evidence]]).
- Running example: a hypothetical duplicate-charge bug where an agent fixes it, writes tests, passes CI, and another agent approves; the post argues this sequence alone does not show the fix is safe ([[posts/human-approval-agent-workflows-evidence]]).
- Distinguishes per-action approval, risk-based escalation, permission policies, and plan approval as different ways of involving a person ([[posts/human-approval-agent-workflows-evidence]]).
- Chen et al.: per-action approval and risk-based escalation had the same observed uncorrected-failure rate (64.6%) in a 48-participant computer-use study; participants blocked 29 of 138 problematic actions across all four strategies ([[posts/human-approval-agent-workflows-evidence]]).
- Yan: user-authored rules cut average approval requests from 18 to 10.9, but did not reliably reduce total intervention time and blocked 20.1 percentage points fewer out-of-scope actions than per-action approval ([[posts/human-approval-agent-workflows-evidence]]).
- Yu et al.: across 11,429 reviews of agent pull requests by 400 reviewers, approval rate rose (30.1% to 36.8%) and comments fell with experience, which the authors interpret as consistent with habituation ([[posts/human-approval-agent-workflows-evidence]]).
- Industry evidence (OpenAI auto-review, Anthropic telemetry) is described as evidence about specific controls or associations, not about which policy yields better outcomes ([[posts/human-approval-agent-workflows-evidence]]).
- Uses Park et al. to list developer intervention points: before implementation, during the work, before integration, before release, after release ([[posts/human-approval-agent-workflows-evidence]]).
- Separates execution, authority, and accountability ([[posts/human-approval-agent-workflows-evidence]]).
- Proposes, explicitly as unvalidated, criteria that should interrupt an agent: scope change, access to data outside the task, a request for more permission, inability to verify an important condition ([[posts/human-approval-agent-workflows-evidence]]).
- Suggests comparing approaches by active work time, unnoticed errors, rework, and recovery ability, not approved PRs or time to integration alone ([[posts/human-approval-agent-workflows-evidence]]).
- States the author found no direct comparison of per-action approval and risk-based escalation in real software development tasks ([[posts/human-approval-agent-workflows-evidence]]).

## Concepts and tools

- [[concepts/human-oversight-of-agents]]
- [[concepts/per-action-approval]]
- [[concepts/risk-based-escalation]]
- [[concepts/plan-approval]]
- [[concepts/permission-policy]]
- [[concepts/review-habituation]]
- [[concepts/execution-authority-accountability]]

## External sources cited

- [[sources/chen-2026-comparing-human-oversight-strategies]]
- [[sources/yan-2026-user-authored-permission-policies]]
- [[sources/yu-2026-habituation-at-the-gate]]
- [[sources/park-2026-work-behind-delegation]]
- [[sources/anthropic-2026-measuring-agent-autonomy]]
- [[sources/openai-2026-auto-review-agent-actions]]

## Related posts

- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]] — a later post that links here for the supervision problem and turns review and rework time into a cost per accepted task ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- [[posts/code-review-in-the-ai-era-we-need-to-change]] — the earlier post this one continues; it discussed risk-based reviews, specifications, and architecture documentation ([[posts/human-approval-agent-workflows-evidence]]).

> Maintainer note: `code-review-in-the-ai-era-we-need-to-change` has not been ingested yet, so this link has no page. Its description here comes only from this post.

> Maintainer note: [[posts/how-much-autonomy-should-an-ai-agent-have]] (later, does not link here) turns several of this post's open points into a delegation contract: approval bound to an exact proposal, stop conditions, and metrics that separate rejected proposals from unauthorized effects. Connection is synthesis.
