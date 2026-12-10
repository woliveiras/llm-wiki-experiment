A permission profile is a named set of filesystem and network rules that the host backend enforces on a launched process. In Codex, the profile says which operations are possible after an action is authorized.

## Definition

A profile describes what a process may access. It can allow writes in a workspace, add an external directory, deny a selected file, or disable network access. The profile is separate from the approval policy, which decides whether an action is authorized now. ([[posts/how-codex-sandboxes-local-commands]])

## What the blog says

- A profile limits what a process may access. The approval policy answers "is this action authorized now?" and the profile answers "which operations are possible after authorization?" ([[posts/how-codex-sandboxes-local-commands]])
- `:workspace` is a named built-in profile, not a literal directory. It allows writes in the active workspace and system temporary directories, protects `.git` and `.codex`, and keeps network access off by default. ([[posts/how-codex-sandboxes-local-commands]])
- A custom profile can inherit from `:workspace` and add explicit allowances or denials for specific paths. ([[posts/how-codex-sandboxes-local-commands]])
- `default_permissions` selects a profile, and `[permissions]` defines custom profiles. When checking a session, the post says to inspect the configuration Codex actually loaded. ([[posts/how-codex-sandboxes-local-commands]])
- Older `sandbox_mode` and `sandbox_workspace_write` settings follow a compatibility path. A loaded `sandbox_mode` can take precedence over `default_permissions`. ([[posts/how-codex-sandboxes-local-commands]])
- Managed requirements can limit the profiles a session is allowed to use. ([[posts/how-codex-sandboxes-local-commands]])
- For a custom profile, `CODEX_HOME` defines the directory Codex uses for configuration. ([[posts/how-codex-sandboxes-local-commands]])
- The `:workspace` profile is not a claim that the process can read no other file. If the host account can read the SDK, shell configuration, or project credentials, the profile may permit those reads unless a rule denies them. ([[posts/how-codex-sandboxes-local-commands]])
- An approval can broaden the available action for a session, and the post says this does not make an unrelated process subject to that profile. ([[posts/how-codex-sandboxes-local-commands]])

## Tensions and open questions

> Maintainer note: The post says an approval does not strengthen or weaken the OS sandbox, and also that an approval can broaden the available action for a session. These can be read as compatible, or as a real ambiguity about whether approval can grant operations a profile denies. The post does not explain the mechanism. Not determined from the post.

> Maintainer note: The config precedence and managed-requirement claims carry no Codex version. The post's References include a release (rust-v0.171.0, November 20, 2026) that the body does not tie to these claims. They may change between releases.

> Maintainer note: The post does not show profile syntax, so the wiki records the profile fields only as the post describes them.

## Related

- [[concepts/permission-versus-sandbox]]
- [[concepts/process-scoped-sandbox]]
- [[concepts/isolation-boundaries]]
- [[concepts/safe-execution]]
- [[tools/codex]]
- [[tools/bubblewrap]]
- [[posts/how-codex-sandboxes-local-commands]]
