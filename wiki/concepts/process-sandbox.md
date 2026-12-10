A process sandbox restricts what an agent's commands can reach on the filesystem and the network.

## Definition

OS-level restriction of a coding agent's shell, so a misled or compromised process cannot freely delete files, read secrets, install packages, or send data out. ([[posts/hype-check-on-loop-engineering]])

## What the blog says

- Sandboxing is the second safety boundary for loops, after worktrees. An agent with shell access can do roughly what you can do from a terminal. ([[posts/hype-check-on-loop-engineering]])
- Filesystem isolation without network isolation is incomplete because data can still leave. Network isolation without filesystem isolation is incomplete because local secrets can still be read. ([[posts/hype-check-on-loop-engineering]])
- Agent autonomy should expand only after the environment is constrained. ([[posts/hype-check-on-loop-engineering]])
- In an internal platform, autonomous agents should run in ephemeral containers or microVMs that constrain network egress, secrets, filesystem mounts, compute budgets, lifetime, and repository tokens; running them on a laptop or shared CI runner expands the blast radius. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- "Self-hosting does not neutralize excessive authority": sandboxes, scoped credentials, egress policy, human approval for irreversible actions, and audit trails remain necessary. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- A Git worktree is "not a security sandbox": it separates checked-out files but not processes, ports, databases, credentials, or network. Containers give configurable filesystem, process, dependency, user, and network boundaries; VMs or remote sandboxes give a stronger machine boundary. See [[concepts/isolation-boundaries]]. ([[posts/why-git-worktrees-matter-coding-agents]])
- Add a container, VM, or remote sandbox for untrusted commands, dependency conflicts, OS requirements, or process and network boundaries. A container is not safe if mounted secrets and privileges are broad. ([[posts/why-git-worktrees-matter-coding-agents]])
- The execution-boundaries post separates a host OS sandbox or configured container (execution boundary) from a VM or microVM (machine and kernel boundary). A local OS sandbox is not a container or VM. ([[posts/coding-agent-execution-boundaries]])
- Product sandboxes vary: Codex local uses platform-specific OS sandbox controls by default; Claude Code offers optional OS sandboxing for Bash, unsupported on native Windows, and by default warns and runs unsandboxed if startup fails unless `sandbox.failIfUnavailable` is set; Cursor's local sandbox is optional; VS Code's terminal sandbox and Copilot CLI's local sandbox are off-by-default previews. ([[posts/coding-agent-execution-boundaries]])
- Copilot CLI's local sandbox, when enabled, leaves network and Git/GitHub credentials available by default. ([[posts/coding-agent-execution-boundaries]])
- A sandbox limits what a process can do; a permission decides whether it needs consent. See [[concepts/approval-policy]]. ([[posts/coding-agent-execution-boundaries]])
- Network restrictions need exceptions for registries, source hosts, and model APIs; DNS, proxies, control sockets, and tool integrations may sit outside a simple allowlist. ([[posts/coding-agent-execution-boundaries]])
- The Codex post describes a host process sandbox: the command keeps the host OS, which applies filesystem and network policy to the process and its descendants. Codex uses Seatbelt on macOS, Bubblewrap on Linux, and is moving to Microsoft eXecution Container on compatible Windows devices. See [[tools/seatbelt]], [[tools/bubblewrap]], [[tools/microsoft-execution-container]]. ([[posts/how-codex-sandboxes-local-commands]])
- What a Codex sandbox permits comes from a [[concepts/permission-profile]]; the default `:workspace` profile restricts writes and network but may still allow reads the host account can make. ([[posts/how-codex-sandboxes-local-commands]])
- A process can be isolated from a directory yet still reach a database or send a request, or be cut off from the network while keeping local file access; network is a separate decision. ([[posts/how-codex-sandboxes-local-commands]])
- The sandbox is attached to the launched process, not the repository: editors, terminals, long-running services, and local MCP servers sit outside it, and repository state can carry effects to them. See [[concepts/process-boundary-inheritance]]. ([[posts/how-codex-sandboxes-local-commands]])
- A host sandbox is "a set of rules attached to a process": it does not move the process to another machine or replace its OS, keeps the host shell, compilers, and SDKs available, can allow reads outside the project while limiting writes, and creates no second kernel or fresh copy of the host. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- Denied operations fail while the process keeps running on the host; the policy can also apply to subprocesses. A container or microVM reverses the model: the environment brings its own tools, and the host exposes only what the setup needs. See [[concepts/system-call-mediation]]. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- A process sandbox can restrict file access to the input copy and output directory; check that the policy covers child commands and network, since the agent's working directory alone enforces neither. ([[posts/running-a-bot-without-access-to-personal-files]])

## Tensions and open questions

> Maintainer note: the post cites Codex and Anthropic sandboxing documentation but does not describe how either product implements sandboxing.

> Maintainer note: the earlier note that no post describes how Codex or Claude Code implement sandboxing is now partly answered by [[posts/coding-agent-execution-boundaries]], which summarizes their documented execution models as of August 15, 2026. It still gives no implementation details.

> Maintainer note: [[posts/how-codex-sandboxes-local-commands]] (2026-11-23) now gives Codex implementation details (Seatbelt, Bubblewrap, MXC, profiles), closing the gap noted above for Codex. Claude Code implementation is still undescribed.

> Maintainer note: the hype check's framing that a sandbox stops reading local secrets is narrower in the Codex post: the default workspace profile does not block reads unless a rule denies them. Both views stand; the later post is more specific to one product's default.

## Related

- [[concepts/worktree-isolation]]
- [[concepts/least-privilege-credentials]]
- [[concepts/prompt-injection]]
- [[tools/codex]]
- [[tools/claude-code]]
- [[sources/openai-codex-sandbox]]
- [[sources/anthropic-claude-code-sandboxing]]
- [[concepts/internal-coding-agent-platform]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
- [[concepts/isolation-boundaries]]
- [[posts/why-git-worktrees-matter-coding-agents]]
- [[concepts/container-boundary]]
- [[concepts/boundary-collapse]]
- [[concepts/approval-policy]]
- [[sources/claude-code-sandboxing-docs]]
- [[sources/github-copilot-cloud-local-sandboxes]]
- [[posts/coding-agent-execution-boundaries]]
- [[concepts/permission-profile]]
- [[concepts/process-boundary-inheritance]]
- [[tools/bubblewrap]]
- [[tools/seatbelt]]
- [[tools/microsoft-execution-container]]
- [[posts/how-codex-sandboxes-local-commands]]
- [[concepts/system-call-mediation]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
- [[posts/running-a-bot-without-access-to-personal-files]]
