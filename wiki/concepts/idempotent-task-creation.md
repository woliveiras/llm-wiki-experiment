Idempotent task creation is the property that repeating a scheduled or retried run produces the same task rather than a duplicate. It is built from a stable key, markers in the created record, and a search before creation.

## Definition

The post treats idempotency as part of correctness for an automated selector. A rerun or a retry should find existing work and stop, rather than open a second issue, Copilot session, or pull request. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])

## What the blog says

- The stable key is `sentry:{organization}:{project}:{issueId}`. The triage issue carries machine-readable markers: `Sentry-Issue`, `Sentry-Issue-ID`, and `Automation-Policy-Version`. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Before creating work, the workflow searches open issues and pull requests for the candidate's identifiers. The post says to search for both the short ID and the numeric ID. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Workflow concurrency prevents overlapping weekly runs, and cooldowns stop a rejected or failed candidate from coming back at once. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- "Retries without these controls can create duplicate issues, Copilot sessions, and pull requests." ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Only calls that are safe to repeat should be retried. The deduplication check should run again before any issue, task, or pull request is created on a retry. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- If selection, authentication, or deduplication fails, the workflow creates no task and starts no agent. The post calls this failing closed. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- The software-factory tutorial's Incident Response role creates or reuses one issue for each failed smoke run. After a rerun, the same issue should be the only one for that run. ([[posts/software-factory-with-github-actions]])
- For a payment retry, the post says the retry should reuse the original operation's identity through the provider's idempotency mechanism, so a supported retry cannot create a second effect. ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## Tensions and open questions

> Maintainer note: In the shown workflow, deduplication searches open issues only, and only by short ID. A candidate whose issue a maintainer closed after rejection can return in a later run. The post's cooldown rule has no code in the shown selector, so the post's own design and its code disagree here. Not run.

> Maintainer note: The post's `Selected-At` and `Automation-Policy-Version` fields are in its prose. The shown report template writes the policy version as a line of text, not as the marker the key format describes.

> Maintainer note: The factory post says "create or reuse" for incident issues but does not say how an existing issue is found. Its key format is not described, unlike the Sentry post's. Not determined. See [[posts/software-factory-with-github-actions]].

## Related

- [[concepts/hard-gates-before-scoring]]
- [[concepts/stop-conditions]]
- [[concepts/human-authorization-gate]]
- [[posts/automating-weekly-sentry-triage-github-actions-copilot]]
- [[posts/software-factory-with-github-actions]]
- [[concepts/unknown-outcome-reconciliation]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
