A container boundary is the configured combination of kernel mechanisms a runtime applies, not a fixed security level implied by the word "container."

## Definition

The execution-boundaries post uses the OCI Linux runtime configuration as its model: a runtime assembles PID, mount, network, and user namespaces, Linux capabilities, cgroups, and seccomp or security modules. Namespaces can be inherited when absent from the configuration, and mounts, devices, capabilities, and limits are explicit, so "the effective boundary is the configured combination." ([[posts/coding-agent-execution-boundaries]])

## What the blog says

- Each mechanism has a limit: PID namespaces hide processes the host still controls; bind mounts deliberately expose host paths; network namespaces may still allow egress; non-root inside a container is not automatically unprivileged on the host; added capabilities reopen kernel operations; cgroups limit consumption but hide nothing; seccomp coverage depends on runtime, profile, and privileges. ([[posts/coding-agent-execution-boundaries]])
- None of these mechanisms was invented for agents; agents increase the pressure on them because more semi-independent actors run more code with less continuous attention. ([[posts/coding-agent-execution-boundaries]])
- "Containers share the host kernel" holds for native Linux Engine. Docker Desktop on macOS runs Linux containers in one shared lightweight VM; WSL 2 containers use the WSL 2 kernel; Hyper-V backends run Docker's Linux VM; Windows process-isolated containers share the Windows kernel; Hyper-V-isolated Windows containers each get a VM; Docker Desktop on Linux also runs a VM. ([[posts/coding-agent-execution-boundaries]])
- On macOS and Windows, "container or VM?" is not always either/or, but a per-task VM differs from one shared VM under all containers. ([[posts/coding-agent-execution-boundaries]])
- A VM underneath does not make a bind-mounted directory read-only or private. ([[posts/coding-agent-execution-boundaries]])
- A VM gives its own guest kernel behind a hypervisor; a microVM is "an optimized VM design, not a security level." Writable shares, forwarded SSH agents, open networking, and production credentials can still collapse it. See [[tools/firecracker]]. ([[posts/coding-agent-execution-boundaries]])
- Non-root users, dropped capabilities, retained seccomp, read-only root filesystems, network limits, and resource limits each answer a specific failure mode; resource limits are availability controls, not confidentiality controls. ([[posts/coding-agent-execution-boundaries]])
- The worktree post lists the container as giving configurable filesystem, process, dependency, user, and network boundaries, and warns it is not safe with broad mounted secrets. ([[posts/why-git-worktrees-matter-coding-agents]])
- Bubblewrap uses mount and network namespaces like a conventional Linux container, and both leave system calls to the host kernel; gVisor's Sentry or a microVM's guest kernel handle them instead. See [[tools/bubblewrap]], [[tools/gvisor]]. ([[posts/how-codex-sandboxes-local-commands]])
- In a conventional Linux container, system calls go to the same kernel as the runtime; namespaces give a different mount table, process list, and network interfaces, configured at setup, with seccomp and cgroups added. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- A bind-mounted fixture is host-backed, so a write reaches the host directory; a read-only mount or copy prevents that, but each setup exposes a different part of the environment. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- Because the container has its own network namespace, `127.0.0.1` is the container's loopback; a host service needs an explicit route, port, or forwarding rule. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- On a Mac, Docker Desktop containers share a Linux VM's kernel, not the macOS kernel. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- The isolation post treats VMs separately; see [[concepts/virtual-machine-boundary]]. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- For a one-file task, a container lets you choose the image and mount only the copy; a home mount, forwarded SSH agent, or engine socket adds capabilities, and on macOS the runtime's shared paths with its Linux VM need checking. ([[posts/running-a-bot-without-access-to-personal-files]])

## Tensions and open questions

> Maintainer note: the execution-boundaries post says the word *container* "was doing too much work" in the model the worktree post ended with, and replaces it with a "configured container or host sandbox" execution boundary. The two posts agree on substance; the later one is more precise about what configuration decides.

## Related

- [[concepts/isolation-boundaries]]
- [[concepts/boundary-collapse]]
- [[concepts/process-sandbox]]
- [[concepts/coordination-vs-containment]]
- [[tools/docker]]
- [[tools/firecracker]]
- [[sources/oci-runtime-spec-linux]]
- [[sources/oci-runtime-spec]]
- [[sources/linux-namespaces-manual]]
- [[sources/linux-capabilities-manual]]
- [[sources/linux-cgroup-v2-docs]]
- [[sources/docker-desktop-vmm-macos]]
- [[sources/microsoft-windows-container-isolation-modes]]
- [[posts/coding-agent-execution-boundaries]]
- [[posts/why-git-worktrees-matter-coding-agents]]
- [[tools/bubblewrap]]
- [[tools/gvisor]]
- [[posts/how-codex-sandboxes-local-commands]]
- [[concepts/system-call-mediation]]
- [[concepts/virtual-machine-boundary]]
- [[sources/linux-seccomp-filter-docs]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
- [[posts/running-a-bot-without-access-to-personal-files]]
