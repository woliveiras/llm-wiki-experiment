# Index

Catalog of every wiki page. Read this first.

## Posts

- [[posts/how-codex-sandboxes-local-commands]] — Codex profiles, approval policies, and OS backends bound a launched process and its descendants, not the workspace
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]] — follows a file read and network call through host sandbox, container, gVisor, and microVM; isolation depends on what stays shared
- [[posts/human-approval-agent-workflows-evidence]] — studies on human approval in agent workflows; argues for decision-first oversight over counting approvals

## Concepts

- [[concepts/approval-policy]] — Codex setting deciding whether an action is authorized now, separate from what the sandbox permits
- [[concepts/execution-authority-accountability]] — split of responsibility into who performs, who decides, and who answers for outcomes
- [[concepts/execution-boundary]] — restrictions applied to a launched process and inheriting descendants, not to every process sharing the repo
- [[concepts/human-oversight-of-agents]] — where and how people take part in agent workflows, from before implementation to after release
- [[concepts/linux-container]] — process on the runtime's kernel with a namespaced, mounted view of the host
- [[concepts/per-action-approval]] — agent waits for a human decision before every covered action
- [[concepts/permission-profile]] — Codex's named filesystem and network rules enforced on a launched command
- [[concepts/permission-policy]] — rules that allow, block, or ask on agent actions
- [[concepts/plan-approval]] — person approves the agent's proposed plan before it starts
- [[concepts/process-sandbox]] — OS-enforced rules restricting a process where it already runs, on the host kernel
- [[concepts/review-habituation]] — repeated review exposure possibly lowering attention per decision
- [[concepts/risk-based-escalation]] — agent proceeds within boundaries; a mechanism calls a person for risky or out-of-scope actions
- [[concepts/shared-host-resources]] — mounts, ports, credentials, and other resources a setup leaves reachable from an isolated workload
- [[concepts/system-call-mediation]] — how system calls are received and checked, and which component interprets them first
- [[concepts/virtual-machine-isolation]] — guest kernel plus virtual hardware bridged by a hypervisor or VMM; includes microVMs

## Tools

- [[tools/bubblewrap]] — unprivileged Linux sandbox using namespaces and seccomp; Codex's Linux backend
- [[tools/codex]] — OpenAI coding agent that runs local commands in a host process sandbox
- [[tools/docker-desktop]] — runs Linux containers inside a Linux VM on macOS
- [[tools/firecracker]] — KVM-based microVM with a minimal VMM
- [[tools/gvisor]] — userspace application kernel (Sentry and Gofer) between containers and the host kernel
- [[tools/microsoft-execution-container]] — MXC, native Windows process isolation Codex is moving to
- [[tools/seatbelt]] — macOS sandbox Codex invokes through sandbox-exec

## Sources

- [[sources/agache-2020-firecracker-nsdi]] — Agache et al., Firecracker paper (NSDI '20, published)
- [[sources/anthropic-2026-measuring-agent-autonomy]] — Anthropic telemetry on agent autonomy (industry research, 2026-02-18)
- [[sources/bolin-2026-inside-the-codex-sandbox]] — Bolin, Inside the Codex sandbox (OpenAI engineering article, 2026-11-18)
- [[sources/chen-2026-comparing-human-oversight-strategies]] — Chen et al., four oversight strategies for computer-use agents (arXiv preprint v2)
- [[sources/docker-desktop-networking]] — Docker Desktop networking docs
- [[sources/docker-engine-security]] — Docker Engine security docs
- [[sources/firecracker-design]] — Firecracker project design doc
- [[sources/gvisor-filesystem]] — gVisor user guide, filesystem
- [[sources/gvisor-intro-security]] — gVisor architecture guide, security introduction
- [[sources/gvisor-performance-guide]] — gVisor architecture guide, performance
- [[sources/linux-kernel-seccomp-bpf]] — Linux kernel docs, seccomp BPF
- [[sources/oci-runtime-spec-linux-config-v1-3-0]] — OCI Runtime Spec Linux configuration, v1.3.0 (2025-11-04)
- [[sources/openai-agent-approvals-security-docs]] — OpenAI, Agent approvals & security (product docs, accessed 2026-11-23)
- [[sources/openai-codex-cli-release-0-171-0]] — OpenAI, Codex CLI release 0.171.0 notes (2026-11-20)
- [[sources/openai-codex-permissions-docs]] — OpenAI, Permissions (product docs, accessed 2026-11-23)
- [[sources/openai-2026-auto-review-agent-actions]] — OpenAI auto-review of agent actions (industry research, 2026-04-30)
- [[sources/park-2026-work-behind-delegation]] — Park et al., framework for supervising coding agents (arXiv, under review)
- [[sources/yan-2026-user-authored-permission-policies]] — Yan, user-authored permission policies vs. agent overreach (arXiv preprint v1)
- [[sources/yu-2026-habituation-at-the-gate]] — Yu et al., habituation in human review of agent PRs (KDD 2026 workshop, accepted)
