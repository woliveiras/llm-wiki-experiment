Seatbelt is the macOS sandbox policy mechanism that Codex uses, via `sandbox-exec`, to restrict local commands.

## What it is

The post names Seatbelt as the macOS policy format and `sandbox-exec` as the launcher; it does not describe Seatbelt further. ([[posts/how-codex-sandboxes-local-commands]])

## What the blog says

- Codex turns the permission profile into a Seatbelt policy and runs the command through `sandbox-exec`; the policy decides which filesystem paths and network operations the process and its descendants can use. ([[posts/how-codex-sandboxes-local-commands]])

## Version-specific claims

- As described by the post on November 23, 2026. ([[posts/how-codex-sandboxes-local-commands]])

## Related

- [[tools/codex]]
- [[tools/bubblewrap]]
- [[tools/microsoft-execution-container]]
- [[concepts/permission-profile]]
- [[concepts/process-sandbox]]
- [[posts/how-codex-sandboxes-local-commands]]
