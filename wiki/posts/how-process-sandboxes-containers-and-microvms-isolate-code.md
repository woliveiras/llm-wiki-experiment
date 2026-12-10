Post (2026-11-23) that follows one file read and one network call through a host sandbox, a Linux container, gVisor, and a microVM to show where isolation is enforced.

## Claim

Isolation is not determined only by the technology wrapping a process. It depends on which component receives the system call, which kernel interprets it, and which host resources the setup exposes, so the useful question is what remains shared for each resource the workload needs ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## Key points

- Metadata: title "Code Isolation in Sandboxes, Containers, and MicroVMs", published 2026-11-23, tags ai-agents, security, architecture, docker ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- Continues the post on execution boundaries for coding agents, reusing its Docker example: a Git worktree mounted at `/workspace`, so a test that rewrites a fixture changes the host checkout ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- Running example: an agent runs `pnpm test`; a test opens a fixture and connects to a service on `127.0.0.1` ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- Defines process, system call, kernel, and host; the host depends on which boundary is being discussed ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- A process tree does not imply isolation; a parent can usually control a child unless a boundary restricts it ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- Host sandbox: the process stays on the host kernel and the OS checks each operation against a policy that can also cover subprocesses ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- Linux container: same kernel as the runtime, different view through namespaces and mounts, plus seccomp and cgroups ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- Inside a container's network namespace, `127.0.0.1` is the container's loopback; a host service needs an explicit route, port, or forwarding rule ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- gVisor's Sentry receives the system calls first and may delegate filesystem work to the Gofer ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- VM and microVM: a guest kernel owns virtual devices; the hypervisor or VMM decides how I/O reaches the host ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- Writable shares, forwarded ports, and mounted credentials carry risk across any of these boundaries ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- Practical advice: list resources (SDK, checkout, fixture, package registry, credential) and decide whether each is allowed, mounted, copied, or denied ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- Includes a Mermaid diagram of the four file-read paths ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

> Maintainer note: The intro says the comparison will be used "to explain how Codex sandboxes local commands", but the body only points to a separate post for that. Codex details are not in this post; see [[posts/how-codex-sandboxes-local-commands]].

## Concepts and tools

- [[concepts/process-sandbox]]
- [[concepts/linux-container]]
- [[concepts/virtual-machine-isolation]]
- [[concepts/system-call-mediation]]
- [[concepts/shared-host-resources]]
- [[tools/gvisor]]
- [[tools/firecracker]]
- [[tools/docker-desktop]]
- [[tools/codex]]
- [[tools/bubblewrap]]
- [[concepts/execution-boundary]]

## External sources cited

- [[sources/bolin-2026-inside-the-codex-sandbox]]
- [[sources/oci-runtime-spec-linux-config-v1-3-0]]
- [[sources/linux-kernel-seccomp-bpf]]
- [[sources/docker-engine-security]]
- [[sources/docker-desktop-networking]]
- [[sources/gvisor-intro-security]]
- [[sources/gvisor-filesystem]]
- [[sources/gvisor-performance-guide]]
- [[sources/agache-2020-firecracker-nsdi]]
- [[sources/firecracker-design]]

> Maintainer note: The post lists all references only under `## References`; none is linked inline near a specific claim. The "Used to support" sections on source pages are therefore inferred from topic match.

## Related posts

- [[posts/coding-agent-execution-boundaries]] — earlier post this one continues; it covered what stays shared when an agent runs from its own Git worktree ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- [[posts/how-codex-sandboxes-local-commands]] — follow-up that runs `cat` and a network probe under different Codex profiles ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- [[posts/running-a-bot-without-access-to-personal-files]] — later post that reuses the file read and network connection to choose an isolation option for an agent CSV task ([[posts/running-a-bot-without-access-to-personal-files]]).

> Maintainer note: [[posts/how-codex-sandboxes-local-commands]] is now ingested; [[posts/coding-agent-execution-boundaries]] is still dangling. The description above (running `cat` and a network probe under different profiles) does not match the ingested post, which has no such experiment. Kept as this post states it.
