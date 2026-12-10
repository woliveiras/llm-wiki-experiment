An application kernel that runs in user space and sits between a workload and the host kernel, implementing Linux interfaces itself, as gVisor does.

## Definition

- **Userspace kernel:** a component that intercepts the workload's system calls, keeps much of the process state itself, and decides whether a call reaches the host kernel ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## What the blog says

- In gVisor, a system call interception mechanism redirects the workload's calls to gVisor, and gVisor decides whether and how to use the host kernel ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- The Sentry keeps threads, file descriptors, virtual memory, process tables, and network connections. It can answer a call such as `getpid()` from its own model ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- Filesystem work can go to the Gofer, a separate process. With Directfs enabled, the Gofer exposes host-backed trees and descriptors to the Sentry. Without it, the two use another filesystem protocol ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- There are two policy boundaries. Mount rules decide which host trees the Gofer exposes, and the Sentry decides which operations are valid in its Linux process model ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- The same container image and OCI-style setup can run under gVisor, but behavior can differ where gVisor does not match Linux semantics. Filesystem, thread creation, and network calls are where the cost tends to show ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## Tensions and open questions

- The post gives no gVisor version and no measurements. Its compatibility and performance advice is qualitative ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

> Maintainer note: The post describes gVisor's Directfs as an option, not as a default. The wiki does not record which default applies, because the post gives no version and I did not check the gVisor docs.

## Related

- [[concepts/linux-container-isolation]]
- [[concepts/microvm-isolation]]
- [[tools/gvisor]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
