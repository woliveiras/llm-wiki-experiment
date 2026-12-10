A post that follows one file read through a host sandbox, a Linux container, gVisor, and a microVM to show which component receives the system call and which kernel interprets it.

## Claim

The isolation a process gets depends less on the name of the wrapper than on who receives its system calls, which kernel interprets them, and which host resources the setup exposes. A host sandbox keeps the process on the host kernel and restricts its operations, a conventional container changes its view of that kernel, gVisor puts a userspace kernel in front of the host kernel, and a microVM gives the workload its own guest kernel. The practical step is to decide each resource the workload needs and ask what stays shared, especially for writes and network connections. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])

## Key points

- A process reaches hardware through system calls, and the kernel checks each call against the process's identity and policy. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- A host sandbox attaches a policy to a process that runs on the host. Allowed operations continue and denied ones fail. The policy can also apply to subprocesses the test starts, and the laptop's shell and SDKs stay available. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]], [[concepts/process-scoped-sandbox]])
- A Linux container shares the runtime host's kernel. Namespaces give the process a different mount table, process list, and network interfaces, and mounts, seccomp filters, and cgroups are set up front. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]], [[tools/docker]])
- Inside a container, `127.0.0.1` is the container's own loopback. A service on the host is reachable only through an explicit route, port, or forwarding rule. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- On macOS, Docker Desktop runs Linux containers in a Linux VM. Those containers share that VM's kernel, not the macOS kernel. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]], [[tools/docker]])
- gVisor redirects the test's system calls to its Sentry, a userspace kernel that implements Linux interfaces and keeps much of the process state itself. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]], [[concepts/userspace-kernel]])
- For some filesystem work, the Sentry depends on the Gofer, a separate process that exposes host-backed filesystem trees. Directfs changes how those trees and descriptors reach the Sentry. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]], [[tools/gvisor]])
- The gVisor boundary has two policy points: mounts decide which host trees the Gofer exposes, and the Sentry decides which operations the application may perform. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- gVisor can run under the same container image and OCI-style setup, but it may not match Linux behavior for every call. Filesystem access, thread creation, and network calls are where the extra layer shows. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- A VM's guest kernel owns the virtual filesystem and virtual devices. The hypervisor or virtual machine monitor decides how each I/O request is carried out on the host, so the host controls disk, network, and secrets. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]], [[concepts/kernel-boundary]])
- A microVM has a smaller device model and boot surface. Firecracker uses Linux KVM, and its host process can be restricted by host sandbox controls. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]], [[concepts/microvm]], [[tools/firecracker]])
- A microVM does not make every action safe. A writable host share, a forwarded port, a mounted credential, or the virtualization layer's own attack surface can each reopen access. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- The conclusion starts from the resources the workload needs. A mounted checkout gives direct host access, while a copy or a read-only mount changes what a write can affect. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])

## Concepts and tools

- [[concepts/kernel-boundary]]
- [[concepts/isolation-boundaries]]
- [[concepts/process-scoped-sandbox]]
- [[concepts/userspace-kernel]]
- [[concepts/microvm]]
- [[tools/docker]]
- [[tools/gvisor]]
- [[tools/firecracker]]
- [[tools/codex]]

## External sources cited

All ten entries are in the post's References list. The body links none of them inline, so each source page records the post as listing it.

- [[sources/openai-inside-the-codex-sandbox]]
- [[sources/oci-runtime-spec-v1-3-0-linux-config]]
- [[sources/linux-seccomp-bpf]]
- [[sources/docker-engine-security]]
- [[sources/docker-desktop-networking]]
- [[sources/gvisor-security-intro]]
- [[sources/gvisor-filesystem]]
- [[sources/gvisor-performance-guide]]
- [[sources/firecracker-nsdi-2020]]
- [[sources/firecracker-design]]

## Related posts

- [[posts/coding-agent-execution-boundaries]]. The post the introduction builds on. It gives the layer model for coding-agent execution, and this post follows one file read through each runtime.
- [[posts/how-codex-sandboxes-local-commands]]. The post this one links for Codex. It covers the permission profile, approval policy, and backend for one local command.
- [[posts/running-a-bot-without-access-to-personal-files]]. Uses a Lima VM with no host mounts and a loopback check, to show how a guest boundary is tested in practice. It does not cover gVisor or Firecracker.

> Maintainer note: The introduction says the comparison will explain how Codex sandboxes local commands. The body does not map Codex's backend onto the four runtimes. The only connection is the closing link to the Codex post, so how Codex fits this model is not determined here.

> Maintainer note: The post says a host sandbox policy "can also apply" to subprocesses. The Codex post says descendant behavior "depends on the backend." Both views are kept in [[concepts/process-scoped-sandbox]].

> Maintainer note: The post calls Firecracker a technology for "secure, multi-tenant" services. The coding-agent post says a microVM is not a security level by itself. These framings differ, and the wiki keeps both in [[concepts/microvm]] and [[tools/firecracker]].

> Maintainer note: The post gives no check date and no version for its Docker Desktop, gVisor, or Firecracker behavior. Unlike the coding-agent post, it does not say when product documentation was read. Recorded as stated; the web was not fetched, so none of it is verified.

> Maintainer note: The gVisor details (Sentry, Gofer, Directfs, and the claim that the host kernel sees a more restricted client) are the post's reading of gVisor documentation. Directfs is described as optional, and the post gives no default.

> Maintainer note: The post's frontmatter pubDate is 2026-11-23, with `published: true`. Recorded as stated and not changed. The OCI reference pins version 1.3.0, while the wiki's other OCI page tracks the main branch. Whether the two differ is not determined.
