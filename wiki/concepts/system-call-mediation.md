How a process's requests to the operating system are received and checked, and which component interprets them first.

## Definition

A process does not usually talk to hardware directly; it makes system calls (or equivalent API calls), and the kernel mediates them according to the process's identity and policy ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## What the blog says

- A process is an execution context with an address space, threads, open file descriptors, credentials, resource limits, and kernel-defined capabilities ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- On `open()`, the kernel resolves the path, checks mount and file permissions, and returns a file descriptor ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- Isolation depends on which kernel an operation reaches and which software may interpret or forward it ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- Who receives the call differs by setup: host kernel with process policy (sandbox), runtime host kernel with container view (container), Sentry in userspace (gVisor), guest kernel (VM) ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- Codex's Linux backend applies seccomp filters to restrict networking system calls; under Bubblewrap the host kernel handles the calls, under gVisor the Sentry, in a microVM the guest kernel ([[posts/how-codex-sandboxes-local-commands]]).

## Tensions and open questions

- None stated in the post.

## Related

- [[concepts/process-sandbox]]
- [[concepts/linux-container]]
- [[concepts/virtual-machine-isolation]]
- [[tools/gvisor]]
- [[tools/bubblewrap]]
- [[sources/linux-kernel-seccomp-bpf]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
- [[posts/how-codex-sandboxes-local-commands]]
