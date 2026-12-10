gVisor is an open-source application kernel written in Go that runs in user space to isolate containers and agentic workloads.

## What it is

An application kernel written in Go. It runs in user space, can serve as an execution layer under a container runtime, and has two main components: the Sentry, which implements Linux interfaces, and the Gofer, which exposes host-backed filesystem trees. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])

## What the blog says

- gVisor is an open-source application kernel written in Go, and it runs in user space to provide sandboxed isolation for containers and AI/agentic workloads. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- A container runtime can use gVisor as another execution layer while keeping the same container image and OCI-style setup. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- The Sentry maintains process state and applies its own access checks inside the sandbox's virtual filesystem. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]], [[concepts/userspace-kernel]])
- The Gofer hands host-backed filesystem access to the Sentry. Directfs changes how those trees and descriptors are shared. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- Compatibility can differ from a conventional Linux kernel for some calls. Filesystem access, thread creation, and network calls are where the extra boundary shows up in cost. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])

## Version-specific claims

- The post gives no gVisor version and does not state Directfs's default setting. Not verified here.

## Related

- [[concepts/userspace-kernel]]
- [[concepts/kernel-boundary]]
- [[tools/docker]]
- [[tools/firecracker]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
