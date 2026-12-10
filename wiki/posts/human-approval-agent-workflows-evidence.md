A post that reviews studies on human approval for agent actions and pull requests, finds no direct evidence for a general oversight recipe, and proposes judging each decision by what it checks and what evidence it needs.

## Claim

A finished agent workflow does not show that its outcome is safe, and counting how often a system asks a person for approval does not show whether that person can catch a problem. The studies the post reviews compare oversight strategies only partly and in settings other than software development, so the author proposes evaluating specific decisions, defining what should interrupt an agent, and measuring the full cost of oversight instead of trusting a configuration by default. ([[posts/human-approval-agent-workflows-evidence]])

## Key points

- A workflow can finish (CI passes, another agent approves) and still leave open whether a fix is safe. The post asks what the tests show, such as whether they reproduce a duplicate charge or cover simultaneous requests. ([[posts/human-approval-agent-workflows-evidence]])
- An approval button records a decision. It does not record what the approver checked or which evidence supported it. ([[posts/human-approval-agent-workflows-evidence]], [[concepts/human-authorization-gate]])
- The post separates approval for every action from risk-based escalation, and says escalation works only if the mechanism that flags exceptions is accurate. A missed action means no one is asked; flagging almost everything brings back frequent interruptions. ([[concepts/risk-based-escalation]])
- Chen et al. ran 48 participants through four oversight strategies on computer-use navigation tasks. Approval for every action and risk-based escalation had the same observed uncorrected-failure rate, 64.6%. The study had no fully autonomous condition. ([[sources/chen-human-oversight-computer-use-agents-2026]], [[posts/human-approval-agent-workflows-evidence]])
- In the Chen study, planning conditions produced fewer problematic actions, but the approved plan also became part of the agent's instructions. The post says the effect cannot be credited to closer human oversight alone. ([[posts/human-approval-agent-workflows-evidence]], [[sources/chen-human-oversight-computer-use-agents-2026]])
- Yan compared approval for every action, automated routing, and user-authored rules with 113 participants who had no professional software experience. User rules cut average approval requests from 18 to 10.9, but total intervention time did not reliably fall once rule setup was counted. ([[sources/yan-user-authored-permission-policies-2026]], [[posts/human-approval-agent-workflows-evidence]])
- In Yan's study, 20.1 percentage points fewer out-of-scope actions were blocked under user rules than under approval for every action. The reported 95% confidence interval was −32.1 to −8.1 points. ([[sources/yan-user-authored-permission-policies-2026]])
- Most user-authored rules (81.4%) chose "ask", which the post reads as a preference for being consulted. ([[sources/yan-user-authored-permission-policies-2026]], [[concepts/risk-based-escalation]])
- Yu et al. analyzed 11,429 reviews of agent-generated pull requests by 400 reviewers. Approval rose from 30.1% in the initial period to 36.8% in the final period, and comment volume fell with experience. The authors read this as consistent with habituation. ([[sources/yu-habituation-at-the-gate-2026]], [[concepts/habituation-in-review]])
- The Yu study does not measure review time or how code quality changed, so fewer comments alone do not show less attention. ([[posts/human-approval-agent-workflows-evidence]], [[concepts/habituation-in-review]])
- OpenAI's auto-review evaluation tests a model that decides when to escalate actions, in tests the company selected. It does not measure the quality of the delivered software. ([[sources/openai-auto-review-2026]], [[posts/human-approval-agent-workflows-evidence]])
- Anthropic telemetry links more agent experience with more automatic approvals and more interruptions. The post says this does not show which policy gives better outcomes. ([[sources/anthropic-measuring-agent-autonomy]], [[posts/human-approval-agent-workflows-evidence]])
- Park et al. describe the work around delegation: planning, monitoring, reviewing, correcting code, and updating agent resources. The post uses this to map decisions to five points: before implementation, during the work, before integration, before release, and after release. The paper is under review. ([[sources/park-work-behind-delegation-2026]], [[posts/human-approval-agent-workflows-evidence]])
- The post separates execution (who performs the task), authority (who can approve, interrupt, or change boundaries), and accountability (who explains decisions within the organization). ([[concepts/execution-authority-accountability]])
- The post suggests naming the decision before choosing evidence. "Check whether two simultaneous requests can still produce two charges" names a behavior that a test or inspection can check. ([[concepts/proportional-verification]], [[posts/human-approval-agent-workflows-evidence]])
- Candidate interrupt criteria are a change in scope, access to data outside the task, a request for more permission, or an unverifiable important condition. The post presents them for a team to evaluate, not as validated. ([[concepts/risk-based-escalation]], [[posts/human-approval-agent-workflows-evidence]])
- The post says oversight cost includes configuring permissions, reviewing plans, investigating failures, and recovering. It proposes measuring active work time, unnoticed errors, rework, and recovery ability, and not approved pull requests or time to integration alone. ([[posts/human-approval-agent-workflows-evidence]])
- The post concludes it has no evidence for a general recommendation between approval for every action and risk-based escalation in software development. ([[posts/human-approval-agent-workflows-evidence]])

