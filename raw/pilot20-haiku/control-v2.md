# pilot20-haiku control-v2

- Model: `claude-haiku-5-5`
- Started (UTC): 2026-12-10T14:44:14.686Z
- Last message (UTC): 2026-12-10T14:45:24.907Z

## Prompt

````text
Answer a question using ONLY these twenty blog posts (read them directly; there is no other index):
<RUNS>/pilot20-haiku/src/content/blog/hype-check-on-loop-engineering.mdx
<RUNS>/pilot20-haiku/src/content/blog/your-code-looks-professional-can-you-explain-it.mdx
<RUNS>/pilot20-haiku/src/content/blog/what-happens-when-you-run-uv-run-fastapi-dev.mdx
<RUNS>/pilot20-haiku/src/content/blog/how-to-build-a-reliable-coding-agent-harness.mdx
<RUNS>/pilot20-haiku/src/content/blog/writing-code-coding-agents-can-navigate.mdx
<RUNS>/pilot20-haiku/src/content/blog/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms.mdx
<RUNS>/pilot20-haiku/src/content/blog/why-git-worktrees-matter-coding-agents.mdx
<RUNS>/pilot20-haiku/src/content/blog/coding-agent-execution-boundaries.mdx
<RUNS>/pilot20-haiku/src/content/blog/ai-agent-3d-printing-creality-k2.mdx
<RUNS>/pilot20-haiku/src/content/blog/automating-weekly-sentry-triage-github-actions-copilot.mdx
<RUNS>/pilot20-haiku/src/content/blog/turning-unknown-duplication-into-solid-architecture.mdx
<RUNS>/pilot20-haiku/src/content/blog/how-early-bubble-warnings-ai-2026.mdx
<RUNS>/pilot20-haiku/src/content/blog/human-approval-agent-workflows-evidence.mdx
<RUNS>/pilot20-haiku/src/content/blog/intention-is-all-you-need.mdx
<RUNS>/pilot20-haiku/src/content/blog/how-codex-sandboxes-local-commands.mdx
<RUNS>/pilot20-haiku/src/content/blog/how-process-sandboxes-containers-and-microvms-isolate-code.mdx
<RUNS>/pilot20-haiku/src/content/blog/the-cost-of-a-validated-task-with-ai-coding-agents.mdx
<RUNS>/pilot20-haiku/src/content/blog/running-a-bot-without-access-to-personal-files.mdx
<RUNS>/pilot20-haiku/src/content/blog/software-factory-with-github-actions.mdx
<RUNS>/pilot20-haiku/src/content/blog/how-much-autonomy-should-an-ai-agent-have.mdx

Read each of the twenty posts in full before answering. Do not skip, sample, or only search any of them. Do not open any other file, do not open the llm-wiki folder, and do not fetch the web. Do not edit anything.

Question: "Across my blog, how do approvals and sandboxes relate? Where do my posts agree, and where do they disagree or leave a gap?"

Reply with your answer citing the post slug for each claim, under 400 words, then the list of files you opened.
````

## Final report

````text
Approvals and sandboxes are separate controls in these posts. An approval decides whether an action is authorized now. A sandbox limits what the process can technically do. The posts agree that each needs the other, but they differ on defaults and on how often a person should be asked.

**Where they agree**
- Approval is not a sandbox. "Permission and sandbox are separate concepts" (coding-agent-execution-boundaries). Codex's approval policy "does not weaken or strengthen the OS sandbox" (how-codex-sandboxes-local-commands).
- Credentials are a third boundary. Stronger local isolation "does not authorize broader external access" (coding-agent-execution-boundaries; hype-check-on-loop-engineering).
- Partial isolation leaks. A VM still carries the account's permissions (running-a-bot-without-access-to-personal-files). Removing one connector does not stop an unrestricted shell from sending data out (running-a-bot-without-access-to-personal-files). Filesystem isolation without network isolation is incomplete (hype-check-on-loop-engineering).
- Prompts are not controls. "A prompt can describe a workflow; it cannot prove that the workflow occurred" (how-to-build-a-reliable-coding-agent-harness). "Do not push" is not an authorization control (how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms).
- Approvals must name the exact action. The approver should see the recipient and attachment, or the exact amount and order (running-a-bot-without-access-to-personal-files; how-much-autonomy-should-an-ai-agent-have).
- Missing boundaries should stop the work. "Stop before executing the command" (coding-agent-execution-boundaries). Widen only the resource a failing process needs (how-codex-sandboxes-local-commands).

