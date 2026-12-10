Habituation is the pattern in which repeated review of agent output leads to higher approval rates and fewer comments, which may reflect less attention per decision.

## Definition

- Repeated exposure to a process can lead people to pay less attention to each individual decision. The post uses this definition from Yu et al. ([[sources/yu-2026-habituation-at-the-gate]], [[posts/human-approval-agent-workflows-evidence]]).

## What the blog says

- In Yu et al., 11,429 reviews of agent pull requests by 400 reviewers showed approval rising and comment volume falling as reviewers gained experience ([[sources/yu-2026-habituation-at-the-gate]], [[posts/human-approval-agent-workflows-evidence]]).
- Aggregate approval rates were 30.1% in the initial period and 36.8% in the final period ([[sources/yu-2026-habituation-at-the-gate]], [[posts/human-approval-agent-workflows-evidence]]).
- The study does not measure how long reviewers spent per change, nor how code quality changed over time ([[sources/yu-2026-habituation-at-the-gate]], [[posts/human-approval-agent-workflows-evidence]]).
- Fewer comments can reflect a change in the code, not only in attention. The post says comment count alone does not prove less attention ([[posts/human-approval-agent-workflows-evidence]]).
- The study does not compare frequent approvals with risk-based escalation, and does not show that removing reviewers would improve outcomes ([[sources/yu-2026-habituation-at-the-gate]], [[posts/human-approval-agent-workflows-evidence]]).
- The autonomy post says that routing every tool call to one reviewer spends review time on reads that are easy to verify, and suggests measuring that time against the errors the review actually catches ([[posts/how-much-autonomy-should-an-ai-agent-have]]). The post does not cite Yu et al. for this point.

## Tensions and open questions

- Does repeated experience change how carefully people review? The post lists this as unanswered ([[posts/human-approval-agent-workflows-evidence]]).
- Which decisions can be reused without losing the context that made them useful? ([[posts/human-approval-agent-workflows-evidence]])

> Maintainer note: Yu et al.'s approval-rate increase is a rate of approvals, not evidence about what the approver checked. It connects to [[concepts/approval-evidence]], which the post does not make explicitly.

## Related

- [[concepts/approval-evidence]]
- [[concepts/human-oversight-strategies]]
- [[sources/yu-2026-habituation-at-the-gate]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
- [[concepts/delegation-contract]]
