Docker is the container engine and CLI that the post uses for its practical examples. It covers Docker Engine, Docker Desktop, Docker Compose, and the Dev Container workflow around them.

## What it is

A container runtime with a daemon, a CLI, a Desktop distribution for macOS and Windows, and Compose for multi-container projects. The post uses it for examples and says its model applies to other container, VM, and sandbox runtimes. ([[posts/coding-agent-execution-boundaries]])

## What the blog says

- A bind mount in the post's example mounts the task worktree read-write at `/workspace`. Files written there remain on the host after the container exits. ([[posts/coding-agent-execution-boundaries]])
- The example publishes `3001:3000` on all host interfaces by default. The post suggests `127.0.0.1:3001:3000` for a local-only service. ([[posts/coding-agent-execution-boundaries]])
- The application must listen on `0.0.0.0` inside the container for port forwarding to reach it. A process bound only to loopback is unreachable through the mapping. ([[posts/coding-agent-execution-boundaries]])
- The example sets no CPU, memory, PID, or execution-time limit. Outbound networking is allowed by default. ([[posts/coding-agent-execution-boundaries]])
- `--rm` removes the container's writable layer and releases the name and ports. The post suggests omitting it for selected failures, so logs and state can be inspected. ([[posts/coding-agent-execution-boundaries]])
- `--privileged` enables all Linux capabilities, disables the default seccomp and AppArmor protections, exposes host devices, and makes sensitive mounts writable. ([[posts/coding-agent-execution-boundaries]])
- `--network host` on native Linux places the container in the host network namespace. Publish flags are ignored. Docker Desktop's opt-in host networking has different layer-four behavior. ([[posts/coding-agent-execution-boundaries]])
- On Docker Desktop for macOS, Linux containers share one lightweight Linux VM. A task-specific VM is a different architecture. ([[posts/coding-agent-execution-boundaries]])
- Compose `down` removes service containers and ordinary networks and keeps named volumes. `down --volumes` also removes named volumes. External networks and volumes are not removed. ([[posts/coding-agent-execution-boundaries]])
- A Compose project name is a lifecycle and naming boundary, not authorization. ([[posts/coding-agent-execution-boundaries]])
- A Linux container shares the runtime host's kernel. Namespaces, mounts, seccomp filters, and cgroups shape the process's view and its limits. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- Inside a container, `127.0.0.1` is the container's own loopback interface. A host service is reachable only through an explicit route, port, or forwarding rule. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- A host directory mounted into a container is host-backed. A write through the mount reaches the host directory, and a read-only mount or a copy limits that. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- On macOS, Docker Desktop's Linux containers share the Linux VM's kernel, not the macOS kernel. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])

## Version-specific claims

- The Compose example uses the image tag `postgres:18`. The post does not state when that tag was checked.
- The default publish behavior is described with "currently." The post gives no Docker version, so the claim may go stale. Not verified here.

## Related

- [[tools/firecracker]]
- [[tools/git]]
- [[concepts/control-plane-access]]
- [[concepts/task-service-resources]]
- [[concepts/isolation-boundaries]]
- [[posts/coding-agent-execution-boundaries]]
- [[tools/gvisor]]
- [[concepts/kernel-boundary]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
