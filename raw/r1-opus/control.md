# r1-opus control

- Model: `claude-opus-5-5`
- Started (UTC): 2026-12-10T08:54:26.312Z
- Last message (UTC): 2026-12-10T08:54:55.211Z

## Prompt

````text
Answer a question using ONLY these six blog posts (read them directly; there is no other index):
<BLOG>/src/content/blog/human-approval-agent-workflows-evidence.mdx
<BLOG>/src/content/blog/how-process-sandboxes-containers-and-microvms-isolate-code.mdx
<BLOG>/src/content/blog/how-codex-sandboxes-local-commands.mdx
<BLOG>/src/content/blog/the-cost-of-a-validated-task-with-ai-coding-agents.mdx
<BLOG>/src/content/blog/running-a-bot-without-access-to-personal-files.mdx
<BLOG>/src/content/blog/how-much-autonomy-should-an-ai-agent-have.mdx

Do not open any other file, do not open the llm-wiki folder, and do not fetch the web. Do not edit anything.

Question: "Across my blog, how do approvals and sandboxes relate? Where do my posts agree, and where do they disagree or leave a gap?"

Reply with your answer citing the post slug for each claim, under 400 words, then the list of files you opened.
````

## Final report

````text
**How they relate.** Across these six posts, approvals and sandboxes answer two separate questions. An approval asks whether an action is authorized right now. A sandbox decides which operations are possible at all. The Codex post states it most directly: a command "can be approved and still fail" if its profile denies the operation, and an approval prompt should not be mistaken for a sandbox (how-codex-sandboxes-local-commands). The autonomy post makes the same split with different words. Capability, authority and autonomy are three things. Authorization is enforced in the service that owns the data, and approval is just a runtime state (how-much-autonomy-should-an-ai-agent-have).

**Where they agree**
- **Approve the exact effect, not a vague request.** The bot post says an approval should show the recipient and the attachment, not "finish reconciling expenses" (running-a-bot-without-access-to-personal-files). The autonomy post binds approval to "Refund €25… for order 3142" and checks it again when the run resumes (how-much-autonomy-should-an-ai-agent-have). The evidence post warns that an approval button records a decision but not what the person checked (human-approval-agent-workflows-evidence).
- **Use the smallest useful boundary, chosen per resource.** Three posts say this: how-codex-sandboxes-local-commands, how-process-sandboxes-containers-and-microvms-isolate-code, and running-a-bot-without-access-to-personal-files.
- **Approving every action is not automatically safer.** The evidence post found no advantage over risk-based escalation in one study and describes possible habituation (human-approval-agent-workflows-evidence). The autonomy post says routing every tool call to one reviewer wastes time on reads that are easy to verify (how-much-autonomy-should-an-ai-agent-have).
- **Boundaries leak at shared resources.** Examples are mounts, loopback routes, credentials, signed-in browser sessions and MCP servers outside the sandbox (how-process-sandboxes-containers-and-microvms-isolate-code, running-a-bot-without-access-to-personal-files, how-codex-sandboxes-local-commands).

**Where they pull apart**
- The bot and autonomy posts recommend specific approval points as safeguards. The evidence post says the studies validate no oversight setup, and that choosing a reasonable one is an engineering decision, not a proven result (human-approval-agent-workflows-evidence). This is a difference in confidence more than a contradiction.
- The cost post counts human review time in the cost of each task. Under "High-risk work" it puts permission scope ahead of price, but it never prices sandbox setup or approval overhead separately (the-cost-of-a-validated-task-with-ai-coding-agents). The evidence post says configuring permissions is real work that can shift effort rather than remove it (human-approval-agent-workflows-evidence).

**Gaps**
- No post measures approvals and sandboxes together. The evidence post's studies cover computer-use tasks, simulated personal tasks and PR review, not sandboxed coding agents. The post itself says it has no direct comparison for real software tasks (human-approval-agent-workflows-evidence).
- The isolation post never mentions approvals (how-process-sandboxes-containers-and-microvms-isolate-code).
- None of the posts says what should trigger an approval prompt inside a sandboxed session. The evidence post names the escalation mechanism as the open question (human-approval-agent-workflows-evidence).
- Effects that outlast a run are not covered by either control. One is a sandboxed process changing `node_modules`, which an unsandboxed process later runs (how-codex-sandboxes-local-commands). Another is data that has already left a VM, which deleting the VM cannot undo (running-a-bot-without-access-to-personal-files). The autonomy post comes closest by separating revoking, stopping and reversing (how-much-autonomy-should-an-ai-agent-have).

**Files opened** (all in <BLOG>/src/content/blog/; nothing else opened or fetched, nothing edited):
- human-approval-agent-workflows-evidence.mdx
- how-process-sandboxes-containers-and-microvms-isolate-code.mdx
- how-codex-sandboxes-local-commands.mdx
- the-cost-of-a-validated-task-with-ai-coding-agents.mdx
- running-a-bot-without-access-to-personal-files.mdx
- how-much-autonomy-should-an-ai-agent-have.mdx

I also ran `wc -w` on these six files to check their length.
````
