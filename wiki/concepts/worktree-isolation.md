Worktree isolation means giving each agent task its own Git working tree, so its file edits stay separate from human work and other agents.

## Definition

An isolated workspace per loop keeps its changes reviewable, discardable, and separate from human work; the hype check describes it as running each loop in "its own branch or Git worktree." ([[posts/hype-check-on-loop-engineering]])

A worktree gives a task separate checked-out files, `HEAD`, index, and directory-local untracked state while sharing the object database, normal refs, config, hooks, and stash with the common repository. It is "source-state isolation," not a security sandbox. ([[posts/why-git-worktrees-matter-coding-agents]])

## What the blog says

- Worktrees are the first practical safety boundary for loops. ([[posts/hype-check-on-loop-engineering]])
- Parallel agent work without isolated workspaces leads to merge conflicts, hidden state, and hard-to-debug behavior. ([[posts/hype-check-on-loop-engineering]])
- Worktrees are listed among the practices loop engineering grew out of. ([[posts/hype-check-on-loop-engineering]])
- A branch alone does not isolate files: switching branches in the current checkout leaves unstaged edits shared with the agent. ([[posts/why-git-worktrees-matter-coding-agents]])
- For one serial worker a worktree is a context-switching convenience; for concurrent mutable workers it can be a task ownership boundary. ([[posts/why-git-worktrees-matter-coding-agents]])
- Worktrees stop concurrent workers from overwriting the same local files but do not make their changes compatible; integration still needs ordering, conflict resolution, combined checks, and review. ([[posts/why-git-worktrees-matter-coding-agents]])
- A worktree does not stop an agent from reading other files, seeing environment variables, binding shared ports, using the Docker daemon, changing a shared database, or reaching production. ([[posts/why-git-worktrees-matter-coding-agents]])
- Leaks: per-checkout dependency disk use, missing ignored files (`.env`, certificates), shared ports and services, shared config/hooks/stash, IDE and script assumptions, incomplete submodule support, and cleanup of stale metadata. ([[posts/why-git-worktrees-matter-coding-agents]])
- A worktree is one isolation strategy; cloud agents often use clones or checkouts inside containers, VMs, or ephemeral CI environments instead. See [[concepts/isolation-boundaries]]. ([[posts/why-git-worktrees-matter-coding-agents]])
- Inside a harness, the worktree lifecycle runs: choose base revision, create branch or detached worktree, provision, run with scoped permissions, verify, review the diff, integrate or discard, remove. ([[posts/why-git-worktrees-matter-coding-agents]])
- The author also records task identifier, base commit, path, branch or detached commit, owner, required checks, and cleanup status per agent worktree. ([[posts/why-git-worktrees-matter-coding-agents]])
- A worktree is "a coordination and inspectability mechanism, not an access-control boundary": a process that can read other host paths can still reach the primary checkout, the common Git directory, `~/.ssh`, or cloud CLI configuration. ([[posts/coding-agent-execution-boundaries]])
- "Give every agent a worktree" is a source-management policy, not a complete execution architecture; two worktrees can still collide on ports, databases, caches, or the Docker daemon. ([[posts/coding-agent-execution-boundaries]])
- When a worktree is bind-mounted into a container, its `.git` file may point to a host path that does not exist inside, so Git commands can fail; the author keeps Git on the host for cooperative work. ([[posts/coding-agent-execution-boundaries]])
- Ignored files do not make a worktree dirty for `git worktree remove`, so inventory them with `git status --ignored` first. ([[posts/coding-agent-execution-boundaries]])

## Tensions and open questions

> Maintainer note: worktrees isolate changes, not execution. The hype check treats them as a boundary separate from [[concepts/process-sandbox]], which handles filesystem and network access.

> Maintainer note: the two posts differ in emphasis. [[posts/hype-check-on-loop-engineering]] calls worktrees a "safety boundary" and pairs branch with worktree as alternatives. [[posts/why-git-worktrees-matter-coding-agents]] says a branch gives no separate directory and a worktree is "not a security sandbox." They are compatible if "safety" in the hype check means safety of the human's working files, but the later post is more precise. Neither post links the other.

> Maintainer note: the worktree post says it found no credible data that worktree use has increased; its claim is about relevance, not adoption.

## Related

- [[concepts/isolation-boundaries]]
- [[concepts/parallel-agents]]
- [[concepts/process-sandbox]]
- [[concepts/least-privilege-credentials]]
- [[concepts/agent-harness]]
- [[tools/git]]
- [[tools/codex]]
- [[tools/claude-code]]
- [[tools/cursor]]
- [[tools/github-copilot]]
- [[sources/git-worktree-docs]]
- [[sources/openai-codex-git-worktrees]]
- [[posts/hype-check-on-loop-engineering]]
- [[posts/why-git-worktrees-matter-coding-agents]]
- [[concepts/coordination-vs-containment]]
- [[concepts/task-environment-lifecycle]]
- [[posts/coding-agent-execution-boundaries]]
