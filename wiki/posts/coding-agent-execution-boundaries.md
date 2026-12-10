A follow-up to the worktree post (2026-08-15) arguing that once an agent executes a project, a safe task environment is a composition of source, execution, machine, service, authority, and verification boundaries, not "run it in Docker."

## Claim

A worktree isolates source state only; installs, servers, containers, migrations, and inherited credentials reach shared state outside it. A container is "a configurable set" of process, filesystem, identity, network, and resource controls, not a fixed security boundary, and broad mounts, the Docker socket, privileged mode, host networking, or forwarded credentials collapse it. The right design is the smallest observable composition of boundaries that matches the task's concurrency, trust, and blast radius. ([[posts/coding-agent-execution-boundaries]])

## Key points

- Each project command crosses a different boundary: `pnpm install` (registry, package store, hooks, credentials), `pnpm dev` (processes, ports, watchers), `docker compose up` (daemon, images, ports, volumes, bind mounts), `pnpm db:migrate` (database, locks), `pnpm test` (CPU, memory, test databases, queues). ([[posts/coding-agent-execution-boundaries]])
- "Give every agent a worktree" is a source-management policy, not an execution architecture: two worktrees can still collide on port `3000`, a database, a writable cache, or one Docker daemon. ([[posts/coding-agent-execution-boundaries]])
- *Safe* is defined against four goals: coordination, containment, authority control, and recovery and evidence. Preventing port collisions is coordination; containing hostile code is adversarial security. See [[concepts/coordination-vs-containment]]. ([[posts/coding-agent-execution-boundaries]])
- Refines the worktree post's layered model into six boundaries: source, execution, machine and kernel, service-resource, authority, and verification. The author calls it "an engineering synthesis, not a standardized stack." See [[concepts/isolation-boundaries]]. ([[posts/coding-agent-execution-boundaries]])
- Uses "task-specific service resources" instead of "service namespaces" because Linux namespaces are a different kernel concept. See [[concepts/task-specific-service-resources]]. ([[posts/coding-agent-execution-boundaries]])
- Six local patterns: current checkout only, worktree only, worktree plus task container, worktree plus container plus task services, local VM or microVM, and remote sandbox. ([[posts/coding-agent-execution-boundaries]])
- Bind-mounting the worktree gives immediate host diffs; cloning inside a task volume or VM avoids writable host source and keeps Git metadata self-contained, at the cost of an export workflow. See [[tools/dev-containers]]. ([[posts/coding-agent-execution-boundaries]])
- A worked `docker run` example mounts only the worktree and publishes `3001:3000`. Docker publishes on all host interfaces by default, sets no CPU, memory, or PID limit, and allows outbound traffic. See [[tools/docker]]. ([[posts/coding-agent-execution-boundaries]])
- A linked worktree's `.git` file usually points to an absolute host path, so `git status` or `git commit` can fail inside a container that sees only `/workspace` while builds and tests work. The author prefers keeping Git on the host for cooperative work, and cloning inside the environment when the repository is part of the threat model. ([[posts/coding-agent-execution-boundaries]])
- Compose project names give task-level names to containers, networks, and declared volumes, but are "a lifecycle and naming boundary, not authorization." See [[tools/docker-compose]]. ([[posts/coding-agent-execution-boundaries]])
- A container is a configured set of OCI and Linux mechanisms (namespaces, capabilities, cgroups, seccomp), and its kernel topology differs on Linux, macOS, and Windows. See [[concepts/container-boundary]]. ([[posts/coding-agent-execution-boundaries]])
- Boundary-collapsing configurations: the Docker socket, `--privileged`, host networking, host and home-directory mounts, and forwarded SSH or cloud credentials. See [[concepts/boundary-collapse]]. ([[posts/coding-agent-execution-boundaries]])
- Controls should answer concrete failure modes: non-root users, dropped capabilities, read-only root filesystems, network restrictions, and resource limits each address something different, and none stops exfiltration if networking and readable secrets stay open. ([[posts/coding-agent-execution-boundaries]])
- "Approval is a decision boundary, not a replacement for sandboxing." Permission decides whether an operation needs consent; a sandbox limits what a process can do. See [[concepts/approval-policy]]. ([[posts/coding-agent-execution-boundaries]])
- A survey of nine product surfaces (checked August 15, 2026) shows "coding agent" does not imply one execution architecture; the documentation supports no security ranking. See [[tools/codex]], [[tools/claude-code]], [[tools/cursor]], [[tools/github-copilot]]. ([[posts/coding-agent-execution-boundaries]])
- Safety and efficiency trade off: warm images, shared writable caches, bind mounts, per-task databases, and per-task VMs each buy speed or isolation at a cost that needs measurement on the real project and host. ([[posts/coding-agent-execution-boundaries]])
- A task environment lifecycle runs from task selection to cleanup of task-owned runtime state and worktree, with inspection before removal and selective retention of failures. See [[concepts/task-environment-lifecycle]]. ([[posts/coding-agent-execution-boundaries]])
- Isolation is one component of the [[concepts/agent-harness]]: Docker may implement part of the execution boundary, while the harness defines task, authority, service, verification, and lifecycle policy. ([[posts/coding-agent-execution-boundaries]])
- Separate environments do not solve integration: individually green environments are "evidence about the tasks," not proof about the combined system. See [[concepts/parallel-agents]]. ([[posts/coding-agent-execution-boundaries]])
- Gives a decision matrix and a copyable `AGENTS.md` policy: pick the smallest boundary covering every triggered risk, use the strongest when several apply, and stop and report if the required boundary is unavailable. The policy can require the decision; the harness or runtime must enforce it. See [[concepts/executable-controls]]. ([[posts/coding-agent-execution-boundaries]])
- The post separates documented facts, engineering interpretations, and claims it does not establish, including that agent adoption caused wider container or VM use. ([[posts/coding-agent-execution-boundaries]])

