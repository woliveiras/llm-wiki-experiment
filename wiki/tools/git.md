Git is the version control system whose `git worktree` command lets one repository hold several checked-out working trees.

## What it is

At a simplified level, Git has an object database (commits, trees, blobs, tags), refs that name objects (a local branch is normally a ref under `refs/heads/`), a per-worktree `HEAD`, an index used to build the next commit, a working tree of checked-out files, and linked worktrees attached to the same common repository. ([[posts/why-git-worktrees-matter-coding-agents]])

## What the blog says

- Branch refs belong to the shared repository, not to folders; each worktree's `HEAD` points to a shared branch ref or, when detached, directly to a commit. ([[posts/why-git-worktrees-matter-coding-agents]])
- Shared by default: object database, most refs, config and remotes, hooks, most reflogs, the stash ref. Per worktree: files, `HEAD`, index, pseudorefs such as `MERGE_HEAD`, `logs/HEAD`, selected per-worktree refs, optional worktree config. ([[posts/why-git-worktrees-matter-coding-agents]])
- New commits and branch updates from any worktree are immediately visible to the common repository, and all worktrees see one stash list. ([[posts/why-git-worktrees-matter-coding-agents]])
- A linked worktree has a `.git` text file pointing to `.git/worktrees/<worktree-id>/`; Git exposes `$GIT_DIR` and `$GIT_COMMON_DIR`, and tooling should use `git rev-parse --git-path`. ([[posts/why-git-worktrees-matter-coding-agents]])
- Git normally refuses to check out one branch in two worktrees, and normally refuses to remove a dirty worktree. Removing a worktree does not delete its branch. ([[posts/why-git-worktrees-matter-coding-agents]])
- `prune` cleans metadata for missing directories and does not remove a live worktree; `repair` reconnects paths after a move. ([[posts/why-git-worktrees-matter-coding-agents]])
- Worktree-specific configuration exists but must be enabled explicitly. ([[posts/why-git-worktrees-matter-coding-agents]])
- A second clone has its own refs, index, config, and remote-tracking state but is another repository to fetch, maintain, and delete; local clone optimizations reduce copying but not drift. ([[posts/why-git-worktrees-matter-coding-agents]])
- A branch is a movable ref naming a line of development, and a worktree is another checked-out view of the same repository; "neither creates another machine." ([[posts/coding-agent-execution-boundaries]])
- A linked worktree's top-level `.git` is usually a file pointing to the common Git directory, often through an absolute host path that may not exist inside a container. ([[posts/coding-agent-execution-boundaries]])
- `git worktree remove` normally refuses tracked changes or untracked files without force, but ignored files do not make a worktree dirty and can be deleted; run removal from outside the linked worktree. ([[posts/coding-agent-execution-boundaries]])
- If a sandboxed install script modifies an ignored `node_modules`, Git may show a clean source diff even though executable code changed. ([[posts/how-codex-sandboxes-local-commands]])

## Version-specific claims

- `git worktree` shipped experimentally in Git 2.5, July 2015, replacing the contributed `git-new-workdir` script's symbolic-link approach; it first appeared as `git checkout --to`. ([[posts/why-git-worktrees-matter-coding-agents]])
- `git switch` arrived with Git 2.23 in 2019. ([[posts/why-git-worktrees-matter-coding-agents]])
- The current `git worktree` documentation, as the post read it, describes multiple checkout support as experimental and submodule support as incomplete. ([[posts/why-git-worktrees-matter-coding-agents]])

> Maintainer note: the post does not give the Git version whose documentation it read; "current" means around its August 2026 date.

## Related

- [[concepts/worktree-isolation]]
- [[concepts/isolation-boundaries]]
- [[sources/git-worktree-docs]]
- [[sources/git-2-5-release-notes]]
- [[sources/git-2-23-release-notes]]
- [[sources/git-clone-docs]]
- [[sources/git-glossary]]
- [[sources/git-repository-layout-docs]]
- [[sources/git-rev-news-edition-5]]
- [[sources/haggerty-git-2-5-worktrees]]
- [[posts/why-git-worktrees-matter-coding-agents]]
- [[concepts/task-environment-lifecycle]]
- [[sources/git-status-docs]]
- [[posts/coding-agent-execution-boundaries]]
- [[posts/how-codex-sandboxes-local-commands]]
