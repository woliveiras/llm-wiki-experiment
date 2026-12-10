Blog post (2026-10-22) that reviews recent studies on human approval in agent workflows and argues that counting approval requests does not show whether a person can change the outcome.

## Claim

Counting how often an agent asks for approval does not show whether a person can detect a problem or change what happens next ([[posts/human-approval-agent-workflows-evidence]]). The studies reviewed do not establish that approval for every action beats risk-based escalation, or the reverse, so the post offers no general workflow recipe ([[posts/human-approval-agent-workflows-evidence]]). It proposes starting from the specific decision to be made and the evidence needed to make it ([[posts/human-approval-agent-workflows-evidence]]).

## Key points

- The post separates approval for every action, risk-based escalation, and approving a plan before the agent starts ([[posts/human-approval-agent-workflows-evidence]]).
- Chen et al. ran 48 participants through four oversight strategies on researcher-built navigation sites. Approval for every action and risk-based escalation had the same observed uncorrected-failure rate, 64.6% ([[sources/chen-2026-comparing-human-oversight-strategies]], [[posts/human-approval-agent-workflows-evidence]]).
- In Chen et al., participants blocked 29 of 138 problematic actions that reached execution, across all strategies. The post notes that unblocked actions do not necessarily mean final failures ([[sources/chen-2026-comparing-human-oversight-strategies]], [[posts/human-approval-agent-workflows-evidence]]).
- Yan compared approval for every action, automated routing, and user-authored rules with 113 participants without professional software experience. User rules cut approval requests from 18 to 10.9, but not reliably total intervention time once rule setup was counted ([[sources/yan-2026-user-authored-permission-policies]], [[posts/human-approval-agent-workflows-evidence]]).
- In Yan, 81.4% of user-defined rules chose "ask", which the post reads as a preference for being consulted ([[sources/yan-2026-user-authored-permission-policies]], [[posts/human-approval-agent-workflows-evidence]]).
- Yu et al. analyzed 11,429 reviews of agent-authored pull requests by 400 reviewers. Approval rose from 30.1% in the initial period to 36.8% in the final period, and comment volume fell. The post reads this as consistent with habituation, not as proof of it ([[sources/yu-2026-habituation-at-the-gate]], [[posts/human-approval-agent-workflows-evidence]]).
- Park et al. describe the work around delegation: planning, monitoring, reviewing, correcting code, and updating agent resources ([[sources/park-2026-the-work-behind-delegation]], [[posts/human-approval-agent-workflows-evidence]]).
- The post separates execution, authority, and accountability, and argues that approval without authority to change scope leaves the person with little influence ([[posts/human-approval-agent-workflows-evidence]]).
- A stage-by-stage table maps decisions to five points: before implementation, during work, before integration, before release, and after release ([[posts/human-approval-agent-workflows-evidence]]).
- Industry evidence is treated as limited. OpenAI's auto-review evaluation uses tests the company selected ([[sources/trebacz-2026-auto-review-agent-actions]], [[posts/human-approval-agent-workflows-evidence]]). Anthropic telemetry links more experience to more auto-approvals and more interruptions, without showing which policy gives better outcomes ([[sources/mccain-2026-measuring-agent-autonomy]], [[posts/human-approval-agent-workflows-evidence]]).
- The post's proposed practice: name the decision, define what should interrupt the agent, and measure active work time, unnoticed errors, rework, and recovery. The post says these criteria are not validated by the studies ([[posts/human-approval-agent-workflows-evidence]]).

## Concepts and tools

- [[concepts/approval-evidence]]
- [[concepts/automated-review]]
- [[concepts/developer-intervention-points]]
- [[concepts/execution-authority-accountability]]
- [[concepts/human-oversight-strategies]]
- [[concepts/review-habituation]]
- [[concepts/risk-based-escalation]]

No product or tool is named as a subject. The post refers to "computer-use agents" and "coding agents" generically.

## External sources cited

- [[sources/chen-2026-comparing-human-oversight-strategies]]
- [[sources/mccain-2026-measuring-agent-autonomy]]
- [[sources/park-2026-the-work-behind-delegation]]
- [[sources/trebacz-2026-auto-review-agent-actions]]
- [[sources/yan-2026-user-authored-permission-policies]]
- [[sources/yu-2026-habituation-at-the-gate]]

## Related posts

- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]. Both posts are about controls on what an agent can do. This one is about technical containment, and the other is about human review. (Maintainer note: this link is my synthesis; the sandbox post does not mention approval.)
- The post links to an earlier blog article, `/posts/code-review-in-the-ai-era-we-need-to-change/`, which is not in the wiki.
- [[posts/how-codex-sandboxes-local-commands]]. Both posts are about controls on agent actions. The Codex post separates a per-action authorization decision (approval policy) from the OS boundary (profile and backend), which this post does not discuss. (Maintainer note: my synthesis.)
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]. Both posts argue that an accepted or completed agent action is not the same as a good outcome. This one measures the human review and rework cost of that gap for buying decisions. (Maintainer note: my synthesis; the cost post does not cite the approval studies.)
- [[posts/how-much-autonomy-should-an-ai-agent-have]]. The autonomy post gives design rules for approval and autonomy without new studies. (Maintainer note: my synthesis.)

> Maintainer note: The post mixes a controlled navigation experiment, a simulated personal-task study, observational pull-request data, and two industry sources. The post itself says these are not equivalent. The concept pages keep that separation.

> Maintainer note: Yan's sentence "20.1 percentage points fewer out-of-scope actions were also blocked" is ambiguous about direction. The reported interval (−32.1 to −8.1 points) suggests the user-rules condition blocked fewer out-of-scope actions. Confirm with the author or the study before relying on the direction.

> Maintainer note: Chen's 192 sessions matches 48 participants across four strategies (48 × 4). This is a consistency check, not a contradiction.

> Maintainer note: The author lists for the Anthropic and OpenAI sources come from the post's references. I did not verify them because web access was not permitted in this operation.
