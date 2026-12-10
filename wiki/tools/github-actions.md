GitHub Actions is GitHub's workflow runner, triggered by schedules, manual dispatch, and repository events. The post uses it to run the weekly selector, create the triage issue, send Slack messages, and handle approval labels.

## What it is

The CI and automation system built into GitHub. The post keeps the workflow inside each repository during the pilot, and treats a reusable workflow as a later step after two repositories share a stable contract. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])

## What the blog says

- The weekly workflow runs on a `schedule` with a cron expression and a `timezone`. The post treats this as "once during this operating window," not a precise trigger. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]], [[sources/github-actions-schedule-events]])
- The post says a schedule runs from the default branch and that high GitHub load can delay it. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]], [[sources/github-actions-schedule-events]])
- The workflow that creates the triage issue sends the first Slack message itself, because the post says an issue created with `GITHUB_TOKEN` may not start another workflow. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- The workflow sets `concurrency` so weekly runs do not overlap, and `timeout-minutes` on each job. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- A protected GitHub Environment with required reviewers can gate a privileged job and keep its secrets unavailable until a rule passes. The post offers this as an alternative to a repository label. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]], [[sources/github-actions-environments-required-reviewers]])
- The example pins `actions/checkout@v6`, which is a mutable tag. The post says production should pin a full commit SHA. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- A software-factory tutorial uses an issue `labeled` trigger, a reusable workflow selected by a `role` input, and a separate verify job. The agent step runs the Codex Action with a read-only sandbox and writes a result artifact that later jobs read. ([[posts/software-factory-with-github-actions]], [[sources/openai-codex-github-action]])
- The verify job runs the proposed tests in a network-disabled container. Publishing uses a separate GitHub App token, which the post says keeps the write identity distinct from the agent step. ([[posts/software-factory-with-github-actions]])
- The factory post says PRs opened with the built-in `GITHUB_TOKEN` can leave their runs waiting for approval. That is one reason it uses an App token for PR writes. ([[posts/software-factory-with-github-actions]])
- A smoke-test workflow can be dispatched with an `inject-failure` input. A failed run triggers an Incident Response workflow that opens an issue. ([[posts/software-factory-with-github-actions]])

## Version-specific claims

- The `GITHUB_TOKEN` recursion behavior and the schedule delay behavior are as the post describes them in August 2026. Not verified here.
- The `checkout@v6` tag is the example version the post used. Not checked.
- The factory post's claims about `GITHUB_TOKEN` waiting for approval and App-token triggering are as the post describes them on 2026-11-30. Not verified here.

## Related

- [[tools/github-copilot]]
- [[tools/slack]]
- [[tools/sentry]]
- [[tools/github-software-factory]]
- [[concepts/human-authorization-gate]]
- [[concepts/idempotent-task-creation]]
- [[concepts/evidence-bound-repair]]
- [[posts/automating-weekly-sentry-triage-github-actions-copilot]]
- [[posts/software-factory-with-github-actions]]
