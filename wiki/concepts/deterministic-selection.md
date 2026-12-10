Deterministic selection chooses which work an agent may receive through versioned rules: hard gates first, then an explainable score that orders but never authorizes, with idempotency keys to prevent duplicates.

## Definition

The selector scores an issue only after it passes every hard gate; the score sorts eligible candidates and "does not authorize." The same input should produce the same shortlist and reasons. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])

## What the blog says

- Frequency tells how often an issue happens, not whether the repository contains a safe local fix; sorting by count would pick a high-volume third-party timeout. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Eleven hard gates: unresolved status (ongoing, regressed, or escalating), production, inside the lookback, exactly one repository, no open PR or triage issue, not denied or cooling down, not feedback or expected cancellation, not clearly external, enough evidence, no destructive, auth, secret, or protected-workflow work, and remaining repository budget. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Candidates that map to several repositories or lack evidence go to manual triage rather than exclusion. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Starting score: weighted frequency (0.25), trend (0.20), recency (0.15), and severity, regression, evidence completeness, and blast radius (0.10 each), minus penalties. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- `userCount` can be zero while real users are affected (anonymous sessions, shared accounts, privacy-preserving SDKs); accounts, tenants, sessions, or regions may represent impact better. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Ties break on a stable issue ID. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- "Idempotency is part of correctness": a stable key, machine-readable markers in each issue, a search of open issues and PRs before creating work, workflow concurrency, and cooldowns. Retries without them can duplicate issues, agent sessions, and PRs. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- The selection policy is tested as code with Node's built-in test runner, and the weekly workflow runs those tests before selecting. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])

## Tensions and open questions

- The post's own selector cannot identify every externally owned issue from summary fields; ambiguous candidates still go to human review, and project-specific rules should be added only once the pilot shows they improve precision. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Ignored title patterns are a starting policy: a network error may still be locally actionable when retry or offline behavior is broken. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])

> Maintainer note: the example code omits the penalty term and several gates that the policy lists; see the note on [[posts/automating-weekly-sentry-triage-github-actions-copilot]].

## Related

- [[concepts/control-and-execution-planes]]
- [[concepts/executable-controls]]
- [[concepts/progressive-rollout]]
- [[tools/sentry]]
- [[tools/github-actions]]
- [[sources/sentry-api-list-organization-issues]]
- [[posts/automating-weekly-sentry-triage-github-actions-copilot]]
- [[concepts/durable-run-state]]
