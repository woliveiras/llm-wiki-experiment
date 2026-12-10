An explainer (2026-11-23) on how Codex permission profiles, approval policies, and platform backends bound local commands, and which related processes stay outside that boundary.

## Claim

A Codex sandbox is "an execution boundary applied to a process" and, where the backend supports it, its descendants, not a label on the repository or session. Profiles define which resources the boundary permits, approvals decide whether an action is authorized, and the host backend enforces the policy. Editors, terminals, long-running services, and MCP servers can stay outside it while sharing the same repository. ([[posts/how-codex-sandboxes-local-commands]])

## Key points

- A permission profile describes what a process may access; an approval policy decides whether Codex may execute or retry an action without separate approval. The approval policy "does not weaken or strengthen the OS sandbox." See [[concepts/permission-profile]] and [[concepts/approval-policy]]. ([[posts/how-codex-sandboxes-local-commands]])
- Consequences: an approved command can still fail if its profile denies the operation; a command can run without a prompt and still be limited to its profile. ([[posts/how-codex-sandboxes-local-commands]])
- The built-in `:workspace` profile allows writes in the active workspace and system temp directories, protects paths such as `.git` and `.codex`, and keeps network off by default. It does not stop reads the host account can already make unless a rule denies them. ([[posts/how-codex-sandboxes-local-commands]])
- Diagnose from the loaded configuration: `default_permissions` selects a profile, `[permissions]` defines custom profiles, legacy `sandbox_mode` and `sandbox_workspace_write` follow a compatibility path, a loaded `sandbox_mode` can take precedence, and managed requirements can limit allowed profiles. ([[posts/how-codex-sandboxes-local-commands]])
- Choose the smallest useful boundary: identify the process, the exact path or service it needs, allow that resource in the profile that launches it, and keep unrelated paths and network outside. Network access is a separate decision from filesystem access. ([[posts/how-codex-sandboxes-local-commands]])
- By default Codex runs sandboxed commands in a host process sandbox: the command keeps the host OS, which applies filesystem and network policy to it and its descendants. See [[concepts/process-sandbox]]. ([[posts/how-codex-sandboxes-local-commands]])
- Backends: Seatbelt via `sandbox-exec` on macOS ([[tools/seatbelt]]); Bubblewrap mount views, optional network namespace, Codex proxy, seccomp, and `no_new_privs` on Linux ([[tools/bubblewrap]]); a transition to Microsoft eXecution Container on compatible Windows devices ([[tools/microsoft-execution-container]]). ([[posts/how-codex-sandboxes-local-commands]])
- Bubblewrap and conventional Linux containers both leave system calls to the host kernel; [[tools/gvisor]] handles them in its Sentry, and a microVM in a guest kernel. See [[concepts/container-boundary]]. ([[posts/how-codex-sandboxes-local-commands]])
- The boundary follows parent-child process relationships, not the repository. A sandboxed process can change workspace state (for example `node_modules` via an install script) that an unsandboxed editor, formatter, or service later consumes, possibly with a clean Git diff if the path is ignored. See [[concepts/process-boundary-inheritance]]. ([[posts/how-codex-sandboxes-local-commands]])
- Separate execution boundaries: descendants of a Codex command, the editor and its terminal, long-running services, and local `stdio` MCP servers, which Codex normally starts outside the shell sandbox. Launching a server with `codex sandbox` gives it an explicit profile. See [[tools/model-context-protocol]]. ([[posts/how-codex-sandboxes-local-commands]])
- When a command fails, narrow it to the process and resource, verify the loaded profile, and widen access by resource, "not the error message." ([[posts/how-codex-sandboxes-local-commands]])

## Concepts and tools

- [[concepts/permission-profile]]
- [[concepts/approval-policy]]
- [[concepts/process-sandbox]]
- [[concepts/process-boundary-inheritance]]
- [[concepts/container-boundary]]
- [[concepts/isolation-boundaries]]
- [[tools/codex]]
- [[tools/seatbelt]]
- [[tools/bubblewrap]]
- [[tools/microsoft-execution-container]]
- [[tools/gvisor]]
- [[tools/model-context-protocol]]
- [[tools/pnpm]]
- [[tools/git]]

## External sources cited

- [[sources/bolin-inside-the-codex-sandbox]]
- [[sources/openai-codex-permissions]]
- [[sources/openai-agent-approvals-security]]
- [[sources/codex-cli-release-0-171-0]]

> Maintainer note: all four references appear only under References; none is linked next to a claim in the body. Mappings on the source pages are my inference.

## Related posts

- [[posts/coding-agent-execution-boundaries]] — summarized Codex local as OS sandbox plus separate approval policy (checked August 15, 2026); this post explains the mechanism and adds the profile layer. (maintainer link; neither post links the other)
- [[posts/hype-check-on-loop-engineering]] — names filesystem and network sandboxing as a loop safety boundary; this post shows the two are configured separately. (maintainer link; neither post links the other)
- [[posts/human-approval-agent-workflows-evidence]] — questions what approval proves; this post separates approval from what a process can do. (maintainer link; neither post links the other)
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]] — linked five times in the body for host sandboxes, Linux containers, gVisor, and microVMs; that post links back to this one as the practical example. ([[posts/how-codex-sandboxes-local-commands]])
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]] — a later buying guide that links this post from its Codex section's mention of sandboxing. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- [[posts/running-a-bot-without-access-to-personal-files]] — names Codex as one of several agents facing the same reach question; uses a VM rather than a process sandbox. (maintainer link; neither post links the other)
