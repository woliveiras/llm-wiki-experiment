# Index

Catalog of every wiki page. Read this first.

## Posts

- [[posts/how-codex-sandboxes-local-commands]] — Post separating Codex's permission profile, approval policy, and platform backend, and the processes a command's sandbox does not cover (2026-11-23)
- [[posts/how-much-autonomy-should-an-ai-agent-have]] — Post defining agent autonomy by decision, with a delegation contract, runtime checks, and verified-outcome measures (2026-12-10)
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]] — Post following a file read through a host sandbox, Linux container, gVisor, and microVM (2026-11-23)
- [[posts/human-approval-agent-workflows-evidence]] — Post on what recent studies show about human approval in agent workflows (2026-10-22)
- [[posts/running-a-bot-without-access-to-personal-files]] — Post on giving a bot one file, a Lima VM, and no personal accounts, with checks on each route back to the host (2026-11-28)
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]] — Post proposing cost per accepted task as the way to compare AI coding subscriptions, with six tools reviewed (2026-11-25)

## Concepts

- [[concepts/agent-autonomy]] — Autonomy as decisions an agent may make under application-enforced authority, separate from capability
- [[concepts/agent-harness]] — Model, harness, and subscription are separate; the harness can change results for the same model
- [[concepts/ambient-account-access]] — Authority an agent inherits from signed-in sessions, tokens, and forwarded credentials
- [[concepts/approval-evidence]] — An approval records a decision, not the evidence the approver checked
- [[concepts/approval-policy]] — Decides whether an action is authorized now; separate from the OS sandbox
- [[concepts/automated-review]] — Using a model or agent to review or escalate other agents' actions
- [[concepts/cost-per-accepted-task]] — Total workflow cost divided by accepted tasks, counting failed attempts and human review
- [[concepts/delegation-contract]] — Written scope, actions, approval, evidence, limits, and stop conditions that the application enforces
- [[concepts/developer-intervention-points]] — Workflow stages where a developer can examine evidence or decide
- [[concepts/execution-authority-accountability]] — Separating who executes, who has authority, and who is accountable
- [[concepts/execution-boundary-scope]] — Which processes a sandbox policy covers; repository state can carry effects across processes
- [[concepts/human-oversight-strategies]] — Approval for every action, risk-based escalation, and plan approval
- [[concepts/idempotent-retry]] — Retrying an external action under the original operation's identity so a repeat creates no second effect
- [[concepts/indirect-prompt-injection]] — Instructions in content an agent reads can change its next action
- [[concepts/least-privilege-boundary]] — Grant a sandboxed process only the specific resources it needs, found from the process and resource
- [[concepts/linux-container-isolation]] — Containers share the host kernel; namespaces, mounts, and filters change the view
- [[concepts/microvm-isolation]] — A VM has its own guest kernel; the hypervisor controls host-side I/O
- [[concepts/permission-profile]] — Named or custom rules for what a launched process may access once authorized
- [[concepts/process-sandbox]] — A policy attached to a process that stays on the host kernel
- [[concepts/productivity-evidence]] — Public productivity studies measure different things and give no single multiplier
- [[concepts/provider-data-disclosure]] — A correct answer does not show the input stayed private; the model provider may receive it
- [[concepts/resource-exposure]] — Mounts, ports, credentials, and routes decide what stays shared
- [[concepts/review-habituation]] — Repeated review leading to more approvals and fewer comments
- [[concepts/risk-based-escalation]] — Agent proceeds within boundaries and calls a person only for flagged actions
- [[concepts/userspace-kernel]] — An application kernel in user space that intercepts system calls before the host kernel
- [[concepts/verified-outcome-measurement]] — Grading agent work against the system of record over all in-scope requests

## Tools

- [[tools/bubblewrap]] — Linux sandboxing utility; the Linux backend for Codex local commands
- [[tools/claude-code]] — Anthropic's coding agent; plan prices as of 2026-11-25
- [[tools/codex]] — Agent product whose local commands run under a profile, an approval policy, and a platform backend
- [[tools/cursor]] — AI coding product with individual plans and a shared weekly model pool
- [[tools/docker]] — Container runtime; Docker Desktop runs Linux containers in a Linux VM on macOS
- [[tools/firecracker]] — Open source microVM technology on Linux KVM
- [[tools/gemini-cli-antigravity]] — Google's Gemini CLI and Antigravity surfaces, grouped in the cost post
- [[tools/github-copilot]] — GitHub's coding product; organizational fit and metered AI Credits
- [[tools/gvisor]] — Open source user-space application kernel for containers and agent workloads
- [[tools/lima]] — Linux VM tool; the bot-access post uses its `vz` backend and disables guest-to-host routes
- [[tools/openbot]] — Desktop workspace and self-hosted server for AI agents; the bot-access post's main example
- [[tools/opencode]] — Open-source coding agent with BYOK, local, and Console routes
- [[tools/seatbelt]] — macOS policy mechanism; Codex runs commands through sandbox-exec with a Seatbelt policy

## Sources

