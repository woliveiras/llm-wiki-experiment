Git is the version-control system whose `git worktree`, branch refs, index, and `HEAD` behavior the post uses as the basis for concurrent agent workspaces.

## What it is

The version-control system that the post relies on. It names the features it uses: linked worktrees, branch refs, the index, and per-worktree `HEAD`. ([[posts/why-git-worktrees-matter-coding-agents]])

## What the blog says

- `git worktree` shipped experimentally in Git 2.5 in July 2015. It replaced the contributed `git-new-workdir` script, which used symbolic links. ([[posts/why-git-worktrees-matter-coding-agents]], [[sources/git-2-5-release-notes]])
- The post says the feature first appeared as `git checkout --to` before becoming `git worktree add`. ([[posts/why-git-worktrees-matter-coding-agents]], [[sources/git-rev-news-2015-07]])
- `git switch` arrived in Git 2.23 in 2019. ([[posts/why-git-worktrees-matter-coding-agents]], [[sources/git-2-23-release-notes]])
- The object database, most refs, configuration, hooks, and the stash ref are shared across worktrees. Checked-out files, `HEAD`, the index, and pseudorefs such as `MERGE_HEAD` are per worktree. ([[posts/why-git-worktrees-matter-coding-agents]], [[sources/git-worktree-docs]])
- A linked worktree has a `.git` file that points to private metadata under `.git/worktrees/<id>/`. Tools should resolve paths with `git rev-parse --git-path`. ([[posts/why-git-worktrees-matter-coding-agents]], [[sources/git-repository-layout-docs]])
- Git normally refuses to check out one branch in two worktrees. Removing a worktree does not delete its branch. ([[posts/why-git-worktrees-matter-coding-agents]], [[sources/git-worktree-docs]])
- `git worktree remove` refuses dirty worktrees by default. `git worktree prune` clears metadata for missing directories. `git worktree repair` reconnects paths after a move. ([[posts/why-git-worktrees-matter-coding-agents]], [[sources/git-worktree-docs]])
- Multiple checkout support is described as experimental, and submodule support as incomplete. ([[posts/why-git-worktrees-matter-coding-agents]], [[sources/git-worktree-docs]])
- A second clone was the older alternative to worktrees. It has separate refs and configuration, but it is another repository to fetch and maintain. Local clone optimizations reduce copying. ([[posts/why-git-worktrees-matter-coding-agents]], [[sources/git-clone-docs]])

- A linked worktree's `.git` is a file that points to metadata in the main repository's common Git directory, often by an absolute host path. A container that sees only the worktree may not resolve it, so `git status` and `git commit` can fail there while builds and tests still run. ([[posts/coding-agent-execution-boundaries]])
- `git worktree remove` refuses tracked and untracked changes without `--force`, but ignored files can be deleted without it. The post checks ignored files with `git status --short --ignored` before removal. ([[posts/coding-agent-execution-boundaries]], [[sources/git-status-docs]])
- A worktree is a coordination and inspectability mechanism, not an access-control boundary. A process that can read host paths can still reach the primary checkout, the common Git directory, or `~/.ssh`. ([[posts/coding-agent-execution-boundaries]])

## Version-specific claims

- Git 2.5 (July 2015): worktrees shipped experimentally. ([[posts/why-git-worktrees-matter-coding-agents]], [[sources/git-2-5-release-notes]])
- Git 2.23 (2019): `git switch` introduced. ([[posts/why-git-worktrees-matter-coding-agents]], [[sources/git-2-23-release-notes]])
- Current status of multiple checkouts (experimental) and submodules (incomplete), as the post cites the current `git worktree` documentation. The post does not date that reading. Not verified; the web was not fetched.

> Maintainer note: The post's command examples were not run or checked against Git's documentation here. The wiki records only the behavior the post attributes to Git's documentation.

## Related

- [[posts/coding-agent-execution-boundaries]]
- [[concepts/isolation-boundaries]]
- [[concepts/safe-execution]]
- [[tools/codex]]
- [[tools/cursor]]
- [[tools/claude-code]]
- [[tools/github-copilot]]
- [[posts/why-git-worktrees-matter-coding-agents]]
