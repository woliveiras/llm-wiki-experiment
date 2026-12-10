Seatbelt is the macOS policy mechanism that Codex uses to enforce a permission profile on a local command, invoked through `sandbox-exec`.

## What it is

- The post names Seatbelt as the policy form that Codex produces from a permission profile on macOS ([[posts/how-codex-sandboxes-local-commands]]).
- The post does not describe Seatbelt's policy language or how it is evaluated, beyond the use described below ([[posts/how-codex-sandboxes-local-commands]]).

## What the blog says

- On macOS, Codex turns the profile into a Seatbelt policy and invokes the command through `sandbox-exec` ([[posts/how-codex-sandboxes-local-commands]]).
- The policy decides which filesystem paths and network operations the process and its descendants can use ([[posts/how-codex-sandboxes-local-commands]]).

## Version-specific claims

- None. The post gives no macOS version and no Codex version for the Seatbelt behavior.

## Related

- [[tools/codex]]
- [[tools/bubblewrap]]
- [[concepts/permission-profile]]
- [[concepts/process-sandbox]]
- [[posts/how-codex-sandboxes-local-commands]]
