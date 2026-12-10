GitHub Actions is GitHub's workflow automation service, used in the blog as the deterministic, versioned control plane for weekly Sentry triage and for a label-driven software factory.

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
- In the software factory tutorial, a labeled issue (`issues: types: [labeled]`, label `agent-ready`, user with write access, `FACTORY_ENABLED` true) calls a reusable `agent.yml` that selects a role prompt; PR events start CI, Code Review, and QA independently, a merge starts Documentation, and a failed smoke run starts Incident Response. See [[concepts/software-factory]]. ([[posts/software-factory-with-github-actions]])
- PRs opened with a workflow's built-in `GITHUB_TOKEN` can leave PR-triggered runs waiting for approval, so the factory opens and updates PRs with a GitHub App installation token (Contents and Pull requests read/write, Issues read-only, webhook inactive). Only the publish job obtains that token. ([[posts/software-factory-with-github-actions]])
- The `verify` job applies agent-proposed files and tests them in a network-disabled container before anything is published. ([[posts/software-factory-with-github-actions]])
- Repository secrets `OPENAI_API_KEY` and `FACTORY_APP_PRIVATE_KEY` and variables `FACTORY_APP_ID`, `FACTORY_BOT_LOGIN`, and `FACTORY_ENABLED` configure the factory; Review and QA run only when the PR author login matches `FACTORY_BOT_LOGIN` (including `[bot]`) and the branch is in the same repository. ([[posts/software-factory-with-github-actions]])

## Version-specific claims

- Schedule, Environment, and `GITHUB_TOKEN` behavior as checked in August 2026; the example uses `actions/checkout@v6` and Node.js 20 or newer. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- GitHub Agentic Workflows are described as preview, to be revisited when the preview, governance model, and organizational policy are stable. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- The factory tutorial requires Go 1.27, Python 3.11 or later, and an OpenAI API key with Codex access; GitHub App settings are described as of the post date, 2026-11-30. ([[posts/software-factory-with-github-actions]])

> Maintainer note: both posts agree that events created with `GITHUB_TOKEN` do not reliably start other workflows. The Sentry post works around it (send Slack from the same workflow, keep the Copilot handoff manual, avoid broad personal tokens); the factory post adds a GitHub App identity. The factory post does not mention pinning actions to commit SHAs, which the Sentry post recommends for production.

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
- [[concepts/software-factory]]
- [[sources/github-software-factory-repository]]
- [[sources/openai-codex-github-action]]
- [[posts/software-factory-with-github-actions]]
