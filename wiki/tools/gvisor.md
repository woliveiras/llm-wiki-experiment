gVisor is an open-source userspace application kernel that intercepts a container's system calls in its Sentry before anything reaches the host kernel.

## What it is

An "open-source application kernel written in Go" that runs in user space to sandbox containers and AI or agentic workloads. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])

In gVisor, a component the Codex post calls the Sentry handles the application's system calls instead of the host kernel. ([[posts/how-codex-sandboxes-local-commands]])

## What the blog says

- Bubblewrap and conventional containers ask the host Linux kernel to handle system calls; in gVisor the Sentry does; in a microVM the guest kernel does. ([[posts/how-codex-sandboxes-local-commands]])
- A system call interception mechanism redirects the workload's Linux system calls to gVisor, which decides whether and how to involve the host kernel. See [[concepts/system-call-mediation]]. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- The Sentry implements Linux application interfaces and keeps much process state itself (threads, file descriptors, virtual memory, process tables, network connections); it can answer `getpid()` from its own model and resolves `open()` in its virtual filesystem with its own access checks. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- The Sentry can satisfy a read from memory, call the host kernel on a restricted path, or delegate filesystem work to a separate Gofer process. With Directfs, the Gofer exposes host-backed trees and descriptors to the Sentry; without it, they use another filesystem protocol. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- Two policy boundaries result: mounts and filesystem rules limit what the Gofer exposes, and the Sentry decides what the application may do with it. The host kernel still limits gVisor itself. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- A runtime can use gVisor with the same container image and OCI-style setup, but a tool may depend on a syscall or filesystem behavior gVisor does not implement identically. Check compatibility and measure filesystem, thread-creation, and network-heavy work. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])

## Version-specific claims

- Directfs and the Gofer protocol split are as described in the post (2026-11-23), which cites undated gVisor docs. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])

> Maintainer note: gVisor's "Sentry" is unrelated to [[tools/sentry]], the error-tracking product.

> Maintainer note: the post's "open-source application kernel" sentence reads like project self-description; the post gives no source inline.

## Related

- [[tools/bubblewrap]]
- [[tools/firecracker]]
- [[concepts/container-boundary]]
- [[concepts/system-call-mediation]]
- [[sources/gvisor-security-intro]]
- [[sources/gvisor-filesystem-guide]]
- [[sources/gvisor-performance-guide]]
- [[posts/how-codex-sandboxes-local-commands]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
