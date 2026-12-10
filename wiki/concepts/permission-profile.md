A permission profile is the named set of filesystem and network allowances and denials that Codex applies to a process it launches.

## Definition

A permission profile "describes what a process may access": it can allow workspace writes, add an external directory, deny a selected file, or disable network access. It answers which operations are possible after authorization. ([[posts/how-codex-sandboxes-local-commands]])

## What the blog says

- The built-in `:workspace` profile allows writes in the active workspace and system temporary directories, protects `.git` and `.codex`, and keeps network off by default. `:workspace` is a named built-in, not a directory. ([[posts/how-codex-sandboxes-local-commands]])
- `:workspace` is not a claim that the process can read no other file: anything the host account can read (SDKs, shell configuration, project credentials) may stay readable unless a rule denies it. ([[posts/how-codex-sandboxes-local-commands]])
- Custom profiles live under `CODEX_HOME` configuration, can inherit from `:workspace`, and add explicit path allowances or denials. ([[posts/how-codex-sandboxes-local-commands]])
- `default_permissions` selects a profile and `[permissions]` defines custom ones. Legacy `sandbox_mode` and `sandbox_workspace_write` follow a compatibility path; a loaded `sandbox_mode` can take precedence over `default_permissions`, and managed requirements can restrict allowed profiles. ([[posts/how-codex-sandboxes-local-commands]])
- Allow the specific resource a process needs in the profile that launches it. Broad host access solves several needs at once but extends them to every command launched with that profile. ([[posts/how-codex-sandboxes-local-commands]])
- A profile is separate from the approval policy: approval does not change what the profile permits. See [[concepts/approval-policy]]. ([[posts/how-codex-sandboxes-local-commands]])

## Tensions and open questions

> Maintainer note: [[posts/hype-check-on-loop-engineering]] describes sandboxing as stopping a process from reading secrets. This post shows the default Codex workspace profile restricts writes and network but not reads, so read protection requires explicit deny rules. The posts do not contradict each other but differ in what "sandboxed" implies.

> Maintainer note: "permission profile" is Codex terminology. Other wiki pages use "permission" to mean consent ([[concepts/approval-policy]]), which is close to the opposite sense.

## Related

- [[concepts/process-sandbox]]
- [[concepts/approval-policy]]
- [[concepts/least-privilege-credentials]]
- [[tools/codex]]
- [[sources/openai-codex-permissions]]
- [[posts/how-codex-sandboxes-local-commands]]
