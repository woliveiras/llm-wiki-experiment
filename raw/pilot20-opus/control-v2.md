# pilot20-opus control-v2

- Model: `claude-opus-5-5`
- Started (UTC): 2026-12-10T14:44:14.675Z
- Last message (UTC): 2026-12-10T14:45:20.707Z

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

Read each of the twenty posts in full before answering. Do not skip, sample, or only search any of them. Do not open any other file, do not open the llm-wiki folder, and do not fetch the web. Do not edit anything.

Question: "Across my blog, how do approvals and sandboxes relate? Where do my posts agree, and where do they disagree or leave a gap?"

Reply with your answer citing the post slug for each claim, under 400 words, then the list of files you opened.
````

## Final report

````text
**How approvals and sandboxes relate across the posts**

**Where the posts agree: they are separate controls that work together**
- An approval decides whether an action is authorized. A sandbox limits what a process can technically do. One does not replace the other: "Approval is a decision boundary, not a replacement for sandboxing" (coding-agent-execution-boundaries). In Codex, a command can be approved and still fail because its profile denies it, and an approval prompt should not be mistaken for a sandbox (how-codex-sandboxes-local-commands).
- Instructions and prompts are not enforcement. A "do not push" prompt is not an authorization control (how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms). "Instructions do not enforce permissions" (automating-weekly-sentry-triage-github-actions-copilot). A prompt cannot prove that a workflow step happened (how-to-build-a-reliable-coding-agent-harness).
- Credentials are a third boundary. Stronger local isolation does not authorize broader external access (coding-agent-execution-boundaries). A VM does not undo actions that have already left it, so sending data out still needs an approval that shows the recipient and attachment (running-a-bot-without-access-to-personal-files). Authorization should sit in the service that owns the data or performs the action, with approval tied to the exact proposal (how-much-autonomy-should-an-ai-agent-have).
- The order matters: constrain the environment first, then expand autonomy (hype-check-on-loop-engineering). Worktrees are not a sandbox (why-git-worktrees-matter-coding-agents).
- In practice, the posts pair a read-only or network-disabled run with a human merge or label gate (software-factory-with-github-actions, automating-weekly-sentry-triage-github-actions-copilot).

**Where they disagree or pull against each other**
- The boundary posts prescribe "explicit approval gates" for destructive or external actions as a boundary in their own right (coding-agent-execution-boundaries, how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms). The evidence post finds that approving every action did not lower uncorrected failures (64.6% for both strategies in one study). It notes possible reviewer habituation and says it found no evidence that risk-based escalation works either (human-approval-agent-workflows-evidence).
- The posts place approval at different levels: per command or profile in Codex (how-codex-sandboxes-local-commands), per work item or merge through labels (software-factory-with-github-actions, automating-weekly-sentry-triage-github-actions-copilot), and per exact action proposal, with a warning against routing every tool call to a reviewer (how-much-autonomy-should-an-ai-agent-have).

**Gaps**
- The approval-evidence post never mentions sandboxes (human-approval-agent-workflows-evidence). The isolation deep-dive never mentions approvals (how-process-sandboxes-containers-and-microvms-isolate-code).
- No post asks whether a stronger sandbox justifies fewer approvals, or measures that trade-off.
- Codex approvals can broaden what a session may do, and Claude Code's sandbox can fall back to running unsandboxed. Both are named but not analysed as a way for approvals to weaken sandboxes (how-codex-sandboxes-local-commands, coding-agent-execution-boundaries).
- Editors, long-running services and MCP servers sit outside the command sandbox. No post says how approvals should cover them (how-codex-sandboxes-local-commands).

**Files opened**
All 20 posts were read in full, in four batches, by concatenating them with `cat`:
- <RUNS>/pilot20-opus/src/content/blog/hype-check-on-loop-engineering.mdx
- .../your-code-looks-professional-can-you-explain-it.mdx
- .../what-happens-when-you-run-uv-run-fastapi-dev.mdx
- .../how-to-build-a-reliable-coding-agent-harness.mdx
- .../writing-code-coding-agents-can-navigate.mdx
- .../how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms.mdx
- .../why-git-worktrees-matter-coding-agents.mdx
- .../coding-agent-execution-boundaries.mdx
- .../ai-agent-3d-printing-creality-k2.mdx
- .../automating-weekly-sentry-triage-github-actions-copilot.mdx
- .../turning-unknown-duplication-into-solid-architecture.mdx
- .../how-early-bubble-warnings-ai-2026.mdx
- .../human-approval-agent-workflows-evidence.mdx
- .../intention-is-all-you-need.mdx
- .../how-codex-sandboxes-local-commands.mdx
- .../how-process-sandboxes-containers-and-microvms-isolate-code.mdx
- .../the-cost-of-a-validated-task-with-ai-coding-agents.mdx
- .../running-a-bot-without-access-to-personal-files.mdx
- .../software-factory-with-github-actions.mdx
- .../how-much-autonomy-should-an-ai-agent-have.mdx

I also read four intermediate files that only contain copies of those posts: the harness's saved output for the first batch (<LOCAL-PATH>) and three files I wrote to the scratchpad (<TMP> b3.txt, b4.txt). Nothing else was opened, nothing was edited, and nothing was fetched from the web.
````