> Maintainer note: the post says it checked product documentation "on August 15, 2026," the same day as its pubDate, and calls the worktree post (pubDate 2026-08-14) its "previous investigation." The worktree post says it checked documentation on August 16, 2026, which is after this later post's check date. This strengthens the earlier suspicion that the worktree post's check date is a typo or reflects a revision.

## Concepts and tools

- [[concepts/isolation-boundaries]]
- [[concepts/coordination-vs-containment]]
- [[concepts/container-boundary]]
- [[concepts/boundary-collapse]]
- [[concepts/task-specific-service-resources]]
- [[concepts/task-environment-lifecycle]]
- [[concepts/approval-policy]]
- [[concepts/worktree-isolation]]
- [[concepts/process-sandbox]]
- [[concepts/least-privilege-credentials]]
- [[concepts/parallel-agents]]
- [[concepts/agent-harness]]
- [[concepts/executable-controls]]
- [[tools/docker]]
- [[tools/docker-compose]]
- [[tools/dev-containers]]
- [[tools/firecracker]]
- [[tools/pnpm]]
- [[tools/git]]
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

- [[sources/oci-runtime-spec]]
- [[sources/oci-runtime-spec-linux]]
- [[sources/linux-namespaces-manual]]
- [[sources/linux-capabilities-manual]]
- [[sources/linux-cgroup-v2-docs]]

Docker, Compose, and Dev Containers:

- [[sources/docker-engine-security]]
- [[sources/docker-running-containers]]
- [[sources/docker-container-run-reference]]
- [[sources/docker-bind-mounts]]
- [[sources/docker-volumes]]
- [[sources/docker-port-publishing]]
- [[sources/docker-host-network-driver]]
- [[sources/docker-rootless-mode]]
- [[sources/docker-userns-remap]]
- [[sources/docker-resource-constraints]]
- [[sources/docker-build-secrets]]
- [[sources/postgres-docker-image-pgdata]]
- [[sources/docker-compose-project-names]]
- [[sources/docker-compose-networking]]
- [[sources/docker-compose-network-reference]]
- [[sources/docker-compose-volume-reference]]
- [[sources/docker-compose-service-reference]]
- [[sources/docker-compose-ps]]
- [[sources/docker-compose-down]]
- [[sources/dev-containers-spec]]
- [[sources/vscode-devcontainers]]
- [[sources/vscode-devcontainer-nonroot-user]]
- [[sources/vscode-devcontainer-git-credentials]]

