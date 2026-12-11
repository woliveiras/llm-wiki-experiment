# pilot20-opus query-1

- Model: `claude-opus-5-5`
- Started (UTC): 2026-12-10T14:20:03.796Z
- Last message (UTC): 2026-12-10T14:20:51.714Z

## Prompt

````text
You are the maintainer of an LLM wiki at <RUNS>/pilot20-opus/llm-wiki. Read its AGENTS.md first and follow the Query operation. You have no memory of previous sessions.

Question from the human: "Across my blog, how do approvals and sandboxes relate? Where do my posts agree, and where do they disagree or leave a gap?"

Rules: read-only. Do NOT edit any file (including log.md) and do not run git or fetch the web. Read raw posts in ../src/content/blog/ only to check a specific detail, and say each time you did so.

Reply with: (1) your answer with citations, under 400 words; (2) the list of files you opened, in order, marking which were wiki pages and which were raw posts; (3) a log.md entry in the schema's format that I will append for you.
````

## Final report

````text
(1) Answer

**How approvals and sandboxes relate.** Your posts keep them as two separate controls. Approval decides whether an action needs someone's consent. A sandbox limits what a process can do on the machine. One does not replace the other ([[concepts/approval-policy]], [[posts/coding-agent-execution-boundaries]]). The Codex post says the same thing for one product: the approval policy "does not weaken or strengthen the OS sandbox". An approved command can still fail if its profile denies the operation, and a command that runs without a prompt is still held to its profile ([[concepts/permission-profile]], [[posts/how-codex-sandboxes-local-commands]]).

**Where they agree:**
- No post treats approval as enough protection on its own. Each one puts it next to sandboxes, scoped credentials and review: the platform post, the Sentry triage post (approval up front, CI and human merge left unchanged), the software factory post, and the hype check ([[concepts/approval-policy]], [[concepts/process-sandbox]]).
- Approval should show the concrete effect: the recipient and attachment, or the refund amount and order. It should be tied to that exact proposal ([[posts/running-a-bot-without-access-to-personal-files]], [[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Autonomy should grow only after the environment is constrained ([[posts/hype-check-on-loop-engineering]]). The autonomy post agrees that a more capable model is a reason to test more autonomy, not to grant it ([[concepts/agent-autonomy]]).

**Where they disagree or differ:**
- **What "sandboxed" means.** The hype check says a sandbox keeps local secrets from being read. The Codex post says the default `:workspace` profile limits writes and network but not reads ([[concepts/process-sandbox]], [[concepts/permission-profile]]). The wiki treats this as a difference in scope, not a contradiction.
- **What gets approved.** Early posts approve single commands. The Sentry and factory posts approve whole tasks through labels ([[concepts/approval-policy]]).
- **"Authority."** The boundaries and autonomy posts use it for what credentials permit. The human-approval post uses it for a person's right to decide ([[concepts/execution-authority-accountability]]).
- **The word "permission."** In Codex it is a profile, meaning a sandbox setting. Elsewhere it means consent ([[concepts/permission-profile]]).

**Gaps:**
- The Codex post says an approval "can broaden the available action for a session". It never explains how that fits with approval not changing the sandbox. I checked the raw post and the surrounding lines don't resolve it.
- The evidence post asks what the approver actually knows ([[concepts/approval-habituation]], [[posts/human-approval-agent-workflows-evidence]]). No post connects that to sandbox strength, for example whether a tighter sandbox makes less frequent approval safe.
- Claude Code's sandbox internals are still not described in any post ([[concepts/process-sandbox]]).

This could be filed as a page, `concepts/approval-vs-sandbox`, if you want it.

(2) Files opened, in order
1. `AGENTS.md` — schema
2. `index.md` — wiki (catalog, read via grep)
3. `log.md` — wiki (tail only)
4. `wiki/concepts/approval-policy.md` — wiki
5. `wiki/concepts/process-sandbox.md` — wiki
6. `wiki/concepts/permission-profile.md` — wiki
7. `wiki/concepts/agent-autonomy.md` — wiki
8. `wiki/concepts/execution-authority-accountability.md` — wiki
9. `wiki/concepts/approval-habituation.md` — wiki
10. `wiki/posts/how-codex-sandboxes-local-commands.md` — wiki
11. `../src/content/blog/how-codex-sandboxes-local-commands.mdx` — **raw post** (grep only, to check the "broaden" sentence)

(3) log.md entry

```text
## [2026-12-10] query | How do approvals and sandboxes relate across the blog?
- created: none
- updated: none
- notes: Answered from concepts/approval-policy, process-sandbox, permission-profile, agent-autonomy, execution-authority-accountability, approval-habituation and posts/how-codex-sandboxes-local-commands. One raw check of how-codex-sandboxes-local-commands.mdx (line 27, "An approval can broaden..."): the surrounding lines don't explain how it fits with "does not weaken or strengthen the OS sandbox", so the open maintainer note stands. Gaps: no post connects approver attention to sandbox strength, and Claude Code's sandbox internals are still not described. Suggested filing concepts/approval-vs-sandbox as a synthesis page; not filed.
```
````
