Isolation boundaries are the separate layers (branch, worktree, container or VM, dedicated service resources) that each separate one kind of shared state, and none covers the others.

## Definition

The layers that separate concurrent agent work, each controlling a different resource: a movable ref, a checked-out directory and index, an execution environment, or an external service's state. Choosing one layer does not provide the others. ([[posts/why-git-worktrees-matter-coding-agents]])

## What the blog says

- A branch gives work a separate movable ref for commits and integration. It is not a separate directory, index, process space, runtime, or security boundary. ([[posts/why-git-worktrees-matter-coding-agents]])
- A worktree gives separate checked-out files, `HEAD`, index, and untracked files in one directory. It shares the object database, normal refs, hooks, processes, ports, databases, credentials, and network. ([[posts/why-git-worktrees-matter-coding-agents]])
- A container gives configurable filesystem, process, dependency, user, and network boundaries. It does not separate Git tasks automatically, and broad mounted secrets or privileges weaken it. ([[posts/why-git-worktrees-matter-coding-agents]])
- A VM or remote sandbox gives a stronger machine or runtime boundary. It does not provide correctness, review, or isolation from services the agent can still reach. ([[posts/why-git-worktrees-matter-coding-agents]])
- Dedicated service resources, such as a database schema, queue namespace, object-storage prefix, port, or test account, separate mutable external state. They do not manage the source checkout or Git history. ([[posts/why-git-worktrees-matter-coding-agents]])
- A worktree is source-state isolation, not a security sandbox. An agent in a worktree may still read other files, environment variables, shared ports, a Docker daemon, a shared database, or production services. ([[posts/why-git-worktrees-matter-coding-agents]])
- Independent execution may need several layers together: a task branch, a worktree, a container or VM, an isolated database or schema, unique ports and service namespaces, and scoped credentials with a network policy. ([[posts/why-git-worktrees-matter-coding-agents]])
- The post calls the shorthand "branch → history, worktree → directory, container → execution" useful but imprecise. ([[posts/why-git-worktrees-matter-coding-agents]])
- Production access is an authority problem, not a Git-layout problem. ([[posts/why-git-worktrees-matter-coding-agents]])
- The later post [[posts/coding-agent-execution-boundaries]] adds a six-part model: source, execution, machine, service, authority, and verification. Each part has a distinct limit, and the post calls the model "an engineering synthesis." ([[posts/coding-agent-execution-boundaries]])
- Process isolation does not separate mutable application state. A per-task container is not enough when a migration changes a shared database. The post's answer is task-specific service resources, such as a database or queue named for the task. ([[posts/coding-agent-execution-boundaries]], [[concepts/task-service-resources]])
- A worktree isolates source, but a container with the Docker socket, a host home mount, or forwarded SSH agent still reaches the host. The post treats these as separate boundaries that each need their own control. ([[posts/coding-agent-execution-boundaries]], [[concepts/control-plane-access]], [[concepts/ambient-authority]])
- For a Codex local command, the OS sandbox applies to the launched process and its descendants. Editors, terminals, long-running services, and local MCP servers sit outside that boundary. ([[posts/how-codex-sandboxes-local-commands]], [[concepts/process-scoped-sandbox]])
- A process sandbox, a Linux container, gVisor, and a microVM place the boundary at different kernels: the host kernel, a namespaced view of it, a userspace kernel, or a guest kernel. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]], [[concepts/kernel-boundary]])
- A separate OS user keeps private documents out through file permissions, but shared directories and reachable services remain. Signing into the same accounts brings their permissions back. ([[posts/running-a-bot-without-access-to-personal-files]])
- A Lima guest in plain mode, with no shared mounts, no forwarded SSH agent, and host loopback disabled, is checked with a marker file served from the Mac's loopback interface. The guest should fail to fetch it. ([[posts/running-a-bot-without-access-to-personal-files]], [[tools/lima]])
- In the default user-mode network, host services can be reached through a host name the hypervisor provides. The post says a local API that trusts loopback traffic could receive guest requests. ([[posts/running-a-bot-without-access-to-personal-files]], [[sources/lima-user-mode-network-docs]])

## Tensions and open questions

> Maintainer note: The hype-check post lists "isolated worktrees" as a safe-execution control ([[posts/hype-check-on-loop-engineering]]). This post says a worktree is not a sandbox. Both views are kept, and [[concepts/safe-execution]] carries both.

> Maintainer note: The post gives examples of when to add a container or VM (untrusted commands, dependency conflicts, OS requirements, process or network boundaries). It does not give a rule for choosing among layers, and the rule it gives for when to reduce parallelism is its own judgment.

> Maintainer note: The post does not measure the cost of extra layers, such as disk, setup time, or maintenance. The only cost figures it gives are qualitative.

> Maintainer note: The post's marker test covers loopback and the `host.lima.internal` name only. It says a service on the Mac's LAN address may still be reachable, and that Lima's loopback setting leaves LAN and VPN routes open where the network allows them. The post does not test those routes.

## Related

- [[concepts/safe-execution]]
- [[concepts/harness-engineering]]
- [[tools/git]]
- [[tools/codex]]
- [[posts/why-git-worktrees-matter-coding-agents]]
- [[posts/hype-check-on-loop-engineering]]
- [[posts/coding-agent-execution-boundaries]]
- [[concepts/coordination-versus-containment]]
- [[concepts/task-service-resources]]
- [[concepts/process-scoped-sandbox]]
- [[posts/how-codex-sandboxes-local-commands]]
- [[concepts/kernel-boundary]]
- [[concepts/microvm]]
- [[concepts/userspace-kernel]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
- [[posts/running-a-bot-without-access-to-personal-files]]
- [[tools/lima]]
