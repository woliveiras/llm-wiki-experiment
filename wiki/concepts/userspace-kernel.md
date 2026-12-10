A userspace kernel is a kernel implementation that runs as an ordinary process and satisfies or forwards an application's system calls, so the host kernel sees a narrower set of requests.

## Definition

Software that implements an application's Linux interfaces outside the host kernel. It decides which calls it can satisfy from its own state and which it forwards to the host, under its own access checks. gVisor's Sentry is the example the post uses. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])

## What the blog says

- gVisor intercepts the test's Linux system calls and redirects them to gVisor, which decides whether and how to call the host kernel. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- The Sentry implements Linux application interfaces and keeps process state itself: threads, file descriptors, virtual memory, process tables, and network connections. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- The Sentry can answer a call such as `getpid()` from its process model. For `open()`, it resolves the path in the sandbox's virtual filesystem and applies its own access checks. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- The Sentry can satisfy a read from memory, call the host kernel on a restricted path, or hand filesystem work to the Gofer. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- There are two policy points. Mounts decide which host trees the Gofer exposes, and the Sentry decides whether the application can use them. The host kernel still limits what gVisor can request. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- With Directfs enabled, the Gofer exposes host-backed trees and descriptors that the Sentry uses. Without it, the two communicate through another filesystem protocol. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- A tool can depend on a call or filesystem behavior that gVisor does not implement identically. Filesystem access, thread creation, and network calls make the extra boundary visible in performance. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])

## Tensions and open questions

> Maintainer note: The post does not say how many host calls Directfs removes, and it gives no measurement of the overhead of the extra layer. Not determined.

> Maintainer note: The claim that the host kernel sees a more restricted client rests on the post's reading of the gVisor documentation, which was not fetched. Not verified here.

## Related

- [[tools/gvisor]]
- [[concepts/kernel-boundary]]
- [[concepts/microvm]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
