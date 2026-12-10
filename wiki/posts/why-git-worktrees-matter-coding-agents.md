A post arguing that Git worktrees give concurrent coding agents separate checked-out files, but that they isolate source state only, not processes, services, or integration.

## Claim

Git worktrees give concurrent workers separate files, indexes, and `HEAD`s inside one repository, which makes them a practical task boundary for agents. They are source-state infrastructure, not a sandbox: processes, ports, databases, credentials, networks, and external services need separate controls, and integration still needs review. ([[posts/why-git-worktrees-matter-coding-agents]])

## Key points

- A new branch changes the name of the work, not the files. Switching branches in the open directory leaves unstaged edits and shared mutable state in place. ([[posts/why-git-worktrees-matter-coding-agents]])
- `git worktree add ../agent-auth -b agent/auth-refactor HEAD` gives the agent its own directory and index, and leaves the current checkout untouched. Uncommitted files are not copied unless an agent tool copies them explicitly. ([[posts/why-git-worktrees-matter-coding-agents]])
- Git shares the object database, most refs, configuration, hooks, and the stash ref across worktrees. Checked-out files, `HEAD`, and the index are per worktree. ([[posts/why-git-worktrees-matter-coding-agents]], [[sources/git-worktree-docs]])
- The post rejects the shorthand "branch → history isolation." A branch is a named, movable ref in a shared repository. ([[posts/why-git-worktrees-matter-coding-agents]])
- Worktrees predate agents. Git 2.5 shipped them experimentally in July 2015. Before that, developers used stash-and-switch or second clones. ([[posts/why-git-worktrees-matter-coding-agents]], [[sources/git-2-5-release-notes]], [[sources/git-rev-news-2015-07]])
- Serial work fits one directory moved through several states. Concurrent agents need several states at once, so the post treats a worktree as a task ownership boundary for mutable workers. ([[posts/why-git-worktrees-matter-coding-agents]])
- The post reports documented behavior for several products as checked on August 16, 2026. Codex can run managed worktrees, and Codex cloud uses a container. Claude Code offers `--worktree` in the CLI. Cursor offers worktrees and remote machines. The GitHub Copilot app can use a new working tree, the local checkout, or a cloud sandbox. ([[posts/why-git-worktrees-matter-coding-agents]], [[tools/codex]], [[tools/claude-code]], [[tools/cursor]], [[tools/github-copilot]])
- Isolation comes in layers: branch, worktree, container or VM, and dedicated service resources. Each layer gives one kind of separation and none covers the rest. ([[posts/why-git-worktrees-matter-coding-agents]], [[concepts/isolation-boundaries]])
- Known leaks: per-checkout dependencies and caches consume disk, ignored configuration is not copied, ports and databases are shared, hooks and the stash are shared, IDE indexes may assume one checkout, and submodule support is incomplete in the current documentation. ([[posts/why-git-worktrees-matter-coding-agents]], [[sources/git-worktree-docs]])
- Cleanup is part of the lifecycle. `git worktree remove` refuses dirty worktrees, removing a worktree keeps its branch, `prune` clears metadata for missing directories, and `repair` reconnects moved paths. ([[posts/why-git-worktrees-matter-coding-agents]], [[sources/git-worktree-docs]])
- In a harness, the worktree is an environment primitive between choosing a base revision and integrating or discarding the result. Verification and review happen inside that flow. ([[posts/why-git-worktrees-matter-coding-agents]], [[concepts/harness-engineering]])
- Isolated worktrees prevent overwriting files. They do not make concurrent changes compatible. Tests written for an old interface can fail after a refactor, and a migration can merge cleanly with a semantic mismatch. ([[posts/why-git-worktrees-matter-coding-agents]])
- The author uses a task worktree for asynchronous edits, parallel agents, and task-level diffs that can be discarded whole. He stays in the current checkout for pairing, read-only research, and small changes. ([[posts/why-git-worktrees-matter-coding-agents]])
- The post found no longitudinal data on developer adoption of worktrees. It cites the 2026 CAID preprint as support for an orchestration design, not as proof that worktrees alone produced its gains. ([[posts/why-git-worktrees-matter-coding-agents]], [[sources/caid-asynchronous-agents-2026]])

## Concepts and tools

- [[concepts/isolation-boundaries]]
- [[concepts/safe-execution]]
- [[concepts/harness-engineering]]
- [[tools/git]]
- [[tools/codex]]
- [[tools/claude-code]]
- [[tools/cursor]]
- [[tools/github-copilot]]

## External sources cited

- [[sources/git-worktree-docs]]
- [[sources/git-clone-docs]]
- [[sources/git-glossary]]
- [[sources/git-repository-layout-docs]]
- [[sources/git-2-5-release-notes]]
- [[sources/git-2-23-release-notes]]
- [[sources/git-rev-news-2015-07]]
- [[sources/github-blog-git-2-5-worktrees]]
- [[sources/openai-codex-worktrees]]
- [[sources/openai-codex-cloud-environments]]
- [[sources/claude-code-cli-usage]]
- [[sources/claude-code-parallel-agents]]
- [[sources/claude-code-desktop]]
- [[sources/cursor-3-changelog]]
- [[sources/cursor-background-agents]]
- [[sources/github-copilot-app-sessions]]
- [[sources/github-copilot-cloud-agent]]
- [[sources/swe-agent-2024]]
- [[sources/caid-asynchronous-agents-2026]]

## Related posts

- [[posts/hype-check-on-loop-engineering]]. Lists isolated worktrees as a safe-execution control. This post narrows that claim: a worktree isolates files and the index, not the process or the services the agent can reach.
- [[posts/how-to-build-a-reliable-coding-agent-harness]]. Covers the harness around the model. This post places the worktree inside that harness as one environment step.
- [[posts/coding-agent-execution-boundaries]]. Builds on this post. A worktree is one layer of execution isolation; the later post lists the others and the configurations that reopen them.

> Maintainer note: The post's frontmatter pubDate is 2026-08-14, but the body says the product documentation was checked on August 16, 2026. The wiki records both dates as the post states them. Which one is correct is not determined.

> Maintainer note: The post attributes a `git worktree add ../project-hotfix -b hotfix main` example to GitHub's 2015 announcement. The post does not say whether that command is verbatim or the author's adaptation. Not checked, since the web was not fetched.

> Maintainer note: The product table is the post's own reading of vendor documentation. The post gives no product versions. Those claims can go stale, and none was verified in this operation.

> Maintainer note: The post says SWE-agent is from "NeurIPS, 2024." The wiki records that as the post's listing, not as a verified venue.

> Maintainer note: The post links to `/posts/how-experienced-developers-actually-use-ai-agents-in-their-daily-work/` and `/posts/code-review-in-the-ai-era-we-need-to-change/`. Neither is in the wiki or ingested. It also links to a chapter of the author's book, which is not an external source and has no page here.

> Maintainer note: The post treats worktrees as a source-state boundary. The safe-execution page lists "isolated worktrees" as a control. Both views are kept on that page, with the post's narrower definition as the stricter reading.
