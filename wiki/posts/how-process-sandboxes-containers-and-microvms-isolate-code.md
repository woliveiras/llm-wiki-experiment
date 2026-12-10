Blog post (2026-11-23) that follows a file read and a loopback connection through a host sandbox, a Linux container, gVisor, and a microVM, to show which component receives each call and which host resources each setup exposes.

## Claim

Isolation depends on which component receives a system call, which kernel interprets it, and which host resources the setup exposes, not only on the technology that wraps the process ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]). The post suggests starting from the resources a workload needs and asking what stays shared for each one, including writes and network connections ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## Key points

- A process reaches the kernel through system calls, and the kernel checks each one against the process's identity and policy ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- A host sandbox attaches a policy to a process that keeps running on the host kernel. Denied operations fail, and the policy can also cover subprocesses the process starts ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- In a Linux container, the process uses the host's kernel. Namespaces change its view of mounts, processes, and network interfaces, while seccomp filters and cgroups restrict system calls and resources ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- A container's `127.0.0.1` is its own loopback interface. A service on the host is reachable only through an explicit route, port, or forwarding rule ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- On macOS, Docker Desktop runs Linux containers inside a Linux VM. The containers share that VM's kernel, not the macOS kernel ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- gVisor's Sentry implements Linux interfaces in user space and decides whether a call reaches the host kernel. For some filesystem work, a separate Gofer process is in the path ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- A VM has its own guest kernel. The hypervisor decides how virtual device I/O is carried out on the host, so host shares and forwarded ports remain possible if the setup creates them ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- A microVM has a smaller device model. Firecracker uses Linux KVM and a virtual machine monitor, and the host can apply sandbox controls to the Firecracker process itself ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- The Docker example shows the trade-off. A mounted checkout gives the test direct access to a host-backed file, while a copy or a read-only mount changes what a write can affect ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- A tool can depend on a system call or filesystem behavior that gVisor does not implement with identical semantics. The post recommends checking compatibility and measuring high-volume operations, such as filesystem access, thread creation, and network calls ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## Concepts and tools

- [[concepts/linux-container-isolation]]
- [[concepts/microvm-isolation]]
- [[concepts/process-sandbox]]
- [[concepts/resource-exposure]]
- [[concepts/userspace-kernel]]
- [[tools/codex]]
- [[tools/docker]]
- [[tools/firecracker]]
- [[tools/gvisor]]

## External sources cited

- [[sources/agache-2020-firecracker]]
- [[sources/bolin-2026-inside-codex-sandbox]]
- [[sources/docker-desktop-networking]]
- [[sources/docker-engine-security]]
- [[sources/firecracker-design]]
- [[sources/gvisor-filesystem-guide]]
- [[sources/gvisor-intro-security]]
- [[sources/gvisor-performance-guide]]
- [[sources/linux-kernel-seccomp-filter]]
- [[sources/oci-2025-linux-container-configuration]]

## Related posts

- [[posts/human-approval-agent-workflows-evidence]]. Both posts are about controls on what an agent can do. This post covers technical containment, and the other covers human review of actions.
- [[posts/how-codex-sandboxes-local-commands]]. The companion post on Codex that this post's closing link points to. (Maintainer note: my synthesis. The link is the only connection the post makes to Codex.)
- [[posts/running-a-bot-without-access-to-personal-files]]. A later post that applies the same resource-by-resource check to one bot, one file, and a Lima VM, and adds accounts, tokens, and model providers. (Maintainer note: my synthesis. The bot-access post links to this one.)
- The post also links to a blog post that is not in the wiki: `/posts/coding-agent-execution-boundaries/`.

> Maintainer note: The post says it will use Codex "as one concrete example of this model," but the body gives no Codex mechanism. The companion post it links to is now ingested as [[posts/how-codex-sandboxes-local-commands]], so the Codex claims in the wiki no longer rest on the link alone.

> Maintainer note: The post uses "host" for three different things: the laptop running a host sandbox, the Linux VM that Docker Desktop runs on macOS, and the physical machine under a hypervisor. The concept pages keep the post's usage and name which host they mean.

> Maintainer note: The body contains no inline external links. The post lists nine references at the end, plus the NSDI paper for Firecracker. The mapping from each source to a claim in the wiki is my inference from topic, and the source pages say so.

> Maintainer note: The post gives no version for gVisor, Docker Desktop, or Firecracker, and it does not say which gVisor Directfs setting is the default. Treat the architecture claims as time-sensitive until checked against current documentation.

> Maintainer note: The post gives no measurements for gVisor overhead. Its performance advice is qualitative.
