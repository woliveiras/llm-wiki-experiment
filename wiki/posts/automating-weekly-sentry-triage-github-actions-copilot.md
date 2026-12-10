An architecture proposal and build guide (2026-08-24) for a weekly GitHub Actions workflow that selects one Sentry issue deterministically, asks humans to approve it, and only then hands it to GitHub Copilot.

## Claim

Manual Sentry triage mixes selection, diagnosis, implementation, and governance; a single "find our worst issue and fix it" prompt leaves all four to one non-deterministic run. The post splits them: a plain, versioned GitHub Actions workflow selects candidates through the Sentry REST API with hard gates and a reproducible score, a person approves or rejects in a GitHub Issue, and only then does Copilot investigate with read-only Sentry MCP context and open a draft pull request. "The useful split" is between selection, authorization, and execution. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])

## Key points

- The scenario is hypothetical (an "Organization" with four `acme/*` repositories), because real production details cannot be exposed; an "observability champion" currently triages Sentry by hand each week. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- The automation replaces the search and bookkeeping, not the champion's judgment: rejecting expected cancellations, spotting external or runtime-caused errors, noticing poor symbolication, checking for existing work, testability, and cross-repository scope. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Two planes: a deterministic control plane (schedule, REST query, hard gates, score, deduplication, triage issue) and an agentic execution plane that starts only after human approval. See [[concepts/control-and-execution-planes]]. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Frequency alone fails: a fictional 1,840-event third-party script timeout would win a sort by count, yet may be the worst task for a coding agent. Hard gates run first; the score only orders survivors, and "a score is not permission." See [[concepts/deterministic-selection]]. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Five options compared on weighted drivers (governance 20, deterministic selection 15, security 15, maintenance 15, and smaller weights): traditional Action plus Copilot scored 90, Agentic Workflow 75, custom service 64, private Copilot Automation 62. The vendor automated-fix option was discussed but not scored. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- A private Copilot Automation is quick for personal experiments but its policy is private, unversioned, and prompt-based; GitHub Agentic Workflows may later remove glue but were judged less mature for a first rollout. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Fourteen first-version limits include an `event:read` Organization Token, explicit project-to-repository mapping, at most one candidate per repository per week, sanitized issues, human approval, read-only allowlisted MCP tools, one draft PR per task, unchanged CI and branch protection, fail-closed behavior, and report-only start. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- An issue created with the workflow's `GITHUB_TOKEN` may not trigger a second workflow, so the weekly workflow sends the first Slack message itself. See [[tools/github-actions]]. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Observability data is untrusted input: never paste complete events into prompts, keep only identifiers, links, aggregates, and sanitized reasons in GitHub. See [[concepts/prompt-injection]]. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Two separate Sentry Organization Tokens per consumer (Actions REST, Copilot MCP), no personal tokens, no reuse of publication or deployment tokens. See [[concepts/least-privilege-credentials]]. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Authorization lives in GitHub labels (or a protected Environment when label rights are too broad); Slack is notification only. See [[concepts/approval-policy]]. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Fail closed: if Sentry, selection, authentication, or deduplication fails, no task is created and no agent starts; retry only safe calls and re-check deduplication before any creation. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Rollout runs from preparation through report-only, approved investigation, approved draft PR, automatic drafts for allowlisted classes, to a shared workflow, each with an exit gate. See [[concepts/progressive-rollout]]. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- The build section gives a dependency-free Node.js selector with tests, a JSON config, a weekly workflow, a label-triggered decision workflow, a Slack Incoming Webhook, MCP config, and a Copilot instructions section; the final handoff to Copilot stays a manual assignment in the pilot. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- "Instructions do not enforce permissions": read-only credentials, protected branches, limited tools, and human review do. See [[concepts/executable-controls]]. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Pilot metrics (selection precision at least 70%, useful investigations at least 60%, CI pass at least 60%, recurrence below 20%, zero duplicates and leaks) are collected through human-applied labels and a monthly report, not a dashboard; the number of agent PRs is not a success metric. See [[concepts/loop-metrics]]. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Stop conditions (leaks, duplicate PRs, precision below 50%, rewrites, slow review, weakened branch protection, preview churn, budget) send the pilot back to report-only. See [[concepts/loop-stop-conditions]]. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Real-time 24/7 response is out of scope and promised for a separate post. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])

> Maintainer note: the selector code is simpler than the policy it illustrates. The score formula subtracts `penalties`, but `scoreIssue` has no penalty term; the code implements only some of the eleven hard gates (deduplication runs in the workflow step, and environment and repository mapping come from the query and config); and the post recommends an `Automation-Policy-Version` marker that `renderReport` does not emit. The post itself says this selector "cannot identify every externally owned issue" and needs project-specific rules later.

## Concepts and tools

- [[concepts/control-and-execution-planes]]
- [[concepts/deterministic-selection]]
- [[concepts/progressive-rollout]]
- [[concepts/approval-policy]]
- [[concepts/least-privilege-credentials]]
- [[concepts/prompt-injection]]
- [[concepts/executable-controls]]
- [[concepts/loop-metrics]]
- [[concepts/loop-stop-conditions]]
- [[concepts/smallest-coherent-change]]
- [[concepts/agentic-workflow]]
- [[tools/sentry]]
- [[tools/github-actions]]
- [[tools/github-copilot]]
- [[tools/slack]]

## External sources cited

- [[sources/sentry-api-list-organization-issues]]
- [[sources/sentry-api-authentication]]
- [[sources/sentry-api-permissions]]
- [[sources/sentry-api-rate-limits]]
- [[sources/sentry-mcp-docs]]
- [[sources/github-actions-schedule-event]]
- [[sources/github-actions-environments]]
- [[sources/github-copilot-coding-agent]]
- [[sources/github-copilot-coding-agent-mcp]]
- [[sources/slack-incoming-webhooks]]

> Maintainer note: all ten references appear only under `## References`; none is linked next to a claim in the body. The "Used to support" mappings on each source page are my inference from topic and section headings. The post says it checked the documentation "in August 2026" without a day.

## Related posts

- [[posts/coding-agent-execution-boundaries]] — also separates approval from containment and treats credentials as authority independent of local isolation. (maintainer link; neither post links the other)
- [[posts/hype-check-on-loop-engineering]] — its closed loops, stop conditions, metrics, and scoped credentials closely match this pilot's design, which reads as a worked example. (maintainer link; neither post links the other)
- [[posts/how-to-build-a-reliable-coding-agent-harness]] — argues that a prompt cannot prove a workflow occurred, the same principle as this post's "instructions do not enforce permissions." (maintainer link; neither post links the other)
- [[posts/human-approval-agent-workflows-evidence]] — questions what human approvals verify, using evidence on per-action approval, escalation, and reviewer habituation. (maintainer link; neither post links the other)
- [[posts/software-factory-with-github-actions]] — a later GitHub Actions factory where the `agent-ready` label starts the agent directly and a GitHub App opens PRs, versus this post's manual Copilot handoff. (maintainer link; neither post links the other)

> Maintainer note: this post links no earlier post. It never uses the words "loop" or "harness," so the connections above are my synthesis.
- [[posts/how-much-autonomy-should-an-ai-agent-have]] — a later general guide to combining fixed workflows with bounded agent discretion. (maintainer link; neither post links the other)
