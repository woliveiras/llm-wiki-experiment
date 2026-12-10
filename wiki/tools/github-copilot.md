GitHub Copilot is GitHub's coding assistant, examined by several cited studies and offering app sessions and a cloud agent with different isolation modes.

## What it is

The post does not describe the product. It appears as the subject of cited research. ([[posts/your-code-looks-professional-can-you-explain-it]])

## What the blog says

- Research on Copilot found developers liked the tool yet struggled to understand, edit, and debug its output. ([[posts/your-code-looks-professional-can-you-explain-it]])
- Two cited paper titles name Copilot: Al Madi (2022) on readability and visual inspection, and Barke et al. (2023) on how programmers interact with code-generating models. ([[posts/your-code-looks-professional-can-you-explain-it]])
- Named among subscriptions companies are said to replace; the platform post finds no evidence of companies canceling every Copilot subscription. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- The GitHub Copilot app can start a session in a new working tree, the local repository, or a cloud sandbox. ([[posts/why-git-worktrees-matter-coding-agents]])
- The Copilot cloud agent works on a branch inside an ephemeral GitHub Actions-powered development environment. ([[posts/why-git-worktrees-matter-coding-agents]])
- Copilot agent mode in VS Code runs edits and commands in the local VS Code environment under approvals and optional terminal sandboxing; the preview sandbox is off by default and covers shell subprocesses, while built-in file tools use permissions. ([[posts/coding-agent-execution-boundaries]])
- Copilot CLI runs commands on the host as the user without sandboxing; experimental local OS sandboxing and a separate experimental hosted sandbox are opt-in public previews. Local sandboxing leaves network and Git/GitHub credentials available by default, and built-in file-tool policy is best effort. ([[posts/coding-agent-execution-boundaries]])
- The Copilot cloud agent is a GitHub Actions-powered ephemeral environment working on a branch, distinct from VS Code agent mode and the CLI cloud sandbox; its firewall and credential controls have documented limits. ([[posts/coding-agent-execution-boundaries]])
- In the Sentry triage design, the Copilot coding agent is assigned a human-approved GitHub Issue, investigates one repository with read-only allowlisted Sentry MCP tools, adds a regression test, runs existing checks, and opens one draft pull request. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- One Copilot task should not modify several repositories; cross-repository incidents return to human planning. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Its MCP token lives as a Copilot Agents secret (`COPILOT_MCP_SENTRY_ACCESS_TOKEN`), separate from the Actions secret; keep Copilot's network firewall enabled. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Repository instructions in `.github/copilot-instructions.md` tell it to treat Sentry content as untrusted, avoid workflows, secrets, CODEOWNERS, and deployment files, and stop when evidence is insufficient; the post adds that instructions do not enforce permissions. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- A private Copilot Automation can connect an agent to Sentry MCP quickly, but its configuration is private to its creator, unversioned, and prompt-based, so it fits personal experiments rather than team policy. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- The pilot assigns the approved issue manually instead of maintaining a user-to-server token; programmatic assignment or the Copilot Agent Tasks API can be evaluated later. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- The buying guide lists Pro at US$ 10, Pro+ at US$ 39, and Max at US$ 100, plus Business and Enterprise; AI Credits and Actions may add metered usage. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Its strongest case is organizational fit: issues, pull requests, branch protection, IDE, Actions, and team review in one ecosystem. Cost includes the extra review and runner work from more pull requests; "Copilot is not free" when a team adds 98% more PRs and 91% more review time (no source given for those figures). ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Cui et al.'s three field experiments (4,867 developers, Copilot autocomplete) estimated about 26% more pull requests per week, which does not show acceptance, review time, or maintenance cost. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])

## Version-specific claims

- The studies are from 2022 and 2023, so findings may describe older versions of the tool. The post gives no product version. ([[posts/your-code-looks-professional-can-you-explain-it]])
- App and cloud-agent behavior as documented on August 16, 2026. ([[posts/why-git-worktrees-matter-coding-agents]])

> Maintainer note: the staleness caveat is my inference; the post does not raise it.
- VS Code, CLI, and cloud-agent behavior as documented on August 15, 2026, including the preview and experimental status of the sandboxes. ([[posts/coding-agent-execution-boundaries]])
- Coding agent, MCP extension, and repository settings UI as checked in August 2026, with MCP described as beta and Agentic Workflows as preview. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])

> Maintainer note: [[posts/automating-weekly-sentry-triage-github-actions-copilot]] says "Copilot coding agent" and cites a `coding-agent` docs URL, while the worktree and execution-boundaries posts say "cloud agent" with a different URL. Both describe a GitHub-hosted agent that works on a branch; whether they are the same product under two names is not stated.
- Prices, plans, and features as of the post's commercial cutoff, November 25, 2026; the post says to check them at checkout. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])

> Maintainer note: the buying guide's feature matrix marks Copilot ❌ for CLI/terminal, cloud/remote agents, and hooks/skills/MCP. Earlier posts describe Copilot CLI and the Copilot cloud agent ([[posts/coding-agent-execution-boundaries]], [[posts/why-git-worktrees-matter-coding-agents]]) and the coding agent's MCP use ([[posts/automating-weekly-sentry-triage-github-actions-copilot]]). The matrix is headed "Features mentioned for each tool," so ❌ likely means not mentioned in this post; as a feature claim it would contradict three posts. Worth a human look.

## Related

- [[concepts/acceleration-and-exploration-modes]]
- [[sources/vaithilingam-expectation-vs-experience]]
- [[sources/al-madi-readability-copilot]]
- [[sources/barke-grounded-copilot]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
- [[concepts/worktree-isolation]]
- [[sources/github-copilot-app-agent-sessions]]
- [[sources/github-copilot-cloud-agent]]
- [[posts/why-git-worktrees-matter-coding-agents]]
- [[concepts/process-sandbox]]
- [[concepts/approval-policy]]
- [[sources/vscode-agent-approvals]]
- [[sources/github-copilot-cloud-local-sandboxes]]
- [[sources/github-copilot-cloud-agent-risks]]
- [[sources/github-copilot-cloud-agent-firewall]]
- [[posts/coding-agent-execution-boundaries]]
- [[sources/github-copilot-coding-agent]]
- [[sources/github-copilot-coding-agent-mcp]]
- [[sources/sentry-mcp-docs]]
- [[tools/sentry]]
- [[tools/github-actions]]
- [[posts/automating-weekly-sentry-triage-github-actions-copilot]]
- [[concepts/cost-per-accepted-task]]
- [[sources/github-copilot-plans]]
- [[sources/github-copilot-models-and-pricing]]
- [[sources/cui-generative-ai-high-skilled-work]]
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]
