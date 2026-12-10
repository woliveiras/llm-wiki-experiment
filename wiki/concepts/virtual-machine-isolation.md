Isolation by running the workload on a guest kernel with virtual hardware, with a hypervisor or VMM bridging I/O to the host; includes microVMs.

## Definition

A VM gives the workload a guest kernel that owns its virtual filesystem and devices. A **microVM** is a VM with a smaller device model and a narrower boot surface ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## What the blog says

- The guest kernel does not receive the host's mounts, process table, or network interfaces unless the setup explicitly exposes them ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- File-backed I/O goes through the virtual hardware model to the hypervisor or VMM, which decides how to implement it (block device, host file, remote volume, other storage) ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- Network interfaces can join an isolated virtual network or route through NAT and host forwarding ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- The host defines the initial disk, memory, CPU, devices, network, and secrets, and can share a directory, map a service or credential, or deny all host mounts ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- Isolation is stronger than a conventional container only when the configuration removes those paths from the guest ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- The virtualization layer is itself software with an attack surface ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- The virtual boundary is more useful with a small image, minimal devices and data, and explicit allowance of networking and credentials ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## Tensions and open questions

- A stronger kernel boundary can be undone by configuration: a writable share, a forwarded port, or a mounted credential ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## Related

- [[concepts/linux-container]]
- [[concepts/shared-host-resources]]
- [[concepts/system-call-mediation]]
- [[tools/firecracker]]
- [[tools/docker-desktop]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
