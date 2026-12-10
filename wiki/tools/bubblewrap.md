Bubblewrap is a Linux sandboxing utility that Codex's Linux backend uses to build the mount, network, and syscall view for a command.

## What it is

- Per the post, Bubblewrap is a lightweight, unprivileged sandboxing utility for Linux that uses kernel namespaces and seccomp filters ([[posts/how-codex-sandboxes-local-commands]]).
- It uses mount and network namespaces in the way a conventional Linux container does. Both ask the host Linux kernel to handle the system calls ([[posts/how-codex-sandboxes-local-commands]]).

## What the blog says

- On Linux, the Codex Bubblewrap backend constructs a mount view with writable, read-only, and denied paths ([[posts/how-codex-sandboxes-local-commands]]).
- The backend can use a separate network namespace, route traffic through the Codex proxy, and apply seccomp filters that restrict networking system calls ([[posts/how-codex-sandboxes-local-commands]]).
- The launcher sets `no_new_privs`. Child processes then inherit the resulting process and namespace boundaries ([[posts/how-codex-sandboxes-local-commands]]).

## Version-specific claims

- None. The post gives no Bubblewrap version and no date for the Codex Linux backend.

## Related

- [[tools/codex]]
- [[tools/seatbelt]]
- [[concepts/linux-container-isolation]]
- [[concepts/process-sandbox]]
- [[posts/how-codex-sandboxes-local-commands]]
