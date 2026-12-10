# Index

Catalog of every wiki page. Read this first.

## Posts

- [[posts/how-codex-sandboxes-local-commands]] — Post separating Codex's permission profile, approval policy, and platform backend, and the processes a command's sandbox does not cover (2026-11-23)
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]] — Post following a file read through a host sandbox, Linux container, gVisor, and microVM (2026-11-23)
- [[posts/human-approval-agent-workflows-evidence]] — Post on what recent studies show about human approval in agent workflows (2026-10-22)

## Concepts

- [[concepts/approval-evidence]] — An approval records a decision, not the evidence the approver checked
- [[concepts/approval-policy]] — Decides whether an action is authorized now; separate from the OS sandbox
- [[concepts/automated-review]] — Using a model or agent to review or escalate other agents' actions
- [[concepts/developer-intervention-points]] — Workflow stages where a developer can examine evidence or decide
- [[concepts/execution-authority-accountability]] — Separating who executes, who has authority, and who is accountable
- [[concepts/execution-boundary-scope]] — Which processes a sandbox policy covers; repository state can carry effects across processes
- [[concepts/human-oversight-strategies]] — Approval for every action, risk-based escalation, and plan approval
- [[concepts/least-privilege-boundary]] — Grant a sandboxed process only the specific resources it needs, found from the process and resource
- [[concepts/linux-container-isolation]] — Containers share the host kernel; namespaces, mounts, and filters change the view
- [[concepts/microvm-isolation]] — A VM has its own guest kernel; the hypervisor controls host-side I/O
- [[concepts/permission-profile]] — Named or custom rules for what a launched process may access once authorized
- [[concepts/process-sandbox]] — A policy attached to a process that stays on the host kernel
- [[concepts/resource-exposure]] — Mounts, ports, credentials, and routes decide what stays shared
- [[concepts/review-habituation]] — Repeated review leading to more approvals and fewer comments
- [[concepts/risk-based-escalation]] — Agent proceeds within boundaries and calls a person only for flagged actions
- [[concepts/userspace-kernel]] — An application kernel in user space that intercepts system calls before the host kernel

## Tools

- [[tools/bubblewrap]] — Linux sandboxing utility; the Linux backend for Codex local commands
- [[tools/codex]] — Agent product whose local commands run under a profile, an approval policy, and a platform backend
- [[tools/docker]] — Container runtime; Docker Desktop runs Linux containers in a Linux VM on macOS
- [[tools/firecracker]] — Open source microVM technology on Linux KVM
- [[tools/gvisor]] — Open source user-space application kernel for containers and agent workloads
- [[tools/seatbelt]] — macOS policy mechanism; Codex runs commands through sandbox-exec with a Seatbelt policy

## Sources

- [[sources/agache-2020-firecracker]] — Agache et al., "Firecracker: Lightweight Virtualization for Serverless Applications" (NSDI '20, 2020)
- [[sources/bolin-2026-inside-codex-sandbox]] — Bolin, "Inside the Codex sandbox" (OpenAI engineering article, 2026-11-18)
- [[sources/chen-2026-comparing-human-oversight-strategies]] — Chen et al., arXiv 2604.04918: oversight strategies for computer-use agents
- [[sources/docker-desktop-networking]] — Docker, "Networking on Docker Desktop" (documentation, date not listed)
- [[sources/docker-engine-security]] — Docker, "Docker Engine security" (documentation, date not listed)
- [[sources/firecracker-design]] — Firecracker project, "Firecracker Design" (design documentation, date not listed)
- [[sources/gvisor-filesystem-guide]] — gVisor project, "Filesystem" (user guide, date not listed)
- [[sources/gvisor-intro-security]] — gVisor project, "Introduction to gVisor security" (architecture guide, date not listed)
- [[sources/gvisor-performance-guide]] — gVisor project, "Performance Guide" (architecture guide, date not listed)
- [[sources/linux-kernel-seccomp-filter]] — Linux kernel, "Seccomp BPF" (userspace API documentation, date not listed)
- [[sources/mccain-2026-measuring-agent-autonomy]] — Anthropic, "Measuring AI agent autonomy in practice" (2026-02-18)
- [[sources/oci-2025-linux-container-configuration]] — Open Container Initiative, "Linux Container Configuration" (OCI Runtime Specification 1.3.0, 2025-11-04)
- [[sources/openai-agent-approvals-security]] — OpenAI, "Agent approvals & security" (product documentation, accessed 2026-11-23)
- [[sources/openai-codex-release-0-171-0]] — OpenAI, "Release 0.171.0" (Codex CLI release notes, 2026-11-20)
- [[sources/openai-permissions-docs]] — OpenAI, "Permissions" (product documentation, accessed 2026-11-23)
- [[sources/park-2026-the-work-behind-delegation]] — Park et al., arXiv 2609.24234 (under review): work behind delegating to coding agents
- [[sources/trebacz-2026-auto-review-agent-actions]] — OpenAI, "Auto-review of agent actions without synchronous human oversight" (2026-04-30)
- [[sources/yan-2026-user-authored-permission-policies]] — Yan, arXiv 2608.27443: user-authored permission policies for agents
- [[sources/yu-2026-habituation-at-the-gate]] — Yu et al., arXiv 2606.22721 (accepted at KDD 2026 SE 3.0 workshop): habituation in agent code review
