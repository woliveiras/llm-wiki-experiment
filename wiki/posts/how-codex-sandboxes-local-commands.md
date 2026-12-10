A post explaining how Codex's permission profile, approval policy, and platform backend together bound a local command, and which processes stay outside that boundary.

## Claim

A local Codex command is bounded by three separate parts: a permission profile that says which operations are possible, an approval policy that says whether an action is authorized now, and a host backend that turns the profile into OS-level controls. The sandbox attaches to the process Codex launches and its descendants, so editors, terminals, long-running services, and local MCP servers keep their own host access unless they run inside that boundary. The post recommends choosing the smallest profile that covers one named resource at a time. ([[posts/how-codex-sandboxes-local-commands]])

## Key points

- A permission profile limits what a process may access. An approval policy decides whether Codex may run or retry an action without a separate approval. The post says the approval policy does not weaken or strengthen the OS sandbox. ([[posts/how-codex-sandboxes-local-commands]], [[concepts/permission-profile]])
- The built-in `:workspace` profile allows writes in the active workspace and system temporary directories, protects paths such as `.git` and `.codex`, and keeps network access off by default. ([[posts/how-codex-sandboxes-local-commands]])
- A command can be approved and still fail if its profile denies the operation. It can also run without a prompt and still be limited to what its profile allows. ([[posts/how-codex-sandboxes-local-commands]])
- The post's method has four steps: identify the process, identify the exact path or service it needs, allow that resource in the profile that launches the process, and keep unrelated paths and network access outside it. ([[posts/how-codex-sandboxes-local-commands]])
- A test suite that writes reports, reads a shared SDK cache, and connects to a local database has three separate needs. Broad host access would cover all three and also expose them to every other command using that profile. ([[posts/how-codex-sandboxes-local-commands]])
- `:workspace` does not stop a process from reading every other file. If the host account can read a file, the profile may still permit that read unless a rule denies it. ([[posts/how-codex-sandboxes-local-commands]])
- Network access is a separate decision from file access. A process can be cut off from the network while keeping the local file access it needs. ([[posts/how-codex-sandboxes-local-commands]])
- On macOS, Codex turns the profile into a Seatbelt policy and runs the command through `sandbox-exec`. On Linux, the Bubblewrap backend builds a mount view and can use a separate network namespace, a Codex proxy, and seccomp filters. On Windows, the post describes a move from the earlier sandbox to Microsoft eXecution Container (MXC) on compatible devices. ([[posts/how-codex-sandboxes-local-commands]], [[tools/bubblewrap]])
- The sandbox follows a process relationship, not the repository. A sandboxed process can write a file in the workspace that a later process, running under a different or no sandbox, reads. The post's example is a package script that changes `node_modules`, and a formatter started by the editor later. ([[posts/how-codex-sandboxes-local-commands]], [[concepts/process-scoped-sandbox]])
- Four kinds of process sit on different boundaries: descendants of a Codex command, the editor and its terminal, long-running services started outside the sandbox, and local `stdio` MCP servers that Codex starts as separate processes. ([[posts/how-codex-sandboxes-local-commands]])
- For a local MCP server, the post advises inspecting its executable, arguments, and environment before connecting it to a workspace. Launching it with `codex sandbox` gives it an explicit profile, but the post says that is not the same as Codex controlling a server already running on the host. ([[posts/how-codex-sandboxes-local-commands]])
- `default_permissions` selects a profile, and `[permissions]` defines custom profiles. Older `sandbox_mode` and `sandbox_workspace_write` settings follow a compatibility path, and a loaded `sandbox_mode` can take precedence. Managed requirements can limit which profiles a session may use. ([[posts/how-codex-sandboxes-local-commands]], [[concepts/permission-profile]])
- When a command fails, the post advises narrowing the problem to the process that attempted the operation, confirming the profile actually loaded, and widening access by resource rather than by error message. ([[posts/how-codex-sandboxes-local-commands]])

## Concepts and tools

- [[concepts/permission-profile]]
- [[concepts/permission-versus-sandbox]]
- [[concepts/process-scoped-sandbox]]
- [[concepts/isolation-boundaries]]
- [[concepts/safe-execution]]
- [[concepts/ambient-authority]]
- [[tools/codex]]
- [[tools/bubblewrap]]
- [[tools/claude-code]]

## External sources cited

The body links none of these inline. They come from the post's References list.

- [[sources/openai-inside-the-codex-sandbox]]
- [[sources/openai-codex-permissions]]
- [[sources/openai-agent-approvals-security]]
- [[sources/openai-codex-release-0-171-0]]

## Related posts

- [[posts/coding-agent-execution-boundaries]]. Builds the wider layer model for coding-agent execution. This post goes one level down into how Codex's profile, approval, and backend work together for a local command.
- [[posts/why-git-worktrees-matter-coding-agents]]. Establishes that a worktree isolates source state, not processes. This post explains where the process-level sandbox does and does not reach.
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]. Explains the general layers (host sandbox, container, gVisor, microVM) that this post applies to one local command. The Codex post links to it.

> Maintainer note: The frontmatter pubDate is 2026-11-23 and `published` is true. The references are dated November 18, 20, and 23, 2026, and the post says the Codex documentation was accessed on November 23. Recorded as the post states them.

> Maintainer note: The post names no Codex version for its claims. It lists Codex CLI release `rust-v0.171.0` (November 20, 2026) in References, but no body claim is tied to it. Platform behavior, especially the Windows MXC transition and the config precedence rules, may have changed since.

> Maintainer note: The sentence "an approval can broaden the available action for a session without making an unrelated process subject to that profile" is ambiguous. Read with the earlier claim that approval does not strengthen or weaken the sandbox, it could mean approval grants operations the profile denies, or that it only authorizes an action the profile already allows. The post does not explain the mechanism. See [[concepts/permission-profile]].

> Maintainer note: The post does not say whether a worktree-managed Codex chat runs under this local sandbox. [[tools/codex]] and [[posts/coding-agent-execution-boundaries]] also leave this open. The post is about local commands and does not discuss Codex cloud.

> Maintainer note: The post links `/posts/how-process-sandboxes-containers-and-microvms-isolate-code/` four times, for host sandboxes, containers, gVisor, and microVMs. That post is not in the wiki and was not ingested, so those comparisons are not summarized here.

> Maintainer note: The post links `learn.chatgpt.com` for permissions and approvals. [[sources/openai-codex-sandboxing]] records a `developers.openai.com` address for the sandbox documentation, and the coding-agent post links `learn.chatgpt.com` for the same topic. The wiki cannot tell from the posts whether these are one document. The web was not fetched.

> Maintainer note: The node_modules and formatter example is an illustration the post uses to explain the risk. It is not a reported test. The post's statement that the platform policy "should cover" descendants depends on the backend, and the post says the behavior of individual executables still varies.

> Maintainer note: The post does not name the macOS `sandbox-exec` or the Windows MXC as separate pages. The wiki has no tool page for either, and the post does not link them.
