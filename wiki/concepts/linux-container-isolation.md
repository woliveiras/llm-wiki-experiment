Isolation in a Linux container, where the process shares the host kernel and namespaces, mounts, seccomp filters, and cgroups change its view and limits.

## Definition

- **Container isolation:** the runtime uses namespaces to give the process a different view of the host, and sets up mounts, system call filters, and resource limits at startup ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- The container does not have its own kernel ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## What the blog says

- Namespaces give the process a different mount table, process list, and network interfaces. Seccomp can restrict system calls, and cgroups can limit CPU, memory, and other resources ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- A host directory mounted into the container is written through to the host. A read-only mount or a copy prevents that, but each setup exposes a different part of the environment ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- The container's `127.0.0.1` is its own loopback interface, so a host service is reachable only through an explicit route, port, or forwarding rule ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- Docker Desktop on macOS runs Linux containers in a Linux VM. The containers share that VM's kernel and do not use the macOS kernel ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- Bubblewrap, the Linux backend for Codex commands, uses mount and network namespaces the way a conventional Linux container does, and both ask the host kernel to handle system calls ([[posts/how-codex-sandboxes-local-commands]]).

## Tensions and open questions

- The post says the container "usually" keeps the host kernel, but the Docker Desktop case shows that "host kernel" depends on which machine runs the runtime ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

> Maintainer note: The post names the mechanisms (namespaces, seccomp, cgroups) but does not explain how each one is configured. The reference list points to the OCI runtime spec and the seccomp documentation for that detail, and I did not check those sources.

## Related

- [[concepts/process-sandbox]]
- [[concepts/userspace-kernel]]
- [[concepts/resource-exposure]]
- [[tools/docker]]
- [[tools/bubblewrap]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
- [[posts/how-codex-sandboxes-local-commands]]
