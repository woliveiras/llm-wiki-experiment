A post that designs a weekly GitHub Actions job to select Sentry issues with fixed rules, open one triage issue for human approval, and hand the approved issue to GitHub Copilot.

## Claim

Selection, authorization, and execution should be three separate steps with separate controls. A repository-owned, deterministic workflow can query Sentry REST, apply hard gates and a score, and open one sanitized GitHub Issue. Copilot should start only after a maintainer approves that candidate, and then it gets read-only Sentry MCP access and proposes a draft pull request. The post says a score orders candidates and does not authorize work. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])

## Key points

- Manual weekly triage bundles four jobs: selection, diagnosis, implementation, and governance. A single open prompt such as "find our worst Sentry issue and fix it" leaves all four to one non-reproducible run. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Frequency alone misleads. In the post's fictional table, a 1,840-event third-party timeout would rank first by count, though the post treats it as a poor coding-agent task. The selector therefore applies hard gates before any score. ([[concepts/hard-gates-before-scoring]])
- The post lists eleven hard gates, including unresolved status, production environment, lookback, exactly one repository mapping, no existing issue or PR, a cooldown, no expected or external noise, enough evidence, no destructive or auth work, and remaining budget. ([[concepts/hard-gates-before-scoring]])
- The score is a weighted sum of event frequency (0.25), trend (0.20), recency (0.15), and severity, regression, evidence completeness, and blast radius (0.10 each), minus penalties. The post calls the weights a starting point. ([[concepts/hard-gates-before-scoring]])
- The post compares five architectures on weighted drivers. Its matrix gives 90 out of 100 to the chosen Action-plus-Copilot design, against 75 for GitHub Agentic Workflows, 64 for a custom service, and 62 for a private Copilot Automation. The ratings are the author's judgments. ([[tools/github-actions]], [[tools/github-copilot]])
- Slack only notifies. GitHub records the decision through labels: `awaiting-approval`, `copilot-approved`, `copilot-rejected`, and `copilot-delegated`. ([[concepts/human-authorization-gate]], [[tools/slack]])
- The post says an issue created with the workflow's `GITHUB_TOKEN` may not start a second workflow. It therefore sends the first Slack message from the workflow that creates the issue. The post found this while checking control flow and did not verify it against a live run. ([[tools/github-actions]])
- During the pilot, a maintainer assigns the approved issue to Copilot by hand. The post treats this as one click that avoids a broad user-to-server token. ([[tools/github-copilot]], [[concepts/human-authorization-gate]])
- Credentials are split by consumer: `SENTRY_READ_TOKEN` with `event:read` for the workflow, and `COPILOT_MCP_SENTRY_ACCESS_TOKEN` for the Copilot MCP server. Both are organization tokens, not personal ones. ([[tools/sentry]], [[concepts/safe-execution]])
- Sentry text counts as untrusted input. Exception messages, URLs, breadcrumbs, and tags may hold user-controlled text, so full events stay out of prompts and GitHub. ([[concepts/untrusted-observability-data]])
- The Copilot repository instructions list eleven rules, such as one draft pull request, no workflow or secret edits, and no new dependency unless needed. The post adds that instructions do not enforce permissions. ([[concepts/executable-controls]])
- The post says to fail closed. If Sentry, selection, authentication, or deduplication fails, no task is created. Retries are limited to calls that are safe to repeat. ([[concepts/idempotent-task-creation]])
- The rollout has six phases. The exit gates are at least 70% of selected candidates judged investigable in report-only mode, and at least 60% of investigations useful and of draft PRs passing CI after one correction round. ([[concepts/stop-conditions]])
- The post's stop conditions include a secret or personal data in an issue, log, artifact, or PR, more than one PR per repository per cycle, and selection precision below 50% after tuning. ([[concepts/stop-conditions]])
- The post reports no measured pilot results. Its numbers are targets and illustrative values. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])

## Concepts and tools

