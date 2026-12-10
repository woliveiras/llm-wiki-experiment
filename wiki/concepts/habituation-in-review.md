Habituation in review is the possibility that repeated exposure to an approval process makes reviewers give each decision less attention, the interpretation a study gives to rising approval rates and falling comment volume.

## Definition

The post uses habituation for the authors' reading of Yu et al.: as reviewers gained experience, approvals rose and comments fell, a pattern the authors describe as consistent with habituation. The study does not measure attention directly. ([[posts/human-approval-agent-workflows-evidence]], [[sources/yu-habituation-at-the-gate-2026]])

## What the blog says

- Across 11,429 reviews of agent-generated pull requests by 400 reviewers, the approval rate rose from 30.1% to 36.8% between the initial and final periods. ([[sources/yu-habituation-at-the-gate-2026]], [[posts/human-approval-agent-workflows-evidence]])
- Comment volume fell as reviewers gained experience. The post compares the first and tenth deciles of experience for this measure. ([[posts/human-approval-agent-workflows-evidence]], [[sources/yu-habituation-at-the-gate-2026]])
- The study does not measure how long reviewers spent on each change or how code quality changed over time. ([[posts/human-approval-agent-workflows-evidence]])
- Fewer comments may come with less attention, but count alone does not prove it. The code may also have changed in ways that gave reviewers less to comment on. ([[posts/human-approval-agent-workflows-evidence]])
- The post treats this as a reason to investigate how review changes with repeated use. It does not show that removing reviewers would improve outcomes. ([[posts/human-approval-agent-workflows-evidence]])
- Open question in the post: does repeated experience change how carefully people review? ([[posts/human-approval-agent-workflows-evidence]])

## Tensions and open questions

> Maintainer note: The approval rate compares two aggregate periods. The post says the increase does not, by itself, demonstrate less attention or explain its cause.

> Maintainer note: The study is accepted at a workshop, per the post. It is not presented as a peer-reviewed publication here.

> Maintainer note: [[concepts/automation-bias]] is a related but different idea. Automation bias concerns trusting polished output; habituation concerns a process that is repeated until it loses attention. The two may both apply to agent review, but no source here shows that. Do not merge them without evidence.

> Maintainer note: Anthropic's telemetry, cited in the post, links more agent experience with more automatic approvals and more interruptions. That is a different measure from review attention, and the post does not connect the two. See [[sources/anthropic-measuring-agent-autonomy]].

## Related

- [[concepts/automation-bias]]
- [[concepts/risk-based-escalation]]
- [[concepts/execution-authority-accountability]]
- [[posts/human-approval-agent-workflows-evidence]]
- [[sources/yu-habituation-at-the-gate-2026]]
