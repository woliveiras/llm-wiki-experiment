A post arguing that a Git worktree is only one layer of a coding agent's execution boundary. The right isolation depends on what the task executes, which state it shares, and what authority it holds.

## Claim

Once a coding agent can install packages, start servers, run migrations, or use inherited credentials, a separate checkout no longer contains its effects. The post proposes separate source, execution, machine, service, authority, and verification boundaries, and a rule for choosing the smallest set that covers each risk. Isolation reduces interference between tasks, but it does not replace integrated verification. ([[posts/coding-agent-execution-boundaries]])

## Key points

- A linked worktree separates checked-out files, `HEAD`, the index, untracked files, and the task diff. It shares the object database, most refs, host processes, ports, package stores, databases, and cloud accounts. ([[posts/coding-agent-execution-boundaries]])
- Each command in a typical development loop crosses a different boundary: `pnpm install` reaches the registry and hooks, `pnpm dev` binds ports, `docker compose up` reaches the daemon, and `pnpm db:migrate` changes a database. ([[posts/coding-agent-execution-boundaries]], [[tools/pnpm]], [[tools/docker]])
- "Safe" is defined as four narrower goals: coordination, containment, authority control, and recovery with evidence. The threat model decides the controls. ([[concepts/coordination-versus-containment]])
- The post's layered model has six parts: branch, worktree, configured container or host sandbox, per-task VM or microVM, task-specific service resources, and scoped credentials with approvals. Verification and review sit beside them. Each layer has a stated limit. ([[concepts/isolation-boundaries]], [[concepts/task-service-resources]])
- The post prefers "task-specific service resources" to "service namespaces," because Linux namespaces are a different kernel concept. ([[concepts/task-service-resources]])
- Local patterns run from the current checkout to a worktree, a worktree with a task container, a stateful worktree with task-specific services, a local VM or microVM, and a remote sandbox. ([[posts/coding-agent-execution-boundaries]])
- A bind-mounted worktree gives immediate host diffs, but a linked worktree's `.git` file points to a host path that a container may not see. In that case, `git status` and `git commit` can fail inside the container while builds pass. The post prefers keeping Git on the host for cooperative work, and cloning inside the environment when the repository is part of the threat model. ([[tools/git]], [[tools/docker]])
- Several common settings collapse the boundary: the Docker socket (see [[concepts/control-plane-access]]), `--privileged`, host networking, host or home-directory mounts, and forwarded SSH agents or credential helpers (see [[concepts/ambient-authority]]). ([[tools/docker]])
- Linux containers share the host Linux kernel. Docker Desktop on macOS runs them in one shared Linux VM. Windows process-isolated containers share the host kernel, while Hyper-V-isolated containers each get a VM. Per-task VMs and microVMs are a different architecture from both. ([[posts/coding-agent-execution-boundaries]], [[tools/firecracker]])
- Compose project names group resources and help cleanup. They do not isolate external services, fixed container names, global network or volume names, hard-coded ports, shared mounts, credentials, or the Docker daemon. ([[concepts/task-service-resources]])
- Permission and sandbox are separate. Permission decides whether an operation needs consent. A sandbox limits what a process can do. ([[concepts/permission-versus-sandbox]])
- As of a check on August 15, 2026, the post found that coding-agent products use different execution models. Codex local tasks run under OS sandbox controls, and Codex cloud runs in an OpenAI-managed container. Claude Code runs locally with optional sandboxing and offers a research-preview VM on the web. Cursor's cloud agent uses a Firecracker microVM. GitHub Copilot's CLI runs on the host unless a sandbox is enabled. ([[tools/codex]], [[tools/claude-code]], [[tools/cursor]], [[tools/github-copilot]])
- Stronger isolation costs startup time, memory, image management, disk, debugging, and IDE integration. Shared writable caches reduce warm-start time but enlarge the trust boundary. ([[posts/coding-agent-execution-boundaries]])
- Separate tasks can each pass their own tests and still conflict through the same API, migrations, or combined resource use. A set of green environments is evidence about the tasks, not about the combined system. ([[posts/coding-agent-execution-boundaries]])
- The post proposes an `AGENTS.md` rule: select the smallest boundary that covers every triggered risk, and stop if the required boundary is unavailable. It notes that the rule does not enforce anything, since the harness or runtime must provision the boundary. ([[posts/coding-agent-execution-boundaries]], [[concepts/harness-engineering]])

## Concepts and tools

- [[concepts/isolation-boundaries]]
- [[concepts/safe-execution]]
- [[concepts/coordination-versus-containment]]
- [[concepts/permission-versus-sandbox]]
- [[concepts/control-plane-access]]
- [[concepts/task-service-resources]]
- [[concepts/ambient-authority]]
- [[concepts/harness-engineering]]
- [[tools/git]]
- [[tools/docker]]
- [[tools/firecracker]]
- [[tools/pnpm]]
- [[tools/codex]]
- [[tools/claude-code]]
- [[tools/cursor]]
- [[tools/github-copilot]]

## External sources cited

