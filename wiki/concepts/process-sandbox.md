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

## Tensions and open questions

> Maintainer note: the post cites Codex and Anthropic sandboxing documentation but does not describe how either product implements sandboxing.

> Maintainer note: the earlier note that no post describes how Codex or Claude Code implement sandboxing is now partly answered by [[posts/coding-agent-execution-boundaries]], which summarizes their documented execution models as of August 15, 2026. It still gives no implementation details.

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
