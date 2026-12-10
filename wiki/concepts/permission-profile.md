In Codex, the named set of filesystem and network rules that decides which operations a launched process can perform.

## Definition

A permission profile describes what a process may access: workspace writes, extra directories, denied files, network access. It answers which operations are possible after authorization ([[posts/how-codex-sandboxes-local-commands]]).

## What the blog says

- The built-in `:workspace` profile allows writes in the active workspace and system temp directories, protects `.git` and `.codex`, and keeps network off by default ([[posts/how-codex-sandboxes-local-commands]]).
- `:workspace` limits writes, not reads; files readable by the host account may stay readable unless a rule denies them ([[posts/how-codex-sandboxes-local-commands]]).
- A custom profile can inherit from `:workspace` and add explicit allowances or denials for specific paths ([[posts/how-codex-sandboxes-local-commands]]).
- `CODEX_HOME` is the configuration directory; `:workspace` is a named profile, not a literal directory ([[posts/how-codex-sandboxes-local-commands]]).
- Broad host access solves many needs at once but extends to every command launched with that profile; prefer a narrow rule per resource ([[posts/how-codex-sandboxes-local-commands]]).
- Filesystem and network permissions are independent decisions ([[posts/how-codex-sandboxes-local-commands]]).

## Tensions and open questions

- Which loaded setting wins is not always obvious: legacy `sandbox_mode` can take precedence over `default_permissions`, and managed requirements can restrict profiles ([[posts/how-codex-sandboxes-local-commands]]).

> Maintainer note: The "smallest useful boundary" advice is the agent-side counterpart of the resource-by-resource checklist in [[concepts/shared-host-resources]] ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]). The link is synthesis; neither post states it.

## Related

- [[concepts/agent-harness]]
- [[concepts/approval-policy]]
- [[concepts/process-sandbox]]
- [[concepts/execution-boundary]]
- [[concepts/shared-host-resources]]
- [[tools/codex]]
- [[sources/openai-codex-permissions-docs]]
- [[posts/how-codex-sandboxes-local-commands]]