Git:
- [[sources/git-worktree-docs]]
- [[sources/git-status-docs]]
- [[sources/git-glossary]]

OCI and Linux isolation mechanisms:
- [[sources/oci-runtime-spec-config]]
- [[sources/oci-runtime-spec-linux-config]]
- [[sources/linux-namespaces-manual]]
- [[sources/linux-capabilities-manual]]
- [[sources/linux-cgroups-v2]]

Docker, Compose, and Dev Containers:
- [[sources/docker-engine-security]]
- [[sources/docker-run-containers]]
- [[sources/docker-container-run-cli]]
- [[sources/docker-bind-mounts]]
- [[sources/docker-volumes]]
- [[sources/docker-port-publishing]]
- [[sources/docker-host-network]]
- [[sources/docker-rootless]]
- [[sources/docker-userns-remap]]
- [[sources/docker-resource-constraints]]
- [[sources/docker-build-secrets]]
- [[sources/postgres-docker-image-pgdata]]
- [[sources/compose-project-names]]
- [[sources/compose-networking]]
- [[sources/compose-network-reference]]
- [[sources/compose-volume-reference]]
- [[sources/compose-service-reference]]
- [[sources/compose-ps]]
- [[sources/compose-down]]
- [[sources/devcontainers-spec]]
- [[sources/vscode-devcontainers-containers]]
- [[sources/vscode-nonroot-devcontainers]]
- [[sources/vscode-sharing-git-credentials]]

Platform and virtualization boundaries:
- [[sources/docker-desktop-networking]]
- [[sources/docker-desktop-vmm-macos]]
- [[sources/docker-desktop-wsl2]]
- [[sources/docker-desktop-linux]]
- [[sources/microsoft-windows-hyperv-containers]]
- [[sources/microsoft-windows-container-security]]
- [[sources/microsoft-containers-vs-vms]]
- [[sources/firecracker-design]]
- [[sources/firecracker-prod-host-setup]]

Package and credential boundaries:
- [[sources/pnpm-supply-chain-security]]
- [[sources/pnpm-build-settings]]
- [[sources/pnpm-git-worktrees]]
- [[sources/github-ssh-agent-forwarding]]

Coding-agent execution models:
- [[sources/openai-codex-sandboxing]]
- [[sources/openai-agent-approvals-security]]
- [[sources/openai-codex-cloud-environments]]
- [[sources/claude-code-sandboxing-docs]]
- [[sources/claude-code-permissions-docs]]
- [[sources/claude-code-devcontainer-docs]]
- [[sources/claude-code-on-the-web-docs]]
- [[sources/cursor-run-modes-docs]]
- [[sources/cursor-cloud-agent-security]]
- [[sources/github-copilot-cloud-and-local-sandboxes]]
- [[sources/github-copilot-cloud-agent]]
- [[sources/github-copilot-cloud-agent-risks]]
- [[sources/github-copilot-cloud-agent-firewall]]
- [[sources/vscode-agent-approvals]]

## Related posts

- [[posts/why-git-worktrees-matter-coding-agents]]. The previous post in this series. It established that a worktree isolates source state, not processes or services. This post builds the wider model from that boundary.
- [[posts/how-to-build-a-reliable-coding-agent-harness]]. Treats isolation as one component of the harness. This post makes the same point with more detail on the execution layer.
- [[posts/hype-check-on-loop-engineering]]. Lists isolated worktrees as a safe-execution control. This post narrows that view.
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]. Discusses ephemeral containers or microVMs with limited egress and credentials. This post gives the layer-by-layer reasoning behind those controls.
- [[posts/how-codex-sandboxes-local-commands]]. Goes one level down on Codex's local sandbox: the permission profile, approval policy, and platform backend that bound one command. It covers the Codex row of this post's product table in more detail.
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]. Follows one file read through a host sandbox, a container, gVisor, and a microVM. It explains the kernel differences behind the layer model in this post.

> Maintainer note: The post's frontmatter pubDate is 2026-08-15, and its product checks are dated August 15, 2026. The two dates agree. The wiki records both as the post states them.
- [[posts/running-a-bot-without-access-to-personal-files]]. Applies the same loopback, mount, and credential checks to one CSV task in a Lima VM running OpenBot. It is a worked example of the layers this post describes.

> Maintainer note: The post links to `/posts/how-experienced-developers-actually-use-ai-agents-in-their-daily-work/` and `/posts/code-review-in-the-ai-era-we-need-to-change/`. Neither is in the wiki or ingested. It also links a chapter of the author's book on security and governance, which is not an external source and has no page here.

> Maintainer note: The product table, the Docker behavior, and the pnpm behavior are the post's reading of current documentation. None was checked here, since the web was not fetched. Vendor behavior may change.

> Maintainer note: The post calls its layered model "an engineering synthesis, not a standardized stack." The wiki treats it the same way, in [[concepts/isolation-boundaries]].

> Maintainer note: The post does not say whether a worktree-managed Codex chat runs under the local sandbox its table describes. Both [[tools/codex]] and this post leave that open.