- [[sources/agache-2020-firecracker]] — Agache et al., "Firecracker: Lightweight Virtualization for Serverless Applications" (NSDI '20, 2020)
- [[sources/anthropic-building-effective-agents]] — Anthropic, "Building effective AI agents" (Engineering article, 2024-12-19)
- [[sources/anthropic-demystifying-evals-2026]] — Anthropic, "Demystifying evals for AI agents" (Engineering article, 2026-01-09)
- [[sources/anthropic-plans-docs]] — Anthropic, Claude plans and Claude Code documentation (product docs, accessed 2026-11-25)
- [[sources/becker-2025-measuring-early-2025-ai-productivity]] — Becker et al., arXiv 2507.09089v2: early-2025 AI and experienced developer productivity (preprint, revised 2025-07-25)
- [[sources/bolin-2026-inside-codex-sandbox]] — Bolin, "Inside the Codex sandbox" (OpenAI engineering article, 2026-11-18)
- [[sources/chen-2026-comparing-human-oversight-strategies]] — Chen et al., arXiv 2604.04918: oversight strategies for computer-use agents
- [[sources/cui-2026-generative-ai-high-skilled-work]] — Cui et al., "The Effects of Generative AI on High-Skilled Work" (Management Science, online 2026-02-27)
- [[sources/cursor-pricing-docs]] — Cursor, pricing and models documentation (product docs, accessed 2026-11-25)
- [[sources/docker-desktop-networking]] — Docker, "Networking on Docker Desktop" (documentation, date not listed)
- [[sources/docker-engine-security]] — Docker, "Docker Engine security" (documentation, date not listed)
- [[sources/featonby-2021-idempotent-apis]] — Featonby, "Making retries safe with idempotent APIs" (Amazon Builders' Library, 2021-01-15)
- [[sources/firecracker-design]] — Firecracker project, "Firecracker Design" (design documentation, date not listed)
- [[sources/gemini-cli-antigravity-transition-2026]] — Lyalin and Mullen, Google Developers Blog: Gemini CLI transition (2026-05-19)
- [[sources/github-copilot-plans-docs]] — GitHub, Copilot plans and billing documentation (product docs, accessed 2026-11-25)
- [[sources/google-ai-plans-docs]] — Google, AI plans and Antigravity documentation (product docs, accessed 2026-11-25)
- [[sources/gvisor-filesystem-guide]] — gVisor project, "Filesystem" (user guide, date not listed)
- [[sources/gvisor-intro-security]] — gVisor project, "Introduction to gVisor security" (architecture guide, date not listed)
- [[sources/gvisor-performance-guide]] — gVisor project, "Performance Guide" (architecture guide, date not listed)
- [[sources/lima-plain-mode-and-user-network]] — Lima project, "Plain mode" and "Default user-mode network" docs (undated)
- [[sources/lima-v2-3-0-release-and-config]] — Lima project, v2.3.0 release notes (November 6, 2026) and default configuration
- [[sources/linux-kernel-seccomp-filter]] — Linux kernel, "Seccomp BPF" (userspace API documentation, date not listed)
- [[sources/mccain-2026-measuring-agent-autonomy]] — Anthropic, "Measuring AI agent autonomy in practice" (2026-02-18)
- [[sources/metr-2026-developer-productivity-experiment-design]] — METR, research update on experiment design (institutional update, 2026-02-24)
- [[sources/oci-2025-linux-container-configuration]] — Open Container Initiative, "Linux Container Configuration" (OCI Runtime Specification 1.3.0, 2025-11-04)
- [[sources/openai-agent-approvals-security]] — OpenAI, "Agent approvals & security" (product documentation, accessed 2026-11-23)
- [[sources/openai-codex-release-0-171-0]] — OpenAI, "Release 0.171.0" (Codex CLI release notes, 2026-11-20)
- [[sources/openai-permissions-docs]] — OpenAI, "Permissions" (product documentation, accessed 2026-11-23)
- [[sources/openai-pricing-docs]] — OpenAI, ChatGPT and Codex pricing and help pages (product docs, accessed 2026-11-25)
- [[sources/openbot-advisory-ghsa-x95w-7q8q-gwx5]] — Sniezka1927, OpenBot advisory GHSA-x95w-7q8q-gwx5 (November 26, 2026; fixed in v0.74.0)
- [[sources/openbot-project-docs-v0-81-0]] — Nightly Labs, OpenBot policies, deployment docs, and installer at v0.81.0 (November 27, 2026)
- [[sources/opencode-docs]] — OpenCode, intro, Go, and providers documentation (product docs, accessed 2026-11-25)
- [[sources/owasp-llm01-prompt-injection]] — OWASP, LLM01:2025 Prompt Injection (2025 edition)
- [[sources/owasp-llm06-excessive-agency]] — OWASP, LLM06:2025 Excessive Agency (2025 edition)
- [[sources/parasuraman-2000-types-and-levels-automation]] — Parasuraman, Sheridan, and Wickens, types and levels of automation (IEEE SMC-A, 2000)
- [[sources/park-2026-the-work-behind-delegation]] — Park et al., arXiv 2609.24234 (under review): work behind delegating to coding agents
- [[sources/trebacz-2026-auto-review-agent-actions]] — OpenAI, "Auto-review of agent actions without synchronous human oversight" (2026-04-30)
- [[sources/willison-2025-parallel-coding-agents]] — Willison, "Embracing the parallel coding agent lifestyle" (practitioner account, 2025-10-05)
- [[sources/yan-2026-user-authored-permission-policies]] — Yan, arXiv 2608.27443: user-authored permission policies for agents
- [[sources/yao-2025-tau-bench]] — Yao et al., "τ-bench" (ICLR 2025 proceedings)
- [[sources/yu-2026-habituation-at-the-gate]] — Yu et al., arXiv 2606.22721 (accepted at KDD 2026 SE 3.0 workshop): habituation in agent code review
