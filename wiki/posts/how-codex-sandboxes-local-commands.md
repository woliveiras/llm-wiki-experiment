Blog post (2026-11-23) that separates Codex's permission profile, approval policy, and platform backend, and explains which processes a local command's sandbox does and does not cover.

## Claim

A Codex sandbox is not a label on the repository or on the agent session. It is the combined effect of a permission profile (which operations are possible), an approval policy (whether an action is authorized now), and a host backend (how the OS enforces the profile) ([[posts/how-codex-sandboxes-local-commands]]). The boundary attaches to the process Codex launches and, where the backend keeps the policy, to its descendants; processes outside that relationship are outside the boundary ([[posts/how-codex-sandboxes-local-commands]]).

## Key points

- A permission profile describes what a process may access, such as writes in the workspace, an extra directory, a denied file, or disabled network ([[posts/how-codex-sandboxes-local-commands]]).
- The built-in `:workspace` profile allows writes in the active workspace and system temporary directories, protects paths such as `.git` and `.codex`, and keeps network access off by default ([[posts/how-codex-sandboxes-local-commands]]).
- An approval policy decides whether Codex may execute or retry an action without a separate approval. It does not strengthen or weaken the OS sandbox ([[posts/how-codex-sandboxes-local-commands]]).
- An approved command can still fail if its profile denies the operation, and a command can run without a prompt and still be limited to what its profile allows ([[posts/how-codex-sandboxes-local-commands]]).
- `default_permissions` selects a profile, and `[permissions]` defines custom ones. The older `sandbox_mode` and `sandbox_workspace_write` settings follow a compatibility path, and a loaded `sandbox_mode` can take precedence over `default_permissions` ([[posts/how-codex-sandboxes-local-commands]]).
- Managed requirements can limit which profiles a session may use ([[posts/how-codex-sandboxes-local-commands]]).
- The advice is to find the process that performs the operation, the exact path or service it needs, and allow only that in the profile used to launch the process ([[posts/how-codex-sandboxes-local-commands]]).
- `:workspace` does not mean the process can read nothing else. If the host account can read an SDK, shell configuration, or project credentials, the profile may allow those reads unless a rule denies them ([[posts/how-codex-sandboxes-local-commands]]).
- Network access is a separate decision from filesystem access ([[posts/how-codex-sandboxes-local-commands]]).
- On macOS, Codex turns the profile into a Seatbelt policy and runs the command through `sandbox-exec` ([[posts/how-codex-sandboxes-local-commands]]).
- On Linux, the Bubblewrap backend builds a mount view with writable, read-only, and denied paths. It can use a separate network namespace, route traffic through the Codex proxy, and apply seccomp filters. The launcher sets `no_new_privs` ([[posts/how-codex-sandboxes-local-commands]]).
- On Windows, the post describes a transition from the earlier sandbox implementation to Microsoft eXecution Container (MXC) on compatible devices ([[posts/how-codex-sandboxes-local-commands]]).
- A repository state can carry an effect across executions. A sandboxed install script can change `node_modules`, and an unsandboxed formatter later reads that change ([[posts/how-codex-sandboxes-local-commands]]).
- The post lists processes that need a separate execution boundary: descendants of a Codex command, the editor and its terminal, long-running services started outside Codex, and local `stdio` MCP servers ([[posts/how-codex-sandboxes-local-commands]]).
- When a command fails, narrow the problem to the process that performed the operation, confirm the resource type, verify that the profile actually loaded, and widen access by resource rather than by the error message ([[posts/how-codex-sandboxes-local-commands]]).

## Concepts and tools

- [[concepts/approval-policy]]
- [[concepts/execution-boundary-scope]]
- [[concepts/least-privilege-boundary]]
- [[concepts/linux-container-isolation]]
- [[concepts/permission-profile]]
- [[concepts/process-sandbox]]
- [[concepts/resource-exposure]]
- [[tools/bubblewrap]]
- [[tools/codex]]
- [[tools/seatbelt]]

## External sources cited

- [[sources/bolin-2026-inside-codex-sandbox]]
- [[sources/openai-agent-approvals-security]]
- [[sources/openai-codex-release-0-171-0]]
- [[sources/openai-permissions-docs]]

## Related posts

- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]. The host-sandbox model that this post applies to Codex. (Maintainer note: my synthesis. The earlier post names Codex as its example and links here; the Codex mechanism is described only in this post.)
- [[posts/human-approval-agent-workflows-evidence]]. Both posts are about controls on what an agent can do. This post separates an authorization decision from the OS boundary, which the approval post does not discuss. (Maintainer note: my synthesis.)
- The post links to `/posts/coding-agent-execution-boundaries/`, which is not in the wiki.
- [[posts/how-much-autonomy-should-an-ai-agent-have]]. Both posts separate what a process may do from what it may do after approval. The autonomy post's "authority" is a different term from the Codex post's. (Maintainer note: my synthesis.)

> Maintainer note: The post's Codex mechanism rests on its own account. The Bolin article and the OpenAI docs are listed in the references, but the body does not link them, so which claim each one supports is my inference from topic. I did not fetch or verify them, because web access was not permitted in this operation.

> Maintainer note: An approval "can broaden the available action for a session" according to the post, in the same section where it says the approval policy "does not weaken or strengthen the OS sandbox." The post does not explain how a session-level approval broadens an action without changing the profile. Check the approval docs before relying on either sentence. See [[concepts/approval-policy]].

> Maintainer note: The post cites the Codex CLI 0.171.0 release notes (November 20, 2026) but does not say which claim depends on that release. The profile, backend, and Windows claims carry no version in the post. Treat them as time-sensitive. See [[tools/codex]].

> Maintainer note: The post mentions a `codex sandbox` command for launching a local MCP server under an explicit profile. It appears only here in the wiki, so it is unverified.