**Where they disagree or vary**
- Defaults differ. Codex runs commands sandboxed by default (how-codex-sandboxes-local-commands). Claude Code local runs unsandboxed if its sandbox fails to start, unless `sandbox.failIfUnavailable` is set. Copilot CLI runs on the host unless sandboxing is enabled (coding-agent-execution-boundaries). The posts report this but do not reconcile it.
- Approval frequency. hype-check-on-loop-engineering favors bounded loops that pause on defined triggers, and says to keep unclear tasks interactive. human-approval-agent-workflows-evidence reports that approve-every-action and risk-based escalation had the same 64.6% uncorrected failure rate in one study. It also warns that request counts do not show oversight.

**Gaps**
- No post gives a full mapping from action class to both a sandbox tier and an approval tier. coding-agent-execution-boundaries comes closest, but ties approval only to external systems.
- human-approval-agent-workflows-evidence does not discuss sandboxes. how-process-sandboxes-containers-and-microvms-isolate-code does not discuss approvals.
- Processes outside a sandbox (editors, long-running servers, local MCP servers) are treated most fully in how-codex-sandboxes-local-commands and coding-agent-execution-boundaries. Neither says how approvals apply to them.
- software-factory-with-github-actions (read-only agent sandbox, network-disabled verify job, maintainer merge) and automating-weekly-sentry-triage-github-actions-copilot (labels as approval, manual Copilot assignment) are not checked against each other's gates.

**Uncertainty:** This rests only on the twenty posts. Vendor behavior they cite was not verified, and the pilot results in the Sentry and factory posts were not checked.

**Files opened (all 20, read in full):**
<RUNS>/pilot20-haiku/src/content/blog/hype-check-on-loop-engineering.mdx
<RUNS>/pilot20-haiku/src/content/blog/your-code-looks-professional-can-you-explain-it.mdx
<RUNS>/pilot20-haiku/src/content/blog/what-happens-when-you-run-uv-run-fastapi-dev.mdx
<RUNS>/pilot20-haiku/src/content/blog/how-to-build-a-reliable-coding-agent-harness.mdx
<RUNS>/pilot20-haiku/src/content/blog/writing-code-coding-agents-can-navigate.mdx
<RUNS>/pilot20-haiku/src/content/blog/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms.mdx
<RUNS>/pilot20-haiku/src/content/blog/why-git-worktrees-matter-coding-agents.mdx
<RUNS>/pilot20-haiku/src/content/blog/coding-agent-execution-boundaries.mdx
<RUNS>/pilot20-haiku/src/content/blog/ai-agent-3d-printing-creality-k2.mdx
<RUNS>/pilot20-haiku/src/content/blog/automating-weekly-sentry-triage-github-actions-copilot.mdx
<RUNS>/pilot20-haiku/src/content/blog/turning-unknown-duplication-into-solid-architecture.mdx
<RUNS>/pilot20-haiku/src/content/blog/how-early-bubble-warnings-ai-2026.mdx
<RUNS>/pilot20-haiku/src/content/blog/human-approval-agent-workflows-evidence.mdx
<RUNS>/pilot20-haiku/src/content/blog/intention-is-all-you-need.mdx
<RUNS>/pilot20-haiku/src/content/blog/how-codex-sandboxes-local-commands.mdx
<RUNS>/pilot20-haiku/src/content/blog/how-process-sandboxes-containers-and-microvms-isolate-code.mdx
<RUNS>/pilot20-haiku/src/content/blog/the-cost-of-a-validated-task-with-ai-coding-agents.mdx
<RUNS>/pilot20-haiku/src/content/blog/running-a-bot-without-access-to-personal-files.mdx
<RUNS>/pilot20-haiku/src/content/blog/software-factory-with-github-actions.mdx
<RUNS>/pilot20-haiku/src/content/blog/how-much-autonomy-should-an-ai-agent-have.mdx
````
