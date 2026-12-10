Codex is an agent product whose local commands run in a sandbox, made of a permission profile, an approval policy, and a platform backend.

## What it is

- Per the post, Codex runs sandboxed commands by default in a host process sandbox, and the OS applies the filesystem and network policy to the process and its descendants ([[posts/how-codex-sandboxes-local-commands]]).
- Three settings work together: a permission profile, an approval policy, and a host backend (Seatbelt on macOS, Bubblewrap on Linux, MXC on compatible Windows devices) ([[posts/how-codex-sandboxes-local-commands]]).
- Earlier, the host-sandbox post named Codex as its example of this model ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## What the blog says

- The sandbox is attached to the process Codex launches, not to the repository ([[posts/how-codex-sandboxes-local-commands]]).
- Built-in `:workspace` profile: writes in the active workspace and system temporary directories, `.git` and `.codex` protected, network off by default ([[posts/how-codex-sandboxes-local-commands]]).
- Configuration: `default_permissions` selects a profile, `[permissions]` defines custom ones, and older `sandbox_mode` settings follow a compatibility path ([[posts/how-codex-sandboxes-local-commands]]).
- Local `stdio` MCP servers configured in `config.toml` start as separate processes outside the shell sandbox ([[posts/how-codex-sandboxes-local-commands]]).
- The post cites the Codex CLI 0.171.0 release notes (November 20, 2026) and the OpenAI Permissions and approvals docs (accessed November 23, 2026) ([[posts/how-codex-sandboxes-local-commands]]).
- An earlier companion post in the blog runs `cat` and a network probe under different profiles to show how one filesystem or network rule changes what the process can reach ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]). That companion post is this one ([[posts/how-codex-sandboxes-local-commands]]).

## Version-specific claims

- The post gives no version for the `:workspace` profile, the `sandbox_mode` compatibility path, or the Linux and macOS backends ([[posts/how-codex-sandboxes-local-commands]]).
- The Windows transition from the earlier sandbox implementation to MXC is described without a date or version ([[posts/how-codex-sandboxes-local-commands]]).
- Release 0.171.0 (November 20, 2026) is cited without a claim tied to it ([[sources/openai-codex-release-0-171-0]]).

> Maintainer note: The Codex mechanism now comes from this post, which does not link its sources inline. The Bolin article is the likely primary source, but I have not verified it ([[sources/bolin-2026-inside-codex-sandbox]]). The post does not specify the approval-policy values or how a session-level approval broadens an action ([[concepts/approval-policy]]).

## Related

- [[concepts/process-sandbox]]
- [[concepts/permission-profile]]
- [[concepts/approval-policy]]
- [[concepts/execution-boundary-scope]]
- [[tools/bubblewrap]]
- [[tools/seatbelt]]
- [[posts/how-codex-sandboxes-local-commands]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
