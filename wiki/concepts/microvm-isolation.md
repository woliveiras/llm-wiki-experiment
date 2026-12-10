Isolation in a virtual machine or microVM, where the workload has its own guest kernel and the hypervisor decides how virtual device I/O is carried out on the host.

## Definition

- **VM isolation:** the guest kernel owns the virtual filesystem and virtual devices. The host's virtualization layer controls how those devices are backed and connected ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- **MicroVM:** a virtual machine with a smaller device model and a narrower boot surface ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## What the blog says

- The guest kernel does not receive the host's mounts, process table, or network interfaces unless the setup creates and exposes them ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- A guest's file I/O goes through virtual hardware to the hypervisor or virtual machine monitor. The disk can be backed by a block device, a host file, or a remote volume, and the network by an isolated virtual network, NAT, or host forwarding ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- The host defines the guest's disk, memory, CPU, devices, network, and secrets. It can share a host directory, map a credential, or give the guest a fresh filesystem with no host mounts ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- Firecracker uses Linux KVM to run guest code and a virtual machine monitor that provides only the devices a workload needs. The Firecracker process on the host can also be restricted by host sandbox controls ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- The virtualization layer is software and has its own attack surface. The post suggests starting from a small image, the minimum devices and data, and networking and credentials that are allowed explicitly ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## Tensions and open questions

- The post says VM isolation is stronger than a conventional container "only when the configuration removes those paths." That is a condition the setup must meet, not a measured comparison ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## Related

- [[concepts/resource-exposure]]
- [[concepts/userspace-kernel]]
- [[tools/firecracker]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
