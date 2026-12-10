A conventional Linux container: a process on the runtime's own kernel with a different view of the host built from namespaces and mounts.

## Definition

In a conventional Linux container, the process makes system calls to the same kernel as the container runtime; namespaces give it a different mount table, process list, and network interfaces ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## What the blog says

- The view is configured at setup time: mounts connect host files or directories, process and network namespaces set boundaries ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- The kernel can add seccomp filters to restrict system calls and cgroups to limit CPU, memory, and other resources ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- A fixture in a host directory mounted at `/workspace` is host-backed storage; a write can reach the host, while a read-only mount or a copy prevents that ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- In its own network namespace, `127.0.0.1` is the container's loopback, not the host's; a host service needs an explicit route, port, or forwarding rule ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- On macOS, Docker Desktop runs Linux containers inside a Linux VM, so they share that VM's kernel, not the macOS kernel ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- Bubblewrap, Codex's Linux backend, uses mount and network namespaces like a conventional container; both rely on the host kernel for system calls ([[posts/how-codex-sandboxes-local-commands]]).
- A container runtime can swap in gVisor as another execution layer while keeping the same image and OCI-style setup ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- For an agent task, mounting just the input copy is enough; a home mount, forwarded SSH agent, or container engine socket grants more. On macOS, check which paths the runtime shares with its Linux VM ([[posts/running-a-bot-without-access-to-personal-files]]).

## Tensions and open questions

- Each setup (bind mount, read-only mount, copy) exposes a different part of the environment; the post gives no single default ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## Related

- [[concepts/process-sandbox]]
- [[concepts/virtual-machine-isolation]]
- [[concepts/shared-host-resources]]
- [[concepts/system-call-mediation]]
- [[tools/docker-desktop]]
- [[tools/bubblewrap]]
- [[tools/gvisor]]
- [[sources/oci-runtime-spec-linux-config-v1-3-0]]
- [[sources/linux-kernel-seccomp-bpf]]
- [[sources/docker-engine-security]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
- [[posts/how-codex-sandboxes-local-commands]]
- [[concepts/task-scoped-access]]
