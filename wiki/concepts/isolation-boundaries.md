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
- The execution-boundaries post refines the model into six boundaries: source (branch and worktree), execution (configured container or host sandbox), machine and kernel (VM or microVM when justified), service-resource (task database, queue, bucket, or prefix), authority (scoped credentials and approvals), and verification (logs, diff, tests, review). ([[posts/coding-agent-execution-boundaries]])
- Each layer has a limit: a configured container gives no new kernel in the conventional Linux model; a per-task VM is not perfect containment; task services fail if credentials reach every environment; credentials and approvals do not make commands correct; review does not prove independently passing tasks compose. ([[posts/coding-agent-execution-boundaries]])
- The model is "an engineering synthesis, not a standardized stack"; its purpose is to find which boundary is missing or deliberately reopened. ([[posts/coding-agent-execution-boundaries]])
- Decision matrix: short supervised edit, current checkout; asynchronous source change, worktree; conflicting dependencies or processes, worktree plus task container; stateful tests or migrations, add task-specific services; unfamiliar or hostile code, task VM, microVM, or remote sandbox; sensitive external systems, add scoped credentials and approval gates. ([[posts/coding-agent-execution-boundaries]])
- When several risks apply, use the strongest boundary; if the required boundary is unavailable, stop and report instead of silently continuing. ([[posts/coding-agent-execution-boundaries]])
- The isolation post compares the execution and machine layers by which kernel receives a call and which host resources stay exposed; every resource should be allowed, mounted, copied, or denied on purpose. See [[concepts/system-call-mediation]]. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- For a personal-laptop task, the laptop-agent post compares separate OS user, process sandbox, container, and dedicated VM or microVM, and adds browser sessions, credentials, and the model provider as boundaries that must also match the task. See [[concepts/model-provider-data-flow]]. ([[posts/running-a-bot-without-access-to-personal-files]])
- Isolation is "a continuing access decision": smallest permission set, shortest run time, review what can cross before it does. ([[posts/running-a-bot-without-access-to-personal-files]])

## Tensions and open questions

> Maintainer note: the worktree post's layered model is a finer version of the hype check's three boundaries. It adds dedicated service resources (databases, ports, queues) as a layer the hype check does not name, and splits the branch from the worktree.

> Maintainer note: the execution-boundaries post refines the worktree post's five-row table (branch, worktree, container, VM or remote sandbox, dedicated service resources). It merges branch and worktree into one source boundary, recasts the container as a configured execution boundary, renames the service layer [[concepts/task-specific-service-resources]], and promotes authority (credentials and approvals) and verification to boundaries of their own; the worktree post mentioned permissions and review only in prose. The three posts form a progression: three boundaries (hype check), five layers (worktree post), six boundaries (execution-boundaries post).

> Maintainer note: the execution-boundaries post's six boundaries do not include the model provider; the laptop-agent post treats it as one.

## Related

- [[concepts/worktree-isolation]]
- [[concepts/process-sandbox]]
- [[concepts/least-privilege-credentials]]
- [[concepts/parallel-agents]]
- [[tools/git]]
- [[posts/why-git-worktrees-matter-coding-agents]]
- [[posts/hype-check-on-loop-engineering]]
- [[concepts/container-boundary]]
- [[concepts/boundary-collapse]]
- [[concepts/task-specific-service-resources]]
- [[concepts/coordination-vs-containment]]
- [[concepts/approval-policy]]
- [[concepts/task-environment-lifecycle]]
- [[posts/coding-agent-execution-boundaries]]
- [[concepts/process-boundary-inheritance]]
- [[posts/how-codex-sandboxes-local-commands]]
- [[concepts/virtual-machine-boundary]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
- [[concepts/model-provider-data-flow]]
- [[posts/running-a-bot-without-access-to-personal-files]]
