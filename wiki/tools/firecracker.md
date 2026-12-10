Firecracker is a Linux/KVM microVM implementation, cited as the runtime behind Cursor's Cloud Agent.

## What it is

A Linux/KVM implementation for Linux guests, "rather than a drop-in option on every OS." ([[posts/coding-agent-execution-boundaries]])

## What the blog says

- A microVM is an optimized VM design, not a security level. ([[posts/coding-agent-execution-boundaries]])
- Cursor Cloud Agent runs in a dedicated managed Firecracker microVM; runtime, snapshot, network, and secret-retention policies still define the effective boundary. See [[tools/cursor]]. ([[posts/coding-agent-execution-boundaries]])
- Hypervisors and device emulation remain attack surfaces. ([[posts/coding-agent-execution-boundaries]])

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
