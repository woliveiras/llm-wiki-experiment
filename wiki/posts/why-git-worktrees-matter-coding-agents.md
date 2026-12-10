An explainer (2026-08-14) on what Git worktrees share and isolate, and why parallel coding agents turn this 2015 Git feature into source-state infrastructure.

## Claim

Coding agents created a strong use case for an old Git abstraction: worktrees give concurrent workers separate source checkouts without separate repositories. They do not isolate processes, ports, databases, credentials, networks, or external services, so they are "source-state infrastructure, not a sandbox." Worktrees make parallel work reviewable; they do not make concurrent changes compatible or perform the review. ([[posts/why-git-worktrees-matter-coding-agents]])

## Key points

- A branch gives work its own line of development; a worktree gives it its own directory. Creating a branch in the current checkout leaves your unstaged edits in the same files the agent touches. ([[posts/why-git-worktrees-matter-coding-agents]])
- `git worktree add ... HEAD` starts from the committed `HEAD` and does not copy uncommitted files; some agent tools offer that transfer explicitly. ([[posts/why-git-worktrees-matter-coding-agents]])
- Shared by default: object database, most refs (branches, tags), config and remotes, hooks, most reflogs, and the stash ref. Per worktree: checked-out files, `HEAD`, index, pseudorefs such as `MERGE_HEAD`, `logs/HEAD`, selected per-worktree refs and optional worktree config. See [[tools/git]]. ([[posts/why-git-worktrees-matter-coding-agents]])
- A linked worktree has a `.git` text file pointing to `.git/worktrees/<id>/`; tooling should resolve paths with `git rev-parse --git-path`. Git normally refuses to check out one branch in two worktrees. ([[posts/why-git-worktrees-matter-coding-agents]])
- History: `git worktree` shipped experimentally in Git 2.5 (July 2015), replacing the symlink-based `git-new-workdir` script, and first appeared as `git checkout --to`. Earlier alternatives were stash-and-switch or a second clone. ([[posts/why-git-worktrees-matter-coding-agents]])
- Agents act on the filesystem (search, edit, install, test, commit). Parallel agents need several states at once, and different branches do not stop collisions when processes share files. See [[concepts/parallel-agents]]. ([[posts/why-git-worktrees-matter-coding-agents]])
- For one serial worker a worktree is a convenience; for concurrent mutable workers "it can be a task ownership boundary." ([[posts/why-git-worktrees-matter-coding-agents]])
- Isolation ends at integration: tests against an old interface can fail after a refactor, and a migration can merge cleanly with a semantic mismatch. A human or coordinator still orders, resolves, checks, and reviews. ([[posts/why-git-worktrees-matter-coding-agents]])
- A survey of seven agent interfaces (Codex app and cloud, Claude Code, Cursor local and cloud, Copilot app and cloud agent) shows worktrees are one isolation strategy among containers, VMs, clones, and ephemeral CI environments. ([[posts/why-git-worktrees-matter-coding-agents]])
- Proposes a layered model (branch, worktree, container, VM or remote sandbox, dedicated service resources), replacing the shorthand "branch = history isolation." See [[concepts/isolation-boundaries]]. ([[posts/why-git-worktrees-matter-coding-agents]])
- Places the worktree inside the [[concepts/agent-harness]] as an environment primitive, with a lifecycle from base revision to removal. ([[posts/why-git-worktrees-matter-coding-agents]])
- Practical commands: `git worktree list --verbose` / `--porcelain`, `add`, `git -C <path> status/diff`, `remove`, `prune --dry-run --verbose`, `repair`. Removing a worktree does not delete its branch. "`git worktree list` is not a task manager." ([[posts/why-git-worktrees-matter-coding-agents]])
- Leaks: per-checkout dependencies and caches cost disk; ignored files such as `.env` do not appear; ports, databases, and Compose projects are still shared; config, hooks, and stash are shared; IDEs and scripts may assume one checkout; submodule support is incomplete; cleanup needs a defined lifecycle. ([[posts/why-git-worktrees-matter-coding-agents]])
- The author found no credible longitudinal data showing worktree adoption has grown; the evidence supports relevance, not measured adoption. ([[posts/why-git-worktrees-matter-coding-agents]])
- When to use: asynchronous edits, an untouched foreground checkout, concurrent agents, or a discardable task diff. Stay in the checkout for supervised pairing, read-only research, or tiny changes. Add a container or VM for untrusted commands or process and network boundaries. Reduce parallelism when tasks overlap heavily. ([[posts/why-git-worktrees-matter-coding-agents]])

