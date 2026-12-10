# Log

Append-only record of ingest, query, and lint operations.

## [2026-12-10] ingest | Human Approval in Agent Workflows: What the Evidence Shows
- created: posts/human-approval-agent-workflows-evidence, concepts/human-oversight-of-agents, concepts/per-action-approval, concepts/risk-based-escalation, concepts/plan-approval, concepts/permission-policy, concepts/review-habituation, concepts/execution-authority-accountability, sources/chen-2026-comparing-human-oversight-strategies, sources/yan-2026-user-authored-permission-policies, sources/yu-2026-habituation-at-the-gate, sources/park-2026-work-behind-delegation, sources/anthropic-2026-measuring-agent-autonomy, sources/openai-2026-auto-review-agent-actions
- updated: index.md (first entries)
- notes: First ingest; wiki was empty. Post links to code-review-in-the-ai-era-we-need-to-change, not yet ingested (dangling link kept on purpose). No tool pages created: the post names no specific product beyond the cited organizations. Chen and Yan compare per-action approval against different alternatives; kept separate with a maintainer note rather than merged.

## [2026-12-10] ingest | Code Isolation in Sandboxes, Containers, and MicroVMs
- created: posts/how-process-sandboxes-containers-and-microvms-isolate-code, concepts/process-sandbox, concepts/linux-container, concepts/virtual-machine-isolation, concepts/system-call-mediation, concepts/shared-host-resources, tools/gvisor, tools/firecracker, tools/docker-desktop, tools/codex, sources/bolin-2026-inside-the-codex-sandbox, sources/oci-runtime-spec-linux-config-v1-3-0, sources/linux-kernel-seccomp-bpf, sources/docker-engine-security, sources/docker-desktop-networking, sources/gvisor-intro-security, sources/gvisor-filesystem, sources/gvisor-performance-guide, sources/agache-2020-firecracker-nsdi, sources/firecracker-design
- updated: concepts/permission-policy (cross-link to process-sandbox with maintainer note), index.md
- notes: Post filename slug differs from its title. All ten references appear only under References, never inline, so source "Used to support" mappings are inferred and flagged. Intro promises to explain Codex sandboxing but defers it to how-codex-sandboxes-local-commands (not ingested); coding-agent-execution-boundaries also not ingested; both dangling. seccomp, cgroups, namespaces, KVM folded into concept/tool pages rather than given their own. "Policy" (OS-level) vs. agent permission-policy kept separate with a note.
