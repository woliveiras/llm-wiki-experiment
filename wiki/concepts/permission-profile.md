A named or custom set of filesystem and network rules that defines which operations a launched process may perform once an action is authorized.

## Definition

- **Permission profile:** the answer to "which operations are possible after authorization?" It can allow writes in the workspace, add an external directory, deny a selected file, or disable network access ([[posts/how-codex-sandboxes-local-commands]]).
- A profile can be built in, such as `:workspace`, or defined by the user. A custom profile can inherit from `:workspace` and add explicit allowances or denials ([[posts/how-codex-sandboxes-local-commands]]).

## What the blog says

- The built-in `:workspace` profile allows writes in the active workspace and system temporary directories, protects `.git` and `.codex`, and keeps network access off by default ([[posts/how-codex-sandboxes-local-commands]]).
- `:workspace` is a named profile, not a literal directory ([[posts/how-codex-sandboxes-local-commands]]).
- For a custom profile, `CODEX_HOME` sets the directory where Codex reads its configuration ([[posts/how-codex-sandboxes-local-commands]]).
- `default_permissions` selects a profile and `[permissions]` defines custom ones. Older `sandbox_mode` and `sandbox_workspace_write` settings follow a compatibility path, and a loaded `sandbox_mode` can take precedence ([[posts/how-codex-sandboxes-local-commands]]).
- Managed requirements can limit which profiles a session is allowed to use ([[posts/how-codex-sandboxes-local-commands]]).
- When checking a session, the post advises inspecting the configuration Codex actually loaded, not the one in the file ([[posts/how-codex-sandboxes-local-commands]]).

## Tensions and open questions

- The post does not give the full precedence order between `default_permissions`, `sandbox_mode`, and managed requirements ([[posts/how-codex-sandboxes-local-commands]]).
- A profile that denies one path does not restrict reads everywhere else. Unless a rule denies them, host files readable by the account remain readable ([[posts/how-codex-sandboxes-local-commands]]).

> Maintainer note: The configuration key names come from the post. I did not check them against the OpenAI Permissions docs, which are listed in its references but were not fetched. See [[sources/openai-permissions-docs]].

## Related

- [[concepts/approval-policy]]
- [[concepts/least-privilege-boundary]]
- [[concepts/resource-exposure]]
- [[concepts/process-sandbox]]
- [[tools/codex]]
- [[posts/how-codex-sandboxes-local-commands]]
