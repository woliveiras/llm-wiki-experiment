Bubblewrap is an unprivileged Linux sandboxing utility that Codex uses as its Linux backend for local commands.

## What it is

A "lightweight, unprivileged sandboxing utility for Linux" that uses kernel namespaces and seccomp filters to isolate applications from the host. ([[posts/how-codex-sandboxes-local-commands]])

## What the blog says

- The Codex Linux backend builds a mount view with writable, read-only, and denied paths; it can use a separate network namespace, route traffic through the Codex proxy, and apply seccomp filters restricting networking system calls. ([[posts/how-codex-sandboxes-local-commands]])
- The launcher sets `no_new_privs`, and child processes inherit the resulting process and namespace boundaries. See [[concepts/process-boundary-inheritance]]. ([[posts/how-codex-sandboxes-local-commands]])
- It uses mount and network namespaces like a conventional Linux container, and both rely on the host kernel to handle system calls, unlike [[tools/gvisor]] or a microVM. ([[posts/how-codex-sandboxes-local-commands]])

## Version-specific claims

- Backend behavior as described in sources the post lists as November 2026 (Bolin article, November 18; Codex CLI 0.171.0 release notes, November 20; docs accessed November 23). ([[posts/how-codex-sandboxes-local-commands]])

## Related

- [[tools/codex]]
- [[tools/seatbelt]]
- [[tools/microsoft-execution-container]]
- [[concepts/process-sandbox]]
- [[concepts/container-boundary]]
- [[posts/how-codex-sandboxes-local-commands]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