## Concepts and tools

- [[concepts/risk-based-escalation]]
- [[concepts/habituation-in-review]]
- [[concepts/execution-authority-accountability]]
- [[concepts/human-authorization-gate]]
- [[concepts/automation-bias]]
- [[concepts/permission-versus-sandbox]]
- [[concepts/proportional-verification]]
- [[concepts/maker-checker-verifier]]

## External sources cited

Studies:
- [[sources/chen-human-oversight-computer-use-agents-2026]]
- [[sources/yan-user-authored-permission-policies-2026]]
- [[sources/yu-habituation-at-the-gate-2026]]
- [[sources/park-work-behind-delegation-2026]]

Industry:
- [[sources/anthropic-measuring-agent-autonomy]]
- [[sources/openai-auto-review-2026]]

## Related posts

- [[posts/how-to-build-a-reliable-coding-agent-harness]]. Makes the same case for executable checks and independent evidence over instructions and approvals.
- [[posts/automating-weekly-sentry-triage-github-actions-copilot]]. Places one human approval before the agent starts. The approval-before-start model is the one the post compares with per-action approval.
- [[posts/coding-agent-execution-boundaries]]. Argues that approval prompts do not replace a sandbox. This post's permission and escalation questions rest on the same distinction.
- [[posts/hype-check-on-loop-engineering]]. Describes maker, checker, and verifier roles. Comparing them with the execution, authority, and accountability split is this wiki's synthesis, not the post's claim.
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]. Also counts review and oversight time as costs, using cost per accepted task rather than approval counts.
- [[posts/software-factory-with-github-actions]]. Uses a start label, a per-PR repair opt-in, and a maintainer merge. The post links this article for deciding what to inspect before approving.
- [[posts/how-much-autonomy-should-an-ai-agent-have]]. Gives a per-decision delegation framework and measures for the same approval question. It does not cite the studies in this post.

> Maintainer note: The post refers to an earlier article, code-review-in-the-ai-era-we-need-to-change, which is not in the wiki. The interrupt criteria and the cost measures are the post's own proposals; the post says they are for a team to evaluate, and no cited study tests them.

> Maintainer note: The Chen result is "the same observed rate" in one experiment on computer-use tasks, not on coding agents. The post says so, and the wiki keeps that limit. The post does not name the four strategies, so the planning conditions cannot be linked to specific strategy names here.

> Maintainer note: The chart on the Chen study uses 192 sessions, which matches 48 participants times four strategies. The 29 blocked of 138 problematic actions combine all four strategies and are per action, not per session. The chart's note says non-blocked actions do not necessarily mean final failures.

> Maintainer note: The Yan sentence "20.1 percentage points fewer out-of-scope actions were also blocked" is ambiguous. The wiki reads it as: user rules blocked 20.1 points fewer out-of-scope actions than approval for every action, which matches the reported negative confidence interval. Not verified against the paper.

> Maintainer note: The post lists Park et al. as "under review" and Yu et al. as accepted at a workshop. The wiki records these statuses as the post gives them, and does not treat either as published in a peer-reviewed venue.

> Maintainer note: Frontmatter pubDate is 2026-10-22, published true. Not changed.

