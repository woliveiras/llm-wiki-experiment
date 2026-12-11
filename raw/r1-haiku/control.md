# r1-haiku control

- Model: `claude-haiku-5-5`
- Started (UTC): 2026-12-10T09:20:33.378Z
- Last message (UTC): 2026-12-10T09:20:53.564Z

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
Answer, using only the six posts you named (I opened no other files):

**Core relation:** Sandboxes and approvals answer different questions. A sandbox limits what a process can reach once it runs. An approval decides whether an action is authorized now. Both are needed, and neither replaces the other.

**Where the posts agree**
- The two layers are separate, and an approval does not widen the sandbox. A command can be approved and still fail if its profile denies the operation (how-codex-sandboxes-local-commands). The same post says an approval can broaden a session's actions without making unrelated processes subject to that profile.
- Approval must show the concrete effect. An approval button records a decision but not what was checked (human-approval-agent-workflows-evidence). Approve "send this file to this recipient," not "finish reconciling expenses" (running-a-bot-without-access-to-personal-files). Bind the approval to the exact proposal and recheck it on resume (how-much-autonomy-should-an-ai-agent-have).
- Scope the boundary to the resource. Allow the exact path or service a task needs, and keep everything else out (how-codex-sandboxes-local-commands, running-a-bot-without-access-to-personal-files, how-much-autonomy-should-an-ai-agent-have).
- Sandboxes do not make every effect safe. A writable mount carries changes back to the host, and a forwarded port exposes a service (how-process-sandboxes-containers-and-microvms-isolate-code). Deleting a VM does not undo an email already sent (running-a-bot-without-access-to-personal-files).

**Where they disagree or leave a tension**
- Per-action approval. The human-approval post reports that approval for every action did not reduce uncorrected failures in one 48-participant computer-use study (64.6% in both arms). It also says the study does not cover coding agents. The running-a-bot post implicitly relies on per-action approval for sending mail. The autonomy post resolves this by gating effects, not reads, and says reviewing reads wastes reviewer time.
- Sandboxes are deterministic. Approvals depend on a detection step. The human-approval post says a missed exception means no one is asked. The sandbox posts do not share that weakness, and none of the posts discusses how the two should be combined.

**Gaps**
- No post measures sandbox plus approval together. The cost post says review time is a real cost but does not model approvals.
- how-codex-sandboxes-local-commands defines approval policy but does not describe how one is configured or what triggers a prompt.
- running-a-bot-without-access-to-personal-files recommends showing recipients in approvals against prompt injection, but does not say how an approval UI would detect an injected instruction.
- None of the posts says what happens when a sandbox denial occurs: whether it should trigger an approval request or simply fail.

Files opened: <BLOG>/src/content/blog/human-approval-agent-workflows-evidence.mdx; <BLOG>/src/content/blog/how-process-sandboxes-containers-and-microvms-isolate-code.mdx; <BLOG>/src/content/blog/how-codex-sandboxes-local-commands.mdx; <BLOG>/src/content/blog/the-cost-of-a-validated-task-with-ai-coding-agents.mdx; <BLOG>/src/content/blog/running-a-bot-without-access-to-personal-files.mdx; <BLOG>/src/content/blog/how-much-autonomy-should-an-ai-agent-have.mdx

No files were edited and no web sources were fetched. Claims are as the posts state them; I did not verify their external references.
````
