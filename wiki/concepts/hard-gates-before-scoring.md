Hard gates before scoring is a selection rule in which a candidate must pass every binary eligibility check before a numeric score is computed, so the score only ranks what is already allowed.

## Definition

A two-stage selector. Stage one applies yes-or-no gates, such as status, environment, recency, existing work, and evidence. Stage two calculates a weighted score and sorts only the candidates that passed. The post's point is that a high count does not make a task suitable for an agent. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])

## What the blog says

- In the post's fictional table, the issue with the most events was a third-party script timeout, which the post treats as a poor agent task. Sorting by count would have chosen it. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- The selector applies hard gates first, so the score only sorts candidates that have already passed them. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- The score is a weighted sum: event frequency 0.25, trend 0.20, recency 0.15, and severity, regression, evidence completeness, and blast radius at 0.10 each, minus penalties. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- The post says "A score is not permission, and passing CI does not replace product judgment." ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Zero users can still mean real impact, because anonymous sessions, shared accounts, and privacy-preserving SDK settings can all produce zero. The post suggests accounts, tenants, sessions, or regions where they are safe to process. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- The shown selector sorts by score and then by issue ID, so a tie produces a stable result. A test checks this. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])

## Tensions and open questions

> Maintainer note: The weights, the log-normalization constants such as `minimumEvents * 100`, and the 0.65 threshold are the post's illustrative choices. It gives no calibration data and says the pilot should tune them.

> Maintainer note: The shown code implements only part of the gate list in the post. See the maintainer notes on the post page for the missing gates.

- The post does not say how to tell a penalty from a gate. Some penalties, such as weak local fix evidence, could be hard gates. Not verified.

## Related

- [[concepts/human-authorization-gate]]
- [[concepts/executable-controls]]
- [[concepts/idempotent-task-creation]]
- [[concepts/stop-conditions]]
- [[posts/automating-weekly-sentry-triage-github-actions-copilot]]
