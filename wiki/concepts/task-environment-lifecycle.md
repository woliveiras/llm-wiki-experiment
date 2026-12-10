The task environment lifecycle covers how an agent's environment is provisioned, observed, verified, retained, and removed, not only how it starts.

## Definition

"Isolation is not only how the environment starts." The execution-boundaries post's lifecycle: select task and base revision, create branch and worktree, provision the execution environment, assign service resources and permissions, execute and observe, collect diff, logs, and tests, review and run an integrated test, decide to merge, retain, or discard, then remove task-owned runtime state and the worktree. ([[posts/coding-agent-execution-boundaries]])

## What the blog says

- Inspect the exact Compose project (`ps --all`, `logs`) before removing anything. `down` removes containers and ordinary networks but keeps named volumes; `down --volumes` removes them after you verify they are task-owned. External networks and volumes are not removed. ([[posts/coding-agent-execution-boundaries]])
- The branch remains after its worktree is removed. ([[posts/coding-agent-execution-boundaries]])
- Inventory source before removal with `git status --short --untracked-files=all` and `--ignored`; ignored files do not make a worktree dirty for removal, so they can be deleted without `--force`. ([[posts/coding-agent-execution-boundaries]])
- `--rm` optimizes cleanup but prevents post-mortem inspection; for selected failures, omit it, capture logs and state, then remove explicitly. ([[posts/coding-agent-execution-boundaries]])
- Retain selected failed environments with an owner and expiration time. "Ephemeral" without a retention policy "often becomes 'mysteriously still on disk.'" ([[posts/coding-agent-execution-boundaries]])
- The `AGENTS.md` policy says to remove only resources proven to belong to the task. ([[posts/coding-agent-execution-boundaries]])
- The worktree post gives a similar worktree lifecycle (base revision through removal) and records task identifier, base commit, path, owner, checks, and cleanup status per worktree. ([[posts/why-git-worktrees-matter-coding-agents]])

## Tensions and open questions

> Maintainer note: the execution-boundaries post extends the worktree post's lifecycle with service resources, permissions, logs, and retention of failed runtime state. Whether failed environments are worth retaining is labeled an engineering interpretation, not a documented fact.

## Related

- [[concepts/worktree-isolation]]
- [[concepts/task-specific-service-resources]]
- [[concepts/trajectory-observability]]
- [[concepts/agent-harness]]
- [[tools/docker-compose]]
- [[tools/git]]
- [[sources/docker-compose-down]]
- [[sources/git-status-docs]]
- [[posts/coding-agent-execution-boundaries]]
- [[posts/why-git-worktrees-matter-coding-agents]]
