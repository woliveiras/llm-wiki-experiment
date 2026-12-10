# Index

Catalog of every wiki page. Read this first.

## Posts

- [[posts/how-codex-sandboxes-local-commands]] — Codex profiles, approval policies, and OS backends bound a launched process and its descendants, not the workspace
- [[posts/how-much-autonomy-should-an-ai-agent-have]] — splits capability, authority, and autonomy; per-decision limits in a delegation contract, measured against a fixed workflow
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]] — follows a file read and network call through host sandbox, container, gVisor, and microVM; isolation depends on what stays shared
- [[posts/human-approval-agent-workflows-evidence]] — studies on human approval in agent workflows; argues for decision-first oversight over counting approvals
- [[posts/running-a-bot-without-access-to-personal-files]] — isolates an agent CSV task in a Lima VM, checks routes back to the host; isolation must match files, network, sessions, and provider
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]] — compares six AI coding tools by cost per accepted task, not monthly price; proposes a pilot

## Concepts

- [[concepts/agent-autonomy]] — decisions an agent may make without another human decision, set per decision; distinct from capability and authority
- [[concepts/agent-harness]] — layer (runtime) around a model adding context, tools, permissions, retries, state; distinct from model and subscription
- [[concepts/approval-policy]] — Codex setting deciding whether an action is authorized now, separate from what the sandbox permits
- [[concepts/authenticated-session]] — signed-in browser profile, connector, or token that lets an agent act as the user, even inside a VM
- [[concepts/coding-agent-pilot]] — small fixed-setup trial on your own task families to measure cost per accepted task
- [[concepts/cost-per-accepted-task]] — subscription, usage, infrastructure, and human time divided by accepted tasks
- [[concepts/delegated-work-evaluation]] — verified outcomes, authorization path, and cost of autonomy measured over all in-scope requests
- [[concepts/delegation-contract]] — owned, enforceable scope, actions, approvals, evidence, limits, and stop conditions for an agent
- [[concepts/execution-authority-accountability]] — split of responsibility into who performs, who decides, and who answers for outcomes
- [[concepts/execution-boundary]] — restrictions applied to a launched process and inheriting descendants, not to every process sharing the repo
- [[concepts/fixed-workflow-baseline]] — code-selected path built first; agent discretion kept only where it improves verified outcomes
- [[concepts/human-oversight-of-agents]] — where and how people take part in agent workflows, from before implementation to after release
- [[concepts/idempotent-retry]] — retries reuse the original operation identity; unknown outcomes are reconciled, not re-run
- [[concepts/linux-container]] — process on the runtime's kernel with a namespaced, mounted view of the host
- [[concepts/model-provider-data-exposure]] — task input reaching a remote model provider even when the answer is correct
- [[concepts/per-action-approval]] — agent waits for a human decision before every covered action
- [[concepts/permission-policy]] — rules that allow, block, or ask on agent actions
- [[concepts/permission-profile]] — Codex's named filesystem and network rules enforced on a launched command
- [[concepts/plan-approval]] — person approves the agent's proposed plan before it starts
- [[concepts/process-sandbox]] — OS-enforced rules restricting a process where it already runs, on the host kernel
- [[concepts/prompt-injection]] — text in content an agent reads treated as an instruction; indirect via pages or documents
- [[concepts/review-habituation]] — repeated review exposure possibly lowering attention per decision
- [[concepts/risk-based-escalation]] — agent proceeds within boundaries; a mechanism calls a person for risky or out-of-scope actions
- [[concepts/shared-host-resources]] — mounts, ports, credentials, and other resources a setup leaves reachable from an isolated workload
- [[concepts/system-call-mediation]] — how system calls are received and checked, and which component interprets them first
- [[concepts/task-scoped-access]] — only the files, accounts, routes, and time a task needs; e.g. one file copy in a disposable guest
- [[concepts/virtual-machine-isolation]] — guest kernel plus virtual hardware bridged by a hypervisor or VMM; includes microVMs

## Tools

- [[tools/bubblewrap]] — unprivileged Linux sandbox using namespaces and seccomp; Codex's Linux backend
- [[tools/claude-code]] — Anthropic coding agent across terminal, IDE, app, and cloud environments
- [[tools/codex]] — OpenAI coding agent that runs local commands in a host process sandbox
- [[tools/cursor]] — AI editor with project agent, cloud execution, and browser artifacts
- [[tools/docker-desktop]] — runs Linux containers inside a Linux VM on macOS
- [[tools/firecracker]] — KVM-based microVM with a minimal VMM
- [[tools/gemini-cli-and-antigravity]] — Google coding-agent route; Gemini CLI transitioning to Antigravity CLI
- [[tools/github-copilot]] — GitHub AI assistant; blog frames its case as organizational fit
- [[tools/gvisor]] — userspace application kernel (Sentry and Gofer) between containers and the host kernel
- [[tools/lima]] — Mac VM manager; blog uses vz, plain mode, and disabled host loopback to host an agent
- [[tools/microsoft-execution-container]] — MXC, native Windows process isolation Codex is moving to
- [[tools/openbot]] — Nightly Labs agent workspace with full-access mode, run as a self-hosted server in the blog
- [[tools/opencode]] — open-source agent with BYOK, local runtimes, or Console gateway
- [[tools/seatbelt]] — macOS sandbox Codex invokes through sandbox-exec

## Sources

