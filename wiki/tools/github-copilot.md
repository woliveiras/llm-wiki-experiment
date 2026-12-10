GitHub Copilot is an AI coding assistant that the readability post cites as the subject of two studies, and that the worktree post describes in its app and cloud-agent modes.

## What it is

An AI coding assistant from GitHub. The readability post names it only as the tool studied in the research it cites. ([[posts/your-code-looks-professional-can-you-explain-it]]) The worktree post describes its session locations and cloud agent. ([[posts/why-git-worktrees-matter-coding-agents]])

## What the blog says

- Research on GitHub Copilot found that developers liked the tool but struggled to understand, edit, and debug its output. ([[posts/your-code-looks-professional-can-you-explain-it]])
- Eye-tracking experiments found that model-generated code was rated about as readable as human-written code but received less visual attention. ([[posts/your-code-looks-professional-can-you-explain-it]])
- The Copilot app can start a session in a new working tree, the current repository, or a cloud sandbox. ([[posts/why-git-worktrees-matter-coding-agents]], [[sources/github-copilot-app-sessions]])
- The Copilot cloud agent works on a branch inside an ephemeral GitHub Actions-powered environment. ([[posts/why-git-worktrees-matter-coding-agents]], [[sources/github-copilot-cloud-agent]])
- The post lists GitHub Copilot among subscriptions that public implementations do not show being canceled in favor of an open model. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

- Agent mode in VS Code makes edits and runs commands in the local environment under approvals. The post says the preview terminal sandbox is off by default, covers shell subprocesses, and that built-in file tools rely on permissions. ([[posts/coding-agent-execution-boundaries]], [[sources/vscode-agent-approvals]])
- Without sandboxing, the Copilot CLI runs commands on the host as the user. Its local and hosted sandboxes are opt-in, public-preview modes. With local sandboxing on, network and Git/GitHub credentials remain available by default. ([[posts/coding-agent-execution-boundaries]], [[sources/github-copilot-cloud-and-local-sandboxes]])
- The cloud agent works on a branch in a GitHub Actions-powered ephemeral environment. The post says its firewall and credential controls have documented limits, and that it is distinct from VS Code agent mode and the CLI cloud sandbox. ([[posts/coding-agent-execution-boundaries]], [[sources/github-copilot-cloud-agent]])
- In a weekly Sentry triage pipeline, Copilot starts only after a maintainer approves a labeled GitHub Issue and assigns it by hand. It then reads Sentry through an allowlisted, read-only MCP connection and proposes one draft pull request in one repository. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]], [[sources/github-copilot-coding-agent]], [[sources/github-copilot-extending-with-mcp]])
- The post's Copilot instructions say to treat Sentry content as untrusted data, and forbid edits to workflows, secrets, CODEOWNERS, and deployment files. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]], [[concepts/untrusted-observability-data]])
- The cost post gives Copilot plans as Pro at US$ 10, Pro+ at US$ 39, and Max at US$ 100, with Business and Enterprise for organizations. AI Credits and Actions may add metered usage. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]], [[sources/github-copilot-plans]], [[sources/github-copilot-models-and-pricing]])
- The cost post says extra pull requests add review and runner work, and cites Cui et al. for about 26% more pull requests per week in autocomplete experiments. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]], [[sources/cui-generative-ai-high-skilled-work-2026]])

## Version-specific claims

> Maintainer note: The cost post says "a team adds 98% more PRs and 91% more review time" with no citation in the body. These figures do not match the Cui et al. figure of about 26% more pull requests. Recorded as unsourced, not reconciled.

- The sandbox and approval bullets above are the post's reading of GitHub and VS Code documentation as checked on August 15, 2026. The post gives no product versions.
- For the readability post: none. It names no version or date for the tool. The studies it cites are dated in the reference list, not in the body.
- For the worktree post: the app's session locations and the cloud agent's environment, as documented on August 16, 2026 according to that post. No product version is given. Not verified; the web was not fetched.
- The Copilot MCP configuration and the beta status of its settings are the post's August 2026 reading, with tool names that may change. Not verified here. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])

> Maintainer note: The body does not name the studies behind the two sentences above. The matches to Vaithilingam (2022), Al Madi (2022), and Tang (2024) are inferred from content and are not stated in the post.

## Related

- [[posts/coding-agent-execution-boundaries]]
- [[concepts/comprehension-debt]]
- [[concepts/acceleration-and-exploration]]
- [[posts/your-code-looks-professional-can-you-explain-it]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
- [[posts/why-git-worktrees-matter-coding-agents]]
- [[concepts/isolation-boundaries]]
- [[posts/automating-weekly-sentry-triage-github-actions-copilot]]
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]
- [[tools/antigravity]]

