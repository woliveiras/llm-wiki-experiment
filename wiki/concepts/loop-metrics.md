Loop metrics measure whether an agent loop is worth running.

## Definition

The post proposes six metrics: completion rate, halt quality, cost per completed task, review burden, comprehension debt, and failure concentration. ([[posts/hype-check-on-loop-engineering]])

## What the blog says

- Measure completion rate per loop type, because different loops have different baselines. ([[posts/hype-check-on-loop-engineering]])
- Halt quality asks whether the loop stopped for the right reason. Stopping early and claiming success is dangerous. Stopping on budget with a useful report is healthy. ([[posts/hype-check-on-loop-engineering]])
- Cost per completed task includes tokens, CI minutes, external API calls, and human review time. A loop that saves coding time but doubles review time has moved the bottleneck. ([[posts/hype-check-on-loop-engineering]])
- Review burden counts comments, correction rounds, and human commits after the loop finishes. ([[posts/hype-check-on-loop-engineering]])
- See [[concepts/comprehension-debt]]. Repeated identical failures point to the harness, task boundary, verifier, or stop condition. ([[posts/hype-check-on-loop-engineering]])
- The Sentry triage pilot targets selection precision of at least 70%, useful investigations of at least 60%, draft PR CI pass of at least 60% within one iteration, review time no worse than a manual fix, 14-day recurrence below 20%, zero duplicates and leaks, and a cost baseline per approved candidate. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Human judgments (candidate valid, investigation useful, recurrence) are recorded as labels and combined with PR, checks, and Sentry data in a monthly report, without a dashboard or database. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- "The number of agent pull requests is not a success metric"; draft PR creation rate is observed, not optimized in isolation. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- To compare oversight approaches, look at active work time, unnoticed errors, rework, and recovery ability; approved PRs or time to integration alone do not answer quality and effort questions. ([[posts/human-approval-agent-workflows-evidence]])
- Fewer approval requests do not necessarily mean less work; effort may move to after release, when a failure is harder to contain. ([[posts/human-approval-agent-workflows-evidence]])
- The buying guide formalizes a related metric, cost per accepted task, with subscription, extra usage, infrastructure, and human time over accepted tasks; failed attempts stay in the cost. See [[concepts/cost-per-accepted-task]]. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- More pull requests are not more value: Cui et al.'s 26% more PRs per week does not show acceptance, review time, or maintenance cost. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- The software factory post says to measure whether the proposed change needs less human rework, not simply whether the model produces code quickly. ([[posts/software-factory-with-github-actions]])
- The autonomy post measures over all in-scope requests: verified completion without human intervention, all verified resolutions, unsafe attempts versus unauthorized effects, review load and median/95th-percentile time including approval waits, and cost per verified resolution. ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## Tensions and open questions

> Maintainer note: the post links "moved the bottleneck" to a post on code review in the AI era (slug code-review-in-the-ai-era-we-need-to-change), which is not yet ingested.

> Maintainer note: [[posts/how-to-build-a-reliable-coding-agent-harness]] proposes a broader metric set for evaluating harnesses (navigation, oracle strength, exercise, evolution, operational reliability) and stresses repeated runs and variance. See [[concepts/harness-evaluation]].

## Related

- [[concepts/loop-engineering]]
- [[concepts/comprehension-debt]]
- [[concepts/loop-stop-conditions]]
- [[concepts/loop-failure-modes]]
- [[concepts/harness-evaluation]]
- [[concepts/progressive-rollout]]
- [[posts/automating-weekly-sentry-triage-github-actions-copilot]]
- [[concepts/human-oversight-strategies]]
- [[posts/human-approval-agent-workflows-evidence]]
- [[concepts/cost-per-accepted-task]]
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]
- [[posts/software-factory-with-github-actions]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
