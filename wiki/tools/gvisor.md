gVisor is an open-source application kernel written in Go that runs in user space and provides sandboxed isolation for containers and agent workloads.

## What it is

- Per the post, gVisor is "an open-source application kernel written in Go that runs in user space to provide strong sandboxed isolation for containers and AI/agentic workloads" ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- Its central component is the Sentry. Filesystem work can go to a separate Gofer process ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## What the blog says

- gVisor intercepts system calls and decides whether and how they reach the host kernel ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- The Directfs option lets the Gofer expose host-backed filesystem trees and descriptors to the Sentry. Without it, the two communicate through another filesystem protocol ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- The same container image and OCI-style setup can run under gVisor, which changes which component implements Linux interfaces and therefore what application behavior is available ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- The post recommends checking compatibility and measuring high-volume filesystem, thread, and network work ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## Version-specific claims

- None. The post gives no gVisor version, and it does not say whether Directfs is on by default.

## Related

- [[concepts/userspace-kernel]]
- [[tools/docker]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
