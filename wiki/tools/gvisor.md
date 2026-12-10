Open-source application kernel that runs in user space and sits between containerized applications and the host kernel.

## What it is

An open-source application kernel written in Go that runs in user space to isolate containers and AI or agent workloads ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## What the blog says

- A system call interception mechanism redirects the application's calls to gVisor, which decides whether and how to involve the host kernel ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- The **Sentry** implements Linux interfaces and keeps much of the process state: threads, file descriptors, virtual memory, process tables, network connections ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- The Sentry can answer `getpid()` from its own model and resolves `open()` in the sandbox's virtual filesystem with its own access checks ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- It can serve a read from memory, call the host kernel on a restricted path, or delegate filesystem work to the **Gofer** ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- Two policy boundaries: mounts decide which host trees the Gofer exposes; the Sentry decides what the application may do with them ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- The host kernel still protects host resources but sees a more restricted client ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- Runtimes can use it with the same container image and OCI-style setup ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- Some syscalls, arguments, features, or filesystem operations may not have identical semantics; check compatibility and measure filesystem access, thread creation, and network calls ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- Used as a comparison point for Codex's Bubblewrap backend: in gVisor the Sentry, not the host kernel, handles the test's system calls ([[posts/how-codex-sandboxes-local-commands]]).

## Version-specific claims

- With Directfs enabled, the Gofer exposes host-backed filesystem trees and descriptors to the Sentry; without it, they use another filesystem protocol (no version or date given; post dated 2026-11-23) ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## Related

- [[concepts/linux-container]]
- [[concepts/system-call-mediation]]
- [[sources/gvisor-intro-security]]
- [[sources/gvisor-filesystem]]
- [[sources/gvisor-performance-guide]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
- [[posts/how-codex-sandboxes-local-commands]]
