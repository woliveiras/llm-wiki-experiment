An explainer (2026-11-23) that follows one file read and one loopback connection through a host sandbox, a Linux container, gVisor, and a VM or microVM to show which component and which kernel enforce isolation.

## Claim

Isolation "is not determined only by the technology wrapping the process." It depends on who receives the system call, which kernel interprets it, and which host resources the setup exposes. For each resource a workload needs (SDK, checkout, fixture, registry, credential), ask whether it is allowed, mounted, copied, or denied, and what stays shared. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])

## Key points

- Running example: an agent runs `pnpm test` in a worktree mounted at `/workspace` (the Docker setup from the execution-boundaries post); a test opens a fixture and connects to a service on `127.0.0.1`. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- Defines process (address space, threads, file descriptors, credentials, limits, capabilities), system call, kernel, and host. A process tree does not imply isolation: processes in one tree can have different credentials or policies. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- "Host" depends on the boundary: the laptop for a host sandbox, the Docker Desktop Linux VM for a container on macOS, the physical machine and hypervisor for a VM guest. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- A host sandbox is a set of rules attached to a process: it keeps the host kernel and the developer's tools, checks each operation against policy, can apply to subprocesses, and creates no second kernel or fresh copy of the host. See [[concepts/process-sandbox]]. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- A conventional Linux container shares the runtime host's kernel and uses namespaces and mounts to change the process's view, with seccomp and cgroups configured at setup. A bind-mounted fixture is host-backed, so writes reach the host; a read-only mount or copy prevents that. See [[concepts/container-boundary]]. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- In a container, `127.0.0.1` is the container's own loopback; a host service is reachable only through an explicit route, port, or forwarding rule. On a Mac, Docker Desktop containers share a Linux VM's kernel, not the macOS kernel. See [[tools/docker]]. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- gVisor intercepts system calls and sends them to its userspace Sentry, which keeps much of the process state and decides whether to touch the host kernel; the Gofer can serve filesystem work. This adds a second policy boundary and possible compatibility and performance costs. See [[tools/gvisor]]. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- A VM gives the workload a guest kernel and virtual hardware; the hypervisor or VMM implements I/O on the host. Isolation is stronger than a container's only when the configuration removes host paths (shares, forwarded ports, mounted credentials). See [[concepts/virtual-machine-boundary]]. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- A microVM has a smaller device model and narrower boot surface; Firecracker uses KVM and a minimal VMM, and the host can sandbox the Firecracker process too. See [[tools/firecracker]]. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- A Mermaid diagram shows the four `open()` paths, with dotted arrows where the Sentry or guest may hand work to the host kernel or virtualization layer. See [[concepts/system-call-mediation]]. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])

## Concepts and tools

- [[concepts/system-call-mediation]]
- [[concepts/process-sandbox]]
- [[concepts/container-boundary]]
- [[concepts/virtual-machine-boundary]]
- [[concepts/process-boundary-inheritance]]
- [[concepts/isolation-boundaries]]
- [[tools/gvisor]]
- [[tools/firecracker]]
- [[tools/docker]]
- [[tools/pnpm]]
- [[tools/codex]]

## External sources cited

- [[sources/bolin-inside-the-codex-sandbox]]
- [[sources/oci-runtime-spec-linux]]
- [[sources/linux-seccomp-filter-docs]]
- [[sources/docker-engine-security]]
- [[sources/docker-desktop-networking]]
- [[sources/gvisor-security-intro]]
- [[sources/gvisor-filesystem-guide]]
- [[sources/gvisor-performance-guide]]
- [[sources/agache-firecracker-nsdi20]]
- [[sources/firecracker-design]]

> Maintainer note: all ten references appear only under References; none is linked next to a claim in the body. Mappings on the source pages are my inference.

## Related posts

- [[posts/coding-agent-execution-boundaries]] — linked in the opening; this post reuses its Docker `/workspace` example and explains, per system call, the container and VM limits that post lists. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- [[posts/how-codex-sandboxes-local-commands]] — linked in the conclusion as the post that "puts this model into practice" for Codex; that post links this one five times. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- [[posts/why-git-worktrees-matter-coding-agents]] — container vs VM rows in its boundary table; this post explains where the kernel line falls. (maintainer link; neither post links the other)
- [[posts/hype-check-on-loop-engineering]] — names filesystem and network sandboxing as a loop boundary; this post shows each is decided per resource and per layer. (maintainer link; neither post links the other)
- [[posts/running-a-bot-without-access-to-personal-files]] — a later tutorial that links this post and reuses its file-read and network-connection lens to configure a Lima VM for a personal agent. ([[posts/running-a-bot-without-access-to-personal-files]])

> Maintainer note: the introduction says the comparison will be used "to explain how Codex sandboxes local commands," but the body never discusses Codex; it defers to the Codex post. The conclusion also says the Codex post runs `cat` and a network probe under different profiles; a check of the Codex post finds no `cat` or network-probe experiment. Possibly a planned or removed section. Worth a human look.
