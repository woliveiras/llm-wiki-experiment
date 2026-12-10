The kernel boundary is the point where a process's system call is received and interpreted, and which kernel (host, userspace, or guest) makes the decision.

## Definition

The receiver of a process's system calls and the kernel that interprets them. The post treats isolation as a question of which kernel an operation reaches and which software may interpret or forward it. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])

## What the blog says

- A process calls the operating system through system calls. The kernel mediates each call according to the process's identity and policy. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- In a host sandbox, the call stays with the host kernel, and a policy decides whether it proceeds. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- In a Linux container, the call goes to the runtime's host kernel, through a view shaped by namespaces and mounts. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- In gVisor, the call first goes to the Sentry. The Sentry can answer from its own state or make a restricted call to the host kernel. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]], [[concepts/userspace-kernel]])
- In a VM, the guest kernel handles the file call. Device I/O goes to the virtualization layer, which carries it out on the host. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]], [[concepts/microvm]])
- A host sandbox does not create a second kernel. A VM does, and the virtualization layer controls the boundary between guest and host. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])

## Tensions and open questions

> Maintainer note: The post uses "kernel" for the host kernel, the guest kernel, and the Sentry. It treats a userspace kernel as a kernel in its comparison. The wiki records that framing as stated and does not assess it.

> Maintainer note: The name "kernel boundary" and the question it organizes are the wiki's label for the post's comparison. The post frames its argument around the file-read path and its diagram, not this term.

## Related

- [[concepts/isolation-boundaries]]
- [[concepts/process-scoped-sandbox]]
- [[concepts/userspace-kernel]]
- [[concepts/microvm]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
