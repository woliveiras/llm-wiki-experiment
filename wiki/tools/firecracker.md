Firecracker is a Linux/KVM microVM implementation. The post cites it as an example of a stronger, per-task machine boundary that is not available on every host OS.

## What it is

An open-source virtual machine monitor designed for lightweight microVMs running Linux guests on KVM. The post describes it as optimized VM design, not a security level. ([[posts/coding-agent-execution-boundaries]])

## What the blog says

- A microVM gives a guest its own kernel behind a hypervisor boundary. The post says it is not a security level by itself. ([[posts/coding-agent-execution-boundaries]])
- Firecracker is a Linux/KVM implementation for Linux guests. It is not a drop-in option on every OS. ([[posts/coding-agent-execution-boundaries]])
- Cursor's Cloud Agent runs in a dedicated managed Firecracker microVM. ([[posts/coding-agent-execution-boundaries]])
- Hypervisors and device emulation remain attack surfaces. Writable host shares, forwarded SSH agents, unrestricted networking, and production credentials can still undermine the boundary. ([[posts/coding-agent-execution-boundaries]])
- Firecracker uses Linux KVM to run guest code, with a virtual machine monitor that provides only the devices a workload needs. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- The Firecracker host process can itself be restricted by host sandbox controls. That adds a host-side layer to the guest kernel boundary. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])

> Maintainer note: This post describes Firecracker as built for "secure, multi-tenant" services. [[posts/coding-agent-execution-boundaries]] says a microVM is not a security level by itself. The two framings are kept side by side; see [[concepts/microvm]].

## Version-specific claims

- The post does not give a Firecracker version. The claim about Linux/KVM scope comes from the post's reading of the design document. Not verified here.

## Related

- [[tools/docker]]
- [[concepts/isolation-boundaries]]
- [[concepts/coordination-versus-containment]]
- [[posts/coding-agent-execution-boundaries]]
- [[tools/gvisor]]
- [[concepts/microvm]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