> Maintainer note: the post's pubDate is 2026-08-14, but it says the author checked the tool documentation "on August 16, 2026," two days after publication. Either the post was revised after publication without a date change, or one date is a typo. Worth a human look.

> Maintainer note: [[posts/coding-agent-execution-boundaries]] (pubDate 2026-08-15) calls this post its "previous investigation" and says it checked product documentation on August 15, 2026, a day before this post's stated check date. That makes a typo in this post's "August 16" more likely, though still unconfirmed.

> Maintainer note: this post directly refines [[posts/hype-check-on-loop-engineering]], which calls worktrees the first practical safety boundary and defines worktree isolation as "its own branch or Git worktree." This post separates branch from worktree and says a worktree is not a security sandbox. See [[concepts/worktree-isolation]].

## Concepts and tools

- [[concepts/worktree-isolation]]
- [[concepts/isolation-boundaries]]
- [[concepts/parallel-agents]]
- [[concepts/process-sandbox]]
- [[concepts/least-privilege-credentials]]
- [[concepts/agent-harness]]
- [[concepts/repository-navigation]]
- [[concepts/virtual-environment]]
- [[tools/git]]
- [[tools/codex]]
- [[tools/claude-code]]
- [[tools/cursor]]
- [[tools/github-copilot]]

## External sources cited

- [[sources/git-2-5-release-notes]]
- [[sources/git-2-23-release-notes]]
- [[sources/git-worktree-docs]]
- [[sources/git-clone-docs]]
- [[sources/git-glossary]]
- [[sources/git-repository-layout-docs]]
- [[sources/git-rev-news-edition-5]]
- [[sources/haggerty-git-2-5-worktrees]]
- [[sources/openai-codex-git-worktrees]]
- [[sources/openai-codex-cloud-environments]]
- [[sources/claude-code-cli-reference]]
- [[sources/claude-code-run-agents-in-parallel]]
- [[sources/claude-code-desktop]]
- [[sources/cursor-3-changelog]]
- [[sources/cursor-background-agents]]
- [[sources/github-copilot-app-agent-sessions]]
- [[sources/github-copilot-cloud-agent]]
- [[sources/yang-swe-agent]]
- [[sources/geng-asynchronous-swe-agents]]

## Related posts

- [[posts/writing-code-coding-agents-can-navigate]] — linked as the post on how agents search for symbols. ([[posts/why-git-worktrees-matter-coding-agents]])
- [[posts/how-to-build-a-reliable-coding-agent-harness]] — linked as the detailed treatment of the harness model. ([[posts/why-git-worktrees-matter-coding-agents]])
- [[posts/hype-check-on-loop-engineering]] — treats worktrees as the first of three loop safety boundaries; this post narrows that claim. (maintainer link; neither post links the other)
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]] — also recommends ephemeral containers or microVMs for autonomous agents. (maintainer link; neither post links the other)
- Not ingested: how-experienced-developers-actually-use-ai-agents-in-their-daily-work (constrain, inspect, keep human judgment); code-review-in-the-ai-era-we-need-to-change (the review problem); the Hands-on Coding Assistants chapter building-your-harness. ([[posts/why-git-worktrees-matter-coding-agents]])
- [[posts/coding-agent-execution-boundaries]] — the follow-up: links this post as its "previous investigation" and quotes its boundary sentence, then refines the layered model into six boundaries; this post does not link forward. ([[posts/coding-agent-execution-boundaries]])
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]] — explains where the container and VM rows of this post's boundary table differ at the kernel level. (maintainer link; neither post links the other)
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]] — lists review capacity and coordination as costs to measure when delegating many parallel tasks. (maintainer link; neither post links the other)
