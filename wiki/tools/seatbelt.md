macOS sandbox mechanism that Codex uses, through `sandbox-exec`, to enforce a permission profile on a command.

## What it is

The macOS backend for Codex's host process sandbox ([[posts/how-codex-sandboxes-local-commands]]).

## What the blog says

- Codex turns the profile into a Seatbelt policy and invokes the command through `sandbox-exec` ([[posts/how-codex-sandboxes-local-commands]]).
- The policy decides which filesystem paths and network operations the process and its descendants can use ([[posts/how-codex-sandboxes-local-commands]]).

## Version-specific claims

- The Seatbelt backend on macOS is described as of the post date, 2026-11-23 ([[posts/how-codex-sandboxes-local-commands]]).

## Related

- [[tools/codex]]
- [[tools/bubblewrap]]
- [[tools/microsoft-execution-container]]
- [[concepts/process-sandbox]]
- [[concepts/permission-profile]]
- [[posts/how-codex-sandboxes-local-commands]]
