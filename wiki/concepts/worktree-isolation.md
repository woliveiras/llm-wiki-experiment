Worktree isolation means running each agent loop in its own branch or Git worktree.

## Definition

An isolated workspace per loop keeps its changes reviewable, discardable, and separate from human work. ([[posts/hype-check-on-loop-engineering]])

## What the blog says

- Worktrees are the first practical safety boundary for loops. ([[posts/hype-check-on-loop-engineering]])
- Parallel agent work without isolated workspaces leads to merge conflicts, hidden state, and hard-to-debug behavior. ([[posts/hype-check-on-loop-engineering]])
- Worktrees are listed among the practices loop engineering grew out of. ([[posts/hype-check-on-loop-engineering]])

## Tensions and open questions

> Maintainer note: worktrees isolate changes, not execution. The post treats them as a boundary separate from [[concepts/process-sandbox]], which handles filesystem and network access.

## Related

- [[concepts/process-sandbox]]
- [[concepts/least-privilege-credentials]]
