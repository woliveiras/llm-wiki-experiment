Lightweight, unprivileged Linux sandboxing utility built on kernel namespaces and seccomp; Codex's Linux backend.

## What it is

An unprivileged sandboxing utility for Linux that uses kernel namespaces and seccomp filters to isolate applications from the host ([[posts/how-codex-sandboxes-local-commands]]).

## What the blog says

- Codex's Bubblewrap backend builds a mount view with writable, read-only, and denied paths ([[posts/how-codex-sandboxes-local-commands]]).
- It can use a separate network namespace, route traffic through the Codex proxy, and apply seccomp filters restricting networking system calls ([[posts/how-codex-sandboxes-local-commands]]).
- The launcher sets `no_new_privs`; child processes inherit the resulting process and namespace boundaries ([[posts/how-codex-sandboxes-local-commands]]).
- It uses mount and network namespaces like a conventional Linux container; both rely on the host Linux kernel to handle the test's system calls ([[posts/how-codex-sandboxes-local-commands]]).

## Version-specific claims

- Network proxy routing and seccomp network filtering are described as of 2026-11-23 ([[posts/how-codex-sandboxes-local-commands]]).

> Maintainer note: The post calls Codex on Linux a "host process sandbox" yet says Bubblewrap uses the same namespaces as a container. The line between [[concepts/process-sandbox]] and [[concepts/linux-container]] is therefore one of setup, not kernel mechanism. The post does not draw that conclusion itself.

## Related

- [[tools/codex]]
- [[tools/seatbelt]]
- [[concepts/linux-container]]
- [[concepts/process-sandbox]]
- [[concepts/system-call-mediation]]
- [[posts/how-codex-sandboxes-local-commands]]
