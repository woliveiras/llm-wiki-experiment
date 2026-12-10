GitHub Actions is GitHub's workflow automation service, used in the blog as the deterministic, versioned control plane for weekly Sentry triage.

## What it is

The post uses a repository-local GitHub Actions workflow to own the schedule, secret isolation, concurrency, the selector, issue creation and deduplication, job summaries, and Slack notification. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])

## What the blog says

- Scheduled workflows run from the latest commit on the default branch, need the workflow file there, support POSIX cron with an IANA timezone, and can be delayed under load, especially near the top of the hour. The post runs at minute 17 and treats the schedule as "once during this operating window." ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Most events created with a workflow's `GITHUB_TOKEN` do not start another workflow, so a separate `issues: opened` workflow may never fire; the issue-creating workflow must send the first Slack message itself. Labels applied by people trigger the decision workflow normally. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- A GitHub Environment can require reviewers and prevent self-review; its secrets are unavailable until protection rules pass. Use one when a handoff needs a user-to-server credential or when too many people can apply labels. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- The weekly workflow uses `contents: read`, `issues: write`, `pull-requests: read`, a concurrency group, and a 10-minute timeout. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Pin third-party actions to full commit SHAs in production; the example's `@v6` tag is readable but "not a supply-chain pin." ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Keep the workflow in each repository during the pilot; a reusable workflow makes sense after two repositories share a stable contract. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- GitHub Agentic Workflows combine repository events, MCP, controlled tools, and safe outputs; they may later remove glue, but the post chose a traditional Action as more mature for a first rollout. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- The Copilot cloud agent runs in an ephemeral GitHub Actions-powered environment. See [[tools/github-copilot]]. ([[posts/why-git-worktrees-matter-coding-agents]])

## Version-specific claims

- Schedule, Environment, and `GITHUB_TOKEN` behavior as checked in August 2026; the example uses `actions/checkout@v6` and Node.js 20 or newer. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- GitHub Agentic Workflows are described as preview, to be revisited when the preview, governance model, and organizational policy are stable. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])

## Related

- [[tools/sentry]]
- [[tools/github-copilot]]
- [[tools/slack]]
- [[concepts/control-and-execution-planes]]
- [[concepts/deterministic-selection]]
- [[concepts/agentic-workflow]]
- [[sources/github-actions-schedule-event]]
- [[sources/github-actions-environments]]
- [[posts/automating-weekly-sentry-triage-github-actions-copilot]]
