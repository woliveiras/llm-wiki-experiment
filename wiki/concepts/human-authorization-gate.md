A human authorization gate is a checkpoint where a named person records approval before an agent starts work. The decision lives in a system the team audits, and notifications stay separate from it.

## Definition

The post separates a notification from a decision. Slack tells the team that a candidate is waiting. The decision is a GitHub label or environment approval, which leaves an audit trail in the repository. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])

## What the blog says

- Slack is for notification only. GitHub records the decision, and the workflow's Slack messages say the same. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]], [[tools/slack]])
- The label states are `awaiting-approval` (no agent may start), `copilot-approved` (a maintainer accepts the candidate), `copilot-rejected`, and `copilot-delegated` (assigned to Copilot). ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- A repository label works as an authorization control only if trusted maintainers are the only people who can apply it. Otherwise the post recommends a protected GitHub Environment with required reviewers. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]], [[sources/github-actions-environments-required-reviewers]])
- In the pilot, the approved state does not start the agent. A maintainer assigns the issue to Copilot by hand, and the post says this avoids storing a user-to-server token. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]], [[tools/github-copilot]])
- Approval covers the investigation and a draft pull request. A person still reviews and merges the pull request. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- The post's approval comment says the resulting pull request "must remain draft until human review." ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- An approval records a decision, not what the approver checked or which evidence supported it. The later human-approval post makes this point about approval buttons in general. ([[posts/human-approval-agent-workflows-evidence]])
- For an outbound action such as sending a file by email, the post wants the approval to show the recipient and the attachment. A prompt that only asks to finish the task shows neither. ([[posts/running-a-bot-without-access-to-personal-files]])

## Tensions and open questions

> Maintainer note: The Sentry post's gate is a start gate: one approval before the agent runs. The later human-approval post contrasts this with approval for every action, which is a gate on each covered action. The two are different designs, and that post reports no test of either in software development. See [[concepts/risk-based-escalation]].

> Maintainer note: The decision workflow runs on any `labeled` event and checks only the label name and the `sentry-triage` label. The gate therefore depends on who holds label permission in the repository. The post treats that as an admin setting and does not show how it is configured. Not verified.

> Maintainer note: The post sets the human gate before the agent. Compare [[concepts/maker-checker-verifier]], where the checker reviews work after it is made. Both patterns put a human in the loop, at different points.

- The post does not say how long a candidate can stay in `awaiting-approval` before it expires. The 14-day recurrence check happens after merge, not during approval.

## Related

- [[concepts/executable-controls]]
- [[concepts/hard-gates-before-scoring]]
- [[concepts/maker-checker-verifier]]
- [[concepts/risk-based-escalation]]
- [[concepts/safe-execution]]
- [[tools/slack]]
- [[tools/github-actions]]
- [[posts/automating-weekly-sentry-triage-github-actions-copilot]]
- [[posts/human-approval-agent-workflows-evidence]]
- [[posts/running-a-bot-without-access-to-personal-files]]
