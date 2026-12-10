Bubblewrap is a Linux sandboxing utility that Codex uses as its Linux backend, to build the filesystem and network view for a local command. The post describes it, and does not link to its project page.

## What it is

Bubblewrap is a lightweight, unprivileged sandboxing utility for Linux. It uses kernel namespaces and seccomp filters to isolate applications from the host system. The post gives this description and does not cite a source for it. ([[posts/how-codex-sandboxes-local-commands]])

## What the blog says

- On Linux, the Bubblewrap backend constructs a mount view with writable, read-only, and denied paths. ([[posts/how-codex-sandboxes-local-commands]])
- The backend can use a separate network namespace, route traffic through the Codex proxy, and apply seccomp filters that restrict networking system calls. ([[posts/how-codex-sandboxes-local-commands]])
- The launcher sets `no_new_privs`. Child processes inherit the resulting process and namespace boundaries. ([[posts/how-codex-sandboxes-local-commands]])
- The post compares Bubblewrap with a conventional Linux container, since both use mount and network namespaces. The post's comparison with gVisor and microVMs links to a post that is not in the wiki. ([[posts/how-codex-sandboxes-local-commands]])

## Version-specific claims

- The post gives no Bubblewrap version and no Codex version for these claims. Backend behavior may have changed since the post's date of 2026-11-23.

> Maintainer note: The post does not say how Codex's Bubblewrap setup handles the case where Bubblewrap is unavailable, and it does not say which Linux kernel features it requires. Not determined from the post.

## Related

- [[tools/codex]]
- [[concepts/permission-profile]]
- [[concepts/process-scoped-sandbox]]
- [[sources/linux-namespaces-manual]]
- [[posts/how-codex-sandboxes-local-commands]]
