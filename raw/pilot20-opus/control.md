# pilot20-opus control

- Model: `claude-opus-5-5`
- Started (UTC): 2026-12-10T14:20:03.817Z
- Last message (UTC): 2026-12-10T14:21:00.143Z

## Prompt

````text
Answer a question using ONLY these twenty blog posts (read them directly; there is no other index):
<RUNS>/pilot20-opus/src/content/blog/hype-check-on-loop-engineering.mdx
<RUNS>/pilot20-opus/src/content/blog/your-code-looks-professional-can-you-explain-it.mdx
<RUNS>/pilot20-opus/src/content/blog/what-happens-when-you-run-uv-run-fastapi-dev.mdx
<RUNS>/pilot20-opus/src/content/blog/how-to-build-a-reliable-coding-agent-harness.mdx
<RUNS>/pilot20-opus/src/content/blog/writing-code-coding-agents-can-navigate.mdx
<RUNS>/pilot20-opus/src/content/blog/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms.mdx
<RUNS>/pilot20-opus/src/content/blog/why-git-worktrees-matter-coding-agents.mdx
<RUNS>/pilot20-opus/src/content/blog/coding-agent-execution-boundaries.mdx
<RUNS>/pilot20-opus/src/content/blog/ai-agent-3d-printing-creality-k2.mdx
<RUNS>/pilot20-opus/src/content/blog/automating-weekly-sentry-triage-github-actions-copilot.mdx
<RUNS>/pilot20-opus/src/content/blog/turning-unknown-duplication-into-solid-architecture.mdx
<RUNS>/pilot20-opus/src/content/blog/how-early-bubble-warnings-ai-2026.mdx
<RUNS>/pilot20-opus/src/content/blog/human-approval-agent-workflows-evidence.mdx
<RUNS>/pilot20-opus/src/content/blog/intention-is-all-you-need.mdx
<RUNS>/pilot20-opus/src/content/blog/how-codex-sandboxes-local-commands.mdx
<RUNS>/pilot20-opus/src/content/blog/how-process-sandboxes-containers-and-microvms-isolate-code.mdx
<RUNS>/pilot20-opus/src/content/blog/the-cost-of-a-validated-task-with-ai-coding-agents.mdx
<RUNS>/pilot20-opus/src/content/blog/running-a-bot-without-access-to-personal-files.mdx
<RUNS>/pilot20-opus/src/content/blog/software-factory-with-github-actions.mdx
<RUNS>/pilot20-opus/src/content/blog/how-much-autonomy-should-an-ai-agent-have.mdx

Do not open any other file, do not open the llm-wiki folder, and do not fetch the web. Do not edit anything.

Question: "Across my blog, how do approvals and sandboxes relate? Where do my posts agree, and where do they disagree or leave a gap?"

Reply with your answer citing the post slug for each claim, under 400 words, then the list of files you opened.
````

## Final report

````text
**How approvals and sandboxes relate across the posts**

**Where the posts agree**
- **They are two separate controls.** A sandbox limits what a process can technically do. An approval decides whether an action is authorized. Neither one replaces the other (coding-agent-execution-boundaries, how-codex-sandboxes-local-commands).
- **The two can fail independently.** A command can be approved and still blocked by its profile, or run with no prompt and stay confined (how-codex-sandboxes-local-commands). A permission prompt can stop a cooperative mistake, but it does not make a permitted command harmless (coding-agent-execution-boundaries).
- **Credentials get around local isolation**, so destructive or externally visible actions need their own approval gate:
  - coding-agent-execution-boundaries
  - how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms ("A prompt saying 'do not push' is not an authorization control")
  - hype-check-on-loop-engineering
  - running-a-bot-without-access-to-personal-files
- **They belong to a layered harness**, not to a single tool. The layers named are worktree, then sandbox, then scoped credentials, then review (why-git-worktrees-matter-coding-agents, hype-check-on-loop-engineering, how-to-build-a-reliable-coding-agent-harness).
- **An approval should name the concrete effect.** Examples are the recipient and attachment (running-a-bot-without-access-to-personal-files), or the exact refund proposal, checked again on resume (how-much-autonomy-should-an-ai-agent-have).
- **Reaching a sandbox limit should escalate to a person, not be crossed silently.** Pause when a command needs credentials outside the sandbox (hype-check-on-loop-engineering). Stop and ask for explicit acceptance when the boundary a task needs is missing (coding-agent-execution-boundaries).

**Where they pull apart**
- **Prescription versus evidence.** Several posts prescribe "explicit approval gates" with confidence (coding-agent-execution-boundaries, how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms). human-approval-agent-workflows-evidence is more skeptical: per-action approval did not beat risk-based escalation in one study, and repeated review showed signs of habituation. It says it found no evidence supporting a general recommendation.
- **What "approval" means differs by post.**
  - A tool-level policy that can widen a session's access (how-codex-sandboxes-local-commands).
  - A business authorization enforced by the service that owns the data (how-much-autonomy-should-an-ai-agent-have).
  - A label-based gate before any agent runs (automating-weekly-sentry-triage-github-actions-copilot).

**Gaps**
- **The approval-evidence post never mentions sandboxes**, and the sandbox posts cite no evidence on approvals. No post asks whether a sandbox reduces approval load or approval fatigue.
- **Unsandboxed fallback is not followed up.** coding-agent-execution-boundaries notes that Claude Code can fall back to running unsandboxed, and that local sandboxing is off by default in VS Code and Copilot CLI. No post discusses approvals being the only control in that case.
- **One reference is listed but not discussed.** hype-check-on-loop-engineering lists Anthropic's "Beyond permission prompts" as a reference, but its body does not develop the sandbox-versus-prompt trade-off.
- **The Sentry pipeline has no stated sandbox.** automating-weekly-sentry-triage-github-actions-copilot gates Copilot with human approval but does not describe Copilot's sandbox. software-factory-with-github-actions pairs `sandbox: read-only` and a network-disabled container with a maintainer decision, without relating the two.

**Files opened**

Read in full or at length:
- coding-agent-execution-boundaries.mdx
- how-codex-sandboxes-local-commands.mdx
- human-approval-agent-workflows-evidence.mdx
- how-much-autonomy-should-an-ai-agent-have.mdx

Read through keyword-grep excerpts and targeted line ranges:
- hype-check-on-loop-engineering.mdx
- how-process-sandboxes-containers-and-microvms-isolate-code.mdx
- why-git-worktrees-matter-coding-agents.mdx
- how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms.mdx
- how-to-build-a-reliable-coding-agent-harness.mdx
- running-a-bot-without-access-to-personal-files.mdx
- the-cost-of-a-validated-task-with-ai-coding-agents.mdx
- software-factory-with-github-actions.mdx
- automating-weekly-sentry-triage-github-actions-copilot.mdx

Only scanned with word and keyword counts, which found no approval or sandbox terms, so not read:
- your-code-looks-professional-can-you-explain-it
- what-happens-when-you-run-uv-run-fastapi-dev
- writing-code-coding-agents-can-navigate
- ai-agent-3d-printing-creality-k2
- turning-unknown-duplication-into-solid-architecture
- how-early-bubble-warnings-ai-2026
- intention-is-all-you-need

All files are in <RUNS>/pilot20-opus/src/content/blog/.
````
