Isolation boundaries are the separate layers (branch, worktree, container or VM, service resources, permissions) that together give an agent task an independent place to work.

## Definition

The worktree post replaces the shorthand "branch = history isolation, worktree = working-directory isolation, container = execution isolation" with a table of what each boundary gives and does not give. ([[posts/why-git-worktrees-matter-coding-agents]])

| Boundary | Gives | Does not give |
|---|---|---|
| Branch | A separate movable ref for commits and integration | Another directory, index, process space, runtime, or security boundary |
| Worktree | Separate files, `HEAD`, index, directory-local untracked state | Separate objects, refs, hooks, processes, ports, databases, credentials, network |
| Container | Configurable filesystem, process, dependency, user, network boundaries | Git task separation, separate external services, safety with broad mounted secrets |
| VM or remote sandbox | A stronger machine/runtime boundary | Correctness, review, or isolation from services it can still reach |
| Dedicated service resources | Separate database/schema, queue namespace, storage prefix, ports, test account | Source checkout and history management |

([[posts/why-git-worktrees-matter-coding-agents]])

## What the blog says

- "Isolation" overstates a branch: branches share the repository's objects and ref namespace, so a branch is a named line of development, not an isolated history store. ([[posts/why-git-worktrees-matter-coding-agents]])
- Independent execution may need a stack: task branch, worktree, container or VM, isolated database or schema, unique ports and namespaces, scoped credentials and network policy. ([[posts/why-git-worktrees-matter-coding-agents]])
- Each layer has one job: Git integrates history, worktrees separate checkouts, containers or VMs constrain execution, dedicated services separate external state, permissions and review constrain authority. ([[posts/why-git-worktrees-matter-coding-agents]])
- "Production access is an authority problem, not a Git-layout problem." ([[posts/why-git-worktrees-matter-coding-agents]])
- The requirement is an independent place to work; a worktree is one implementation, not the definition of agent isolation. ([[posts/why-git-worktrees-matter-coding-agents]])
- The hype check names three loop safety boundaries: worktrees, filesystem and network sandboxing, and scoped credentials. ([[posts/hype-check-on-loop-engineering]])

## Tensions and open questions

> Maintainer note: the worktree post's layered model is a finer version of the hype check's three boundaries. It adds dedicated service resources (databases, ports, queues) as a layer the hype check does not name, and splits the branch from the worktree.

## Related

- [[concepts/worktree-isolation]]
- [[concepts/process-sandbox]]
- [[concepts/least-privilege-credentials]]
- [[concepts/parallel-agents]]
- [[tools/git]]
- [[posts/why-git-worktrees-matter-coding-agents]]
- [[posts/hype-check-on-loop-engineering]]
