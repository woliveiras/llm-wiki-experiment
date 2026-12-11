# pilot20-haiku control

- Model: `claude-haiku-5-5`
- Started (UTC): 2026-12-10T10:52:59.397Z
- Last message (UTC): 2026-12-10T10:53:51.285Z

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

Do not open any other file, do not open the llm-wiki folder, and do not fetch the web. Do not edit anything.

Question: "Across my blog, how do approvals and sandboxes relate? Where do my posts agree, and where do they disagree or leave a gap?"

Reply with your answer citing the post slug for each claim, under 400 words, then the list of files you opened.
````

## Final report

````text
**Answer: approvals vs. sandboxes across the 20 posts**

Your posts separate two controls. An approval decides whether an action is authorized. A sandbox limits what an authorized process can reach. Most posts agree on that split. They differ mainly on how much approvals help and on fail-open defaults.

**Where the posts agree**
- Approval is not a sandbox. `how-codex-sandboxes-local-commands` says the approval policy "does not weaken or strengthen the OS sandbox." `coding-agent-execution-boundaries` says a permission prompt "does not make a permitted command harmless." `why-git-worktrees-matter-coding-agents` says worktrees isolate source only.
- Prompts are not controls. `how-to-build-a-reliable-coding-agent-harness` says a prompt "cannot prove that the workflow occurred." `automating-weekly-sentry-triage-github-actions-copilot` says "Instructions do not enforce permissions." `how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms` says a prompt saying "do not push" is not an authorization control.
- Approve the exact effect. `how-much-autonomy-should-an-ai-agent-have` rechecks an approved refund against current state on resume. `running-a-bot-without-access-to-personal-files` wants an email approval to show the recipient and attachment.
- Fail closed. `coding-agent-execution-boundaries` and `automating-weekly-sentry-triage-github-actions-copilot` both stop when a required boundary is missing.

**Where they disagree or differ in emphasis**
- Approval value. `human-approval-agent-workflows-evidence` reports the same 64.6% uncorrected-failure rate for approve-every-action and risk-based escalation, in one computer-use study. It also argues that approval counts do not show attention. `running-a-bot-without-access-to-personal-files` requires per-send approval without citing evidence.
- Fail-open default. `coding-agent-execution-boundaries` says Claude Code runs unsandboxed after a sandbox startup failure unless `sandbox.failIfUnavailable` is set, yet it recommends stopping. It does not say who should own that setting.
- Approval scope. `how-codex-sandboxes-local-commands` says an approval "can broaden the available action for a session," while also saying it does not change the sandbox. It does not say what gets broadened.

**Gaps**
- No post measures sandbox effectiveness. The approval evidence comes from computer-use and permission-policy studies, not coding agents (`human-approval-agent-workflows-evidence`).
- No post connects sandbox escalations to the decision points in `how-much-autonomy-should-an-ai-agent-have`. `hype-check-on-loop-engineering` names "permission mismatch" as a failure mode but gives no control for it.
- `software-factory-with-github-actions` uses a read-only Codex sandbox and a network-disabled verify job, but reports only successful runs.
- Product sandbox behavior is dated to August and November 2026 and may have changed (`coding-agent-execution-boundaries`, `how-codex-sandboxes-local-commands`).

**Files opened (20, all under <RUNS>/pilot20-haiku/src/content/blog/):**
1. hype-check-on-loop-engineering.mdx
2. your-code-looks-professional-can-you-explain-it.mdx
3. what-happens-when-you-run-uv-run-fastapi-dev.mdx
4. how-to-build-a-reliable-coding-agent-harness.mdx
5. writing-code-coding-agents-can-navigate.mdx
6. how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms.mdx
7. why-git-worktrees-matter-coding-agents.mdx
8. coding-agent-execution-boundaries.mdx
9. ai-agent-3d-printing-creality-k2.mdx
10. automating-weekly-sentry-triage-github-actions-copilot.mdx
11. turning-unknown-duplication-into-solid-architecture.mdx
12. how-early-bubble-warnings-ai-2026.mdx
13. human-approval-agent-workflows-evidence.mdx
14. intention-is-all-you-need.mdx
15. how-codex-sandboxes-local-commands.mdx
16. how-process-sandboxes-containers-and-microvms-isolate-code.mdx
17. the-cost-of-a-validated-task-with-ai-coding-agents.mdx
18. running-a-bot-without-access-to-personal-files.mdx
19. software-factory-with-github-actions.mdx
20. how-much-autonomy-should-an-ai-agent-have.mdx

No files were edited, and nothing was fetched from the web.
````