Platform and virtualization boundaries:

- [[sources/docker-desktop-networking]]
- [[sources/docker-desktop-vmm-macos]]
- [[sources/docker-desktop-wsl2]]
- [[sources/docker-desktop-linux]]
- [[sources/microsoft-windows-container-isolation-modes]]
- [[sources/microsoft-windows-container-security]]
- [[sources/microsoft-containers-vs-vms]]
- [[sources/firecracker-design]]
- [[sources/firecracker-prod-host-setup]]

Package and credential boundaries:

- [[sources/pnpm-supply-chain-security]]
- [[sources/pnpm-build-settings]]
- [[sources/pnpm-git-worktrees]]
- [[sources/github-ssh-agent-forwarding]]

Coding-agent execution models (checked August 15, 2026):

- [[sources/openai-codex-sandbox]]
- [[sources/openai-agent-approvals-security]]
- [[sources/openai-codex-cloud-environments]]
- [[sources/claude-code-sandboxing-docs]]
- [[sources/claude-code-permissions]]
- [[sources/claude-code-devcontainer]]
- [[sources/claude-code-on-the-web]]
- [[sources/cursor-agent-run-modes]]
- [[sources/cursor-cloud-agent-security]]
- [[sources/github-copilot-cloud-local-sandboxes]]
- [[sources/github-copilot-cloud-agent]]
- [[sources/github-copilot-cloud-agent-risks]]
- [[sources/github-copilot-cloud-agent-firewall]]
- [[sources/vscode-agent-approvals]]

> Maintainer note: most of the 58 references appear only under topic headings in References. Fifteen are linked next to a claim; the other source pages carry inferred mappings, flagged on each page.

## Related posts

- [[posts/why-git-worktrees-matter-coding-agents]] — linked in the opening as the author's "previous investigation"; this post starts from its boundary sentence and refines its layered model. ([[posts/coding-agent-execution-boundaries]])
- [[posts/how-to-build-a-reliable-coding-agent-harness]] — linked as the earlier description of the coding-agent harness; this post places isolation inside that harness. ([[posts/coding-agent-execution-boundaries]])
- [[posts/hype-check-on-loop-engineering]] — names worktrees, sandboxing, and scoped credentials as loop safety boundaries; this post splits them further. (maintainer link; neither post links the other)
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]] — recommends ephemeral containers or microVMs for autonomous agents; this post explains which configurations keep that boundary meaningful. (maintainer link; neither post links the other)
- Not ingested: how-experienced-developers-actually-use-ai-agents-in-their-daily-work (the steering and review loop behind the "current checkout only" pattern); code-review-in-the-ai-era-we-need-to-change (comprehension burden at integration); the Hands-on Coding Assistants chapter ai-first-security-and-governance (proportional security). ([[posts/coding-agent-execution-boundaries]])
- [[posts/automating-weekly-sentry-triage-github-actions-copilot]] — applies approval, scoped credentials, and untrusted-input controls to a weekly Sentry-to-Copilot pipeline. (maintainer link; neither post links the other)
- [[posts/human-approval-agent-workflows-evidence]] — separates permission policy from escalation and splits responsibility into execution, authority, and accountability. (maintainer link; neither post links the other)
- [[posts/how-codex-sandboxes-local-commands]] — explains the Codex local sandbox this post summarizes: permission profiles, approval policy, and per-OS backends, plus processes outside the boundary. (maintainer link; neither post links the other)
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]] — opens by linking this post and reuses its Docker `/workspace` example to trace system calls through sandboxes, containers, gVisor, and VMs. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- [[posts/running-a-bot-without-access-to-personal-files]] — a later laptop tutorial that disables forwarded SSH agents, host mounts, and host routes in a Lima VM, and adds browser sessions and the model provider as boundaries. (maintainer link; neither post links the other)
- [[posts/software-factory-with-github-actions]] — keeps the agent in a read-only sandbox and gives write credentials only to a separate publish job. (maintainer link; neither post links the other)
- [[posts/how-much-autonomy-should-an-ai-agent-have]] — a later post that uses "authority" in the same credential sense and separates it from autonomy. (maintainer link; neither post links the other)
