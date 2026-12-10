Post (2026-11-23) on how Codex profiles, approval policies, and platform backends bound local commands, and which processes stay outside that boundary.

## Claim

A Codex sandbox is an execution boundary applied to a launched process and, when the backend supports it, its descendants; it is not a label on the repository or the agent session. Profiles define what the boundary permits, approvals decide whether an action is authorized, and the host backend enforces the result ([[posts/how-codex-sandboxes-local-commands]]).

## Key points

- Metadata: title "How Codex Sandboxes Local Commands", published 2026-11-23, tags ai-agents, ai-engineering, security, architecture ([[posts/how-codex-sandboxes-local-commands]]).
- Three parts work together: a **permission profile** limits operations, an **approval policy** decides who authorizes actions, a **host backend** turns the profile into OS-level controls ([[posts/how-codex-sandboxes-local-commands]]).
- An approval prompt should not be mistaken for a sandbox; an approved command can still fail if the profile denies the operation ([[posts/how-codex-sandboxes-local-commands]]).
- The built-in `:workspace` profile allows writes in the workspace and system temp directories, protects `.git` and `.codex`, and keeps network off by default ([[posts/how-codex-sandboxes-local-commands]]).
- `:workspace` does not stop reads of files the host account can read (SDK, shell config, credentials) unless a rule denies them ([[posts/how-codex-sandboxes-local-commands]]).
- Choose the smallest useful boundary: identify the process, the exact path or service, allow only that, keep the rest out ([[posts/how-codex-sandboxes-local-commands]]).
- Network access is a separate decision from filesystem access ([[posts/how-codex-sandboxes-local-commands]]).
- Backends: Seatbelt via `sandbox-exec` on macOS, Bubblewrap on Linux, a transition to MXC on compatible Windows devices ([[posts/how-codex-sandboxes-local-commands]]).
- A sandboxed process can change workspace state (for example `node_modules`) that an unsandboxed process later consumes; Git may not show it if the path is ignored ([[posts/how-codex-sandboxes-local-commands]]).
- Editors, their terminals, long-running services, and local `stdio` MCP servers are separate execution boundaries ([[posts/how-codex-sandboxes-local-commands]]).
- Debugging advice: narrow to the process, the resource type, and the loaded profile; widen access by resource, not by error message ([[posts/how-codex-sandboxes-local-commands]]).

> Maintainer note: The post says an approval policy "does not weaken or strengthen the OS sandbox", but also that an approval "can broaden the available action for a session". These can be read consistently (approval widens what is authorized, not what the profile permits), but the post does not spell out the mechanism.

> Maintainer note: All four external references appear only under `## References`; none is linked near a specific claim. Source "Used to support" mappings are inferred.

## Concepts and tools

- [[concepts/permission-profile]]
- [[concepts/approval-policy]]
- [[concepts/execution-boundary]]
- [[concepts/process-sandbox]]
- [[concepts/shared-host-resources]]
- [[concepts/linux-container]]
- [[concepts/system-call-mediation]]
- [[tools/codex]]
- [[tools/seatbelt]]
- [[tools/bubblewrap]]
- [[tools/microsoft-execution-container]]
- [[tools/gvisor]]

## External sources cited

- [[sources/bolin-2026-inside-the-codex-sandbox]]
- [[sources/openai-codex-permissions-docs]]
- [[sources/openai-agent-approvals-security-docs]]
- [[sources/openai-codex-cli-release-0-171-0]]

## Related posts

- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]] — links here from its Codex section on sandboxing ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]] — linked inline for the host sandbox, Linux container, gVisor, and microVM comparisons ([[posts/how-codex-sandboxes-local-commands]]).

> Maintainer note: The earlier post describes this one as running `cat` and a network probe under different profiles ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]). This post contains no such experiment; it uses a `pnpm test` scenario and conceptual examples instead. Either the post changed after the link was written or the description was inaccurate.

> Maintainer note: [[posts/how-much-autonomy-should-an-ai-agent-have]] separates authority (what credentials permit) from autonomy (when the system pauses); Codex's permission profile and approval policy are one product's version of that split. Neither post links the other; synthesis.
