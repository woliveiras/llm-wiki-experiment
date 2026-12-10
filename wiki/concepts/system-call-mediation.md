System call mediation is the question of which component first receives and interprets a process's system calls, used by the blog as the axis for comparing sandboxes, containers, gVisor, and VMs.

## Definition

A process reaches files, sockets, and other processes through system calls; the kernel resolves and checks them against the process's identity and policy. "Isolation depends on which kernel an operation reaches and which software is allowed to interpret or forward it." ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])

## What the blog says

- Host sandbox: calls reach the host kernel, which applies the process's policy. Conventional container: calls reach the runtime host's kernel through a namespaced view. gVisor: the userspace Sentry receives them first. VM or microVM: the guest kernel receives them, and the virtualization layer bridges I/O. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- In gVisor and in a VM, the test "still makes the original system call," but the host kernel is no longer the first component to interpret it. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- A kernel call can be satisfied inside the receiver or delegated to hardware, a virtual device, or another userspace component, so the dotted paths to the host are optional. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- Mediation alone does not decide exposure: mounts, shares, forwarded ports, and credentials decide which host resources remain reachable. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- The Codex post applies the same split: Bubblewrap and conventional containers leave calls to the host kernel; gVisor's Sentry or a microVM's guest kernel handles them. ([[posts/how-codex-sandboxes-local-commands]])

## Tensions and open questions

> Maintainer note: the concept name is mine. The post frames it as "who receives the system call" and "which kernel interprets it" without naming the idea.

> Maintainer note: this axis complements the execution-boundaries post's mechanism list (namespaces, capabilities, cgroups, seccomp) in [[concepts/container-boundary]], which describes how one kernel restricts a process rather than which kernel receives the call.

## Related

- [[concepts/process-sandbox]]
- [[concepts/container-boundary]]
- [[concepts/virtual-machine-boundary]]
- [[tools/gvisor]]
- [[tools/firecracker]]
- [[tools/bubblewrap]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
- [[posts/how-codex-sandboxes-local-commands]]
