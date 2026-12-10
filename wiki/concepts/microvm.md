A microVM is a virtual machine with a smaller device model and a narrower boot surface, which gives its workload a guest kernel behind a hypervisor boundary.

## Definition

A virtual machine built to provide only the devices a workload needs. The guest runs its own kernel, and a virtual machine monitor on the host implements the virtual devices and their connection to host resources. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])

## What the blog says

- A microVM is a virtual machine with a smaller device model and a narrower boot surface. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- The guest kernel owns the virtual filesystem and devices. It does not receive host mounts, the host process table, or host network interfaces unless the setup creates and exposes them. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- The host decides the VM's disk, memory, CPU, devices, network, and secrets. A disk can be backed by a host file, a block device, or a remote volume, and networking can be isolated or routed through NAT. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- Firecracker uses Linux KVM to run guest code and a monitor that provides only the needed devices. Its host process can be restricted by host sandbox controls, which adds a second, host-side layer. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]], [[tools/firecracker]])
- A microVM does not make every action safe. A writable host share, a forwarded port, a mounted credential, or the virtualization layer's own attack surface can each reopen access. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])

## Tensions and open questions

> Maintainer note: The two posts frame microVM security differently. This post describes Firecracker as built for "secure, multi-tenant" services. [[posts/coding-agent-execution-boundaries]] says a microVM is not a security level by itself. The wiki records both and does not decide between them.

> Maintainer note: Neither post measures what a VM boundary costs in startup time, memory, or disk. The coding-agent post lists those costs qualitatively.

> Maintainer note: The post's guest is a general-purpose Ubuntu VM run through Lima with Apple's `vz` backend. The post does not call it a microVM and does not describe the `vz` device model. This page's definition should not be applied to that guest without a check.

## Related

- [[tools/firecracker]]
- [[concepts/kernel-boundary]]
- [[concepts/userspace-kernel]]
- [[concepts/isolation-boundaries]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
- [[posts/coding-agent-execution-boundaries]]
- [[posts/running-a-bot-without-access-to-personal-files]]
- [[tools/lima]]
