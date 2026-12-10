A virtual machine boundary gives a workload its own guest kernel and virtual hardware, with the hypervisor deciding how guest I/O reaches the host; its strength depends on what the configuration still exposes.

## Definition

In a VM, the guest kernel owns the virtual filesystem and devices presented to the workload; it receives none of the host's mounts, process table, or network interfaces unless the virtualization setup creates and exposes them. File and network I/O travel through the virtual hardware model to a hypervisor or VMM that implements them on the host. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])

## What the blog says

- The host defines the VM's initial disk, memory, CPU, devices, network, and secrets, and can share a directory, map a service or credential, or give a fresh filesystem with no host mounts. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- A virtual disk can be backed by a block device, host file, remote volume, or other storage; a virtual NIC can join an isolated network or route through NAT and host forwarding. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- Isolation is stronger than a conventional container "only when the configuration removes those paths." ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- A writable share carries changes back, a forwarded port exposes a host service, a mounted credential authenticates beyond the VM, and the virtualization layer has its own attack surface. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- A microVM has a smaller device model and narrower boot surface; the host can sandbox the VMM process too. See [[tools/firecracker]]. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- The execution-boundaries post calls the VM or microVM the machine and kernel boundary, "an optimized VM design, not a security level," collapsible by writable shares, forwarded SSH agents, open networking, and production credentials. ([[posts/coding-agent-execution-boundaries]])
- A per-task VM differs from one shared VM under all containers (Docker Desktop's model). ([[posts/coding-agent-execution-boundaries]])
- A hands-on Lima VM shows the configuration work: `--plain` turns off host mounts and port forwarding, and separate settings disable host loopback, SSH agent forwarding, copied SSH public keys, and proxy variables. See [[tools/lima]]. ([[posts/running-a-bot-without-access-to-personal-files]])
- A separate guest kernel and disk give the bot a place to run its own tools and can be discarded; shared folders, host services, outbound connections, and signed-in accounts remain decisions you make. ([[posts/running-a-bot-without-access-to-personal-files]])
- Deleting the guest removes its disk but not actions that already left the VM (data sent to a model provider, delivered email). ([[posts/running-a-bot-without-access-to-personal-files]])

## Tensions and open questions

> Maintainer note: the two posts agree. The later post explains the mechanism (guest kernel, VMM device I/O) behind the earlier post's warning that a VM is not a security level by itself. Earlier VM claims also stay on [[concepts/container-boundary]].

> Maintainer note: the concept name is mine.

> Maintainer note: the laptop-agent post agrees with both earlier posts and turns their warning into a verification procedure (probe a host loopback marker from the guest before installing the agent).

## Related

- [[concepts/system-call-mediation]]
- [[concepts/container-boundary]]
- [[concepts/boundary-collapse]]
- [[concepts/isolation-boundaries]]
- [[tools/firecracker]]
- [[tools/docker]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
- [[posts/coding-agent-execution-boundaries]]
- [[tools/lima]]
- [[posts/running-a-bot-without-access-to-personal-files]]
