Firecracker is a Linux/KVM microVM implementation with a minimal device model, cited as the runtime behind Cursor's Cloud Agent.

## What it is

A Linux/KVM implementation for Linux guests, "rather than a drop-in option on every OS." ([[posts/coding-agent-execution-boundaries]])

## What the blog says

- A microVM is an optimized VM design, not a security level. ([[posts/coding-agent-execution-boundaries]])
- Cursor Cloud Agent runs in a dedicated managed Firecracker microVM; runtime, snapshot, network, and secret-retention policies still define the effective boundary. See [[tools/cursor]]. ([[posts/coding-agent-execution-boundaries]])
- Hypervisors and device emulation remain attack surfaces. ([[posts/coding-agent-execution-boundaries]])
- Firecracker is described as an open source virtualization technology purpose-built for secure, multi-tenant container and function-based services; it uses Linux KVM to run guest code and a VMM that provides only the devices a workload needs. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- The guest keeps its own kernel while the Firecracker process on the host manages lifecycle and virtual devices; the host can restrict that process too, combining host sandbox controls with the guest kernel boundary. See [[concepts/virtual-machine-boundary]]. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- A microVM is a VM with a smaller device model and narrower boot surface. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])

## Version-specific claims

- Cursor's use of Firecracker is as documented on August 15, 2026. ([[posts/coding-agent-execution-boundaries]])

## Related

- [[concepts/container-boundary]]
- [[concepts/isolation-boundaries]]
- [[tools/cursor]]
- [[sources/firecracker-design]]
- [[sources/firecracker-prod-host-setup]]
- [[sources/cursor-cloud-agent-security]]
- [[posts/coding-agent-execution-boundaries]]
- [[concepts/virtual-machine-boundary]]
- [[sources/agache-firecracker-nsdi20]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
