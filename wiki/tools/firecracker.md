Firecracker is an open source virtualization technology for microVMs, built on Linux KVM with a virtual machine monitor that exposes only the devices a workload needs.

## What it is

- Per the post, Firecracker is "an open source virtualization technology that is purpose-built" for secure, multi-tenant container and function-based services. It uses Linux KVM to run guest code, and its virtual machine monitor provides a narrow set of devices ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## What the blog says

- A Firecracker microVM has its own guest kernel. The Firecracker process on the host manages the guest's lifecycle and virtual devices ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- The host can restrict the Firecracker process with sandbox controls, which adds a host-side boundary to the guest kernel boundary ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- The post cites the NSDI '20 paper and Firecracker's design document in its references ([[sources/agache-2020-firecracker]], [[sources/firecracker-design]]).

## Version-specific claims

- None. The post gives no Firecracker version.

> Maintainer note: The body has no inline link to the NSDI '20 paper. The post's description of Firecracker is not linked to a source, so the wiki maps the paper to this description by topic.

## Related

- [[concepts/microvm-isolation]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