- [[concepts/hard-gates-before-scoring]]
- [[concepts/human-authorization-gate]]
- [[concepts/untrusted-observability-data]]
- [[concepts/idempotent-task-creation]]
- [[concepts/executable-controls]]
- [[concepts/safe-execution]]
- [[concepts/maker-checker-verifier]]
- [[concepts/stop-conditions]]
- [[tools/github-actions]]
- [[tools/github-copilot]]
- [[tools/sentry]]
- [[tools/slack]]

## External sources cited

Sentry:
- [[sources/sentry-api-list-organization-issues]]
- [[sources/sentry-api-authentication]]
- [[sources/sentry-api-permissions-scopes]]
- [[sources/sentry-api-rate-limits]]
- [[sources/sentry-mcp]]

GitHub:
- [[sources/github-actions-schedule-events]]
- [[sources/github-actions-environments-required-reviewers]]
- [[sources/github-copilot-coding-agent]]
- [[sources/github-copilot-extending-with-mcp]]

Slack:
- [[sources/slack-incoming-webhooks]]

## Related posts

- [[posts/how-to-build-a-reliable-coding-agent-harness]]. Makes the same case for executable controls and independent checks over instructions. This post applies it to a weekly triage pipeline.
- [[posts/coding-agent-execution-boundaries]]. Its ambient-authority and credential boundary points explain why the post uses separate, read-only tokens.
- [[posts/hype-check-on-loop-engineering]]. Its stop conditions and budget limits match the pilot's stop conditions and per-repository caps.
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]. Discusses limiting an agent's egress and credentials. This post applies the same idea to one scheduled task.
- [[posts/software-factory-with-github-actions]]. Also uses GitHub Actions and labels to gate agent work. The factory post places its gates on issue start, per-PR repair, and merge, and does not use required-reviewer environments.

> Maintainer note: The post's frontmatter gives `pubDate` 2026-08-24 and `published: true`. The wiki records these as stated and does not change the publication state.

> Maintainer note: The platform claims (GitHub schedule behavior, `GITHUB_TOKEN` not starting workflows, Sentry endpoint parameters, Copilot MCP beta status and tool names) are the post's reading of documentation it says it checked in August 2026. This ingest did not fetch the web, so none of them is verified here.

> Maintainer note: The selector code implements only some of the eleven hard gates. It checks status, minimum events, feedback category, ignored title patterns, recency, and evidence. It does not check the repository mapping, cooldown, budget, or destructive-work exclusion, and the existing-issue and PR check lives in the workflow instead. The post's own sentence says this version "cannot identify every externally owned issue."

> Maintainer note: Deduplication in the workflow searches open issues only, and only by short ID. Step 8 asks maintainers to close rejected issues, so a rejected candidate could return in a later week. The post's cooldown gate has no code in the shown selector. The post's text also asks for a search by numeric ID, which the workflow does not do.

> Maintainer note: The shown selector calls the list endpoint once with `limit=100` and no cursor handling, and throws on any non-OK response. The retry with backoff for 429 and 5xx, cursor pagination, and detail fetches for the top candidates appear in the post's prose but not in its code.

> Maintainer note: The post's config sets `minimumScore` to 0.65, and its unit tests use 0.5. The post says the test command should report four passing tests, and the test file has four `test(` calls. The tests were not run here.

> Maintainer note: The prose says the weekly run is at "Monday 07:00." The cron is `17 7 * * 1` with `Europe/Madrid`, which is 07:17. The post's own rule to use an uncommon minute suggests the cron is the intended value.

> Maintainer note: I recomputed the decision matrix. The weights sum to 100, and each total (62, 90, 75, 64) matches the ratings. The matrix is the author's judgment, so the totals show arithmetic consistency and nothing more.

> Maintainer note: The `actions/checkout@v6` example uses a mutable tag. The post says to pin to a commit SHA in production, so the example is a readability choice the post acknowledges.
