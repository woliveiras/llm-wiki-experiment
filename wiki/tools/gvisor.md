gVisor is a sandbox that adds a userspace kernel between an application and the host, mentioned as a contrast to Bubblewrap.

## What it is

In gVisor, a component the post calls the Sentry handles the application's system calls instead of the host kernel. ([[posts/how-codex-sandboxes-local-commands]])

## What the blog says

- Bubblewrap and conventional containers ask the host Linux kernel to handle system calls; in gVisor the Sentry does; in a microVM the guest kernel does. ([[posts/how-codex-sandboxes-local-commands]])

## Version-specific claims

- None given.

> Maintainer note: gVisor's "Sentry" is unrelated to [[tools/sentry]], the error-tracking product.

> Maintainer note: the post links its gVisor explanation to how-process-sandboxes-containers-and-microvms-isolate-code, which is not ingested yet.

## Related

- [[tools/bubblewrap]]
- [[tools/firecracker]]
- [[concepts/container-boundary]]
- [[posts/how-codex-sandboxes-local-commands]]