- [[sources/agache-2020-firecracker-nsdi]] — Agache et al., Firecracker paper (NSDI '20, published)
- [[sources/anthropic-2024-building-effective-agents]] — Anthropic, Building effective AI agents (engineering article, 2024-12-19)
- [[sources/anthropic-2026-demystifying-evals-ai-agents]] — Anthropic, Demystifying evals for AI agents (engineering article, 2026-01-09)
- [[sources/anthropic-2026-measuring-agent-autonomy]] — Anthropic telemetry on agent autonomy (industry research, 2026-02-18)
- [[sources/anthropic-claude-code-pricing-docs]] — Anthropic, Claude plans and Claude Code docs (accessed 2026-11-25)
- [[sources/becker-2025-early-2025-ai-developer-productivity]] — Becker et al., METR study of AI and experienced OSS developers (arXiv preprint v2)
- [[sources/bolin-2026-inside-the-codex-sandbox]] — Bolin, Inside the Codex sandbox (OpenAI engineering article, 2026-11-18)
- [[sources/chen-2026-comparing-human-oversight-strategies]] — Chen et al., four oversight strategies for computer-use agents (arXiv preprint v2)
- [[sources/cui-2026-effects-generative-ai-high-skilled-work]] — Cui et al., three Copilot field experiments (Management Science, 2026)
- [[sources/cursor-pricing-docs]] — Cursor pricing, models, and cloud agent docs (accessed 2026-11-25)
- [[sources/docker-desktop-networking]] — Docker Desktop networking docs
- [[sources/docker-engine-security]] — Docker Engine security docs
- [[sources/featonby-2021-making-retries-safe-idempotent-apis]] — Featonby, idempotent APIs and safe retries (Amazon Builders' Library, 2021-01-15)
- [[sources/firecracker-design]] — Firecracker project design doc
- [[sources/github-copilot-plans-docs]] — GitHub, Copilot plans and pricing docs (accessed 2026-11-25)
- [[sources/google-ai-antigravity-docs]] — Google AI and Antigravity plan and feature docs (accessed 2026-11-25)
- [[sources/gvisor-filesystem]] — gVisor user guide, filesystem
- [[sources/gvisor-intro-security]] — gVisor architecture guide, security introduction
- [[sources/gvisor-performance-guide]] — gVisor architecture guide, performance
- [[sources/lima-v2-3-0-docs]] — Lima v2.3.0 release notes, config reference, plain mode and user-mode network docs (2026-11-06)
- [[sources/linux-kernel-seccomp-bpf]] — Linux kernel docs, seccomp BPF
- [[sources/lyalin-2026-gemini-cli-to-antigravity-cli]] — Lyalin and Mullen, Gemini CLI to Antigravity CLI announcement (2026-05-19)
- [[sources/metr-2026-changing-developer-productivity-experiment]] — METR, follow-up experiment design update (2026-02-24)
- [[sources/nightly-labs-openbot-deployment-docs-v0-81-0]] — OpenBot self-hosted, hosted, web client docs and installer, v0.81.0 (2026-11-27)
- [[sources/nightly-labs-openbot-policies-v0-81-0]] — OpenBot security policy, privacy, and README, v0.81.0 (2026-11-27)
- [[sources/oci-runtime-spec-linux-config-v1-3-0]] — OCI Runtime Spec Linux configuration, v1.3.0 (2025-11-04)
- [[sources/openai-2026-auto-review-agent-actions]] — OpenAI auto-review of agent actions (industry research, 2026-04-30)
- [[sources/openai-agent-approvals-security-docs]] — OpenAI, Agent approvals & security (product docs, accessed 2026-11-23)
- [[sources/openai-codex-cli-release-0-171-0]] — OpenAI, Codex CLI release 0.171.0 notes (2026-11-20)
- [[sources/openai-codex-permissions-docs]] — OpenAI, Permissions (product docs, accessed 2026-11-23)
- [[sources/openai-codex-pricing-docs]] — OpenAI pricing, Plus, worktrees, and cloud environments docs (accessed 2026-11-25)
- [[sources/openbot-advisory-ghsa-x95w-7q8q-gwx5]] — OpenBot advisory on authenticated browser tabs, fixed in 0.74.0 (2026-11-26)
- [[sources/opencode-docs]] — OpenCode intro, Go, and providers docs (accessed 2026-11-25)
- [[sources/owasp-2025-llm01-prompt-injection]] — OWASP Top 10 for LLM Applications 2025, LLM01 Prompt Injection
- [[sources/owasp-2025-llm06-excessive-agency]] — OWASP Top 10 for LLM Applications 2025, LLM06 Excessive Agency
- [[sources/parasuraman-2000-types-levels-human-interaction-automation]] — Parasuraman, Sheridan, Wickens, types and levels of automation (IEEE SMC-A, 2000, published)
- [[sources/park-2026-work-behind-delegation]] — Park et al., framework for supervising coding agents (arXiv, under review)
- [[sources/willison-2025-parallel-coding-agent-lifestyle]] — Willison, parallel coding agents (practitioner account, 2025-10-05)
- [[sources/yan-2026-user-authored-permission-policies]] — Yan, user-authored permission policies vs. agent overreach (arXiv preprint v1)
- [[sources/yao-2025-tau-bench]] — Yao et al., τ-bench tool-agent-user benchmark (ICLR 2025, published)
- [[sources/yu-2026-habituation-at-the-gate]] — Yu et al., habituation in human review of agent PRs (KDD 2026 workshop, accepted)
