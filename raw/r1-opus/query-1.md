# r1-opus query-1

- Model: `claude-opus-5-5`
- Started (UTC): 2026-12-10T08:54:26.291Z
- Last message (UTC): 2026-12-10T08:55:03.581Z

## Prompt

````text
You are the maintainer of an LLM wiki at <BLOG>/llm-wiki. Read its AGENTS.md first and follow the Query operation. You have no memory of previous sessions.

Question from the human: "Across my blog, how do approvals and sandboxes relate? Where do my posts agree, and where do they disagree or leave a gap?"

Rules: read-only. Do NOT edit any file (including log.md) and do not run git or fetch the web. Read raw posts in ../src/content/blog/ only to check a specific detail, and say each time you did so.

Reply with: (1) your answer with citations, under 400 words; (2) the list of files you opened, in order, marking which were wiki pages and which were raw posts; (3) a log.md entry in the schema's format that I will append for you.
````

## Final report

````text
## (1) Answer

Across the blog, approvals and sandboxes work as two separate layers. An approval decides whether an action is authorized. A sandbox, or any other isolation boundary, decides which operations are possible. Only the Codex post states this relationship directly. The other posts each cover one side.

**Where the posts agree**
- **The two layers are independent.** An approved command can still fail if its profile denies the operation. A command can also run without a prompt and still be limited to what its profile allows. The post warns against mistaking an approval prompt for a sandbox ([[concepts/approval-policy]], [[posts/how-codex-sandboxes-local-commands]]). I checked the raw post: line 21 says the policy "does not weaken or strengthen the OS sandbox."
- **An approval should show the concrete effect.** The bot post wants the recipient and attachment shown. The autonomy post wants the exact order, amount and currency, rechecked when the run resumes ([[concepts/per-action-approval]], [[concepts/delegation-contract]]).
- **Limits should be enforced by the system, not by trusting the agent.** The sandbox posts rely on OS enforcement ([[concepts/process-sandbox]]). The autonomy post puts authorization in the service that owns the data or action ([[posts/how-much-autonomy-should-an-ai-agent-have]]). Calling this a shared principle is my synthesis.
- **Scope access to the task.** This shows up as "smallest useful boundary" in the Codex post and as task-scoped access in the bot post ([[concepts/task-scoped-access]]).

**Where they disagree or are in tension**
- **Inside the Codex post.** It says an approval leaves the sandbox unchanged, yet line 27 says an approval "can broaden the available action for a session." I confirmed both lines in the raw post. It never explains the mechanism ([[concepts/approval-policy]]).
- **On whether approvals help.** The approval-evidence post says no study validates per-action approval or escalation for real development work ([[posts/human-approval-agent-workflows-evidence]]). The autonomy post still offers a contract with approval points, as an untested "starting point" ([[concepts/delegation-contract]]). This is a difference in emphasis, not a contradiction.

**Gaps**
- I counted mentions in the raw files. The isolation post never mentions approval (0 matches). The approval-evidence and autonomy posts never mention sandboxes (0 matches each). None of the evidence about approvals (Chen, Yan, Yu) has been tested on a sandboxed setup.
- The bot post is the only one that uses both ideas, and it links neither the Codex post nor the approval-evidence post ([[posts/running-a-bot-without-access-to-personal-files]]).
- No post says whether Codex's approval policy works like per-action approval or like risk-based escalation ([[concepts/approval-policy]]).
- The Codex post doesn't answer who approves changes to the sandbox itself, such as widening a profile. Nothing in the wiki addresses this.

This could become a page (for example `concepts/approval-vs-isolation`). I haven't filed it.

## (2) Files opened, in order
1. llm-wiki/AGENTS.md — schema
2. llm-wiki/index.md — wiki
3. llm-wiki/log.md (last 40 lines) — wiki
4. wiki/concepts/approval-policy.md — wiki
5. wiki/concepts/process-sandbox.md — wiki
6. wiki/concepts/per-action-approval.md — wiki
7. wiki/concepts/permission-policy.md — wiki
8. wiki/concepts/risk-based-escalation.md — wiki
9. wiki/concepts/execution-boundary.md — wiki
10. wiki/posts/how-codex-sandboxes-local-commands.md — wiki
11. wiki/posts/running-a-bot-without-access-to-personal-files.md — wiki
12. wiki/posts/how-much-autonomy-should-an-ai-agent-have.md — wiki
13. wiki/posts/human-approval-agent-workflows-evidence.md — wiki
14. wiki/concepts/delegation-contract.md — wiki
15. wiki/concepts/task-scoped-access.md — wiki
16. ../src/content/blog/how-codex-sandboxes-local-commands.mdx — **raw post**, searched only, to check the approval/sandbox wording (lines 13, 21, 27)
17. ../src/content/blog/{how-process-sandboxes-containers-and-microvms-isolate-code, human-approval-agent-workflows-evidence, how-much-autonomy-should-an-ai-agent-have, running-a-bot-without-access-to-personal-files}.mdx — **raw posts**, searched only, to count "sandbox" and "approv" mentions and confirm the gap

## (3) log.md entry

```text
## [2026-12-10] query | How do approvals and sandboxes relate across the blog?
- created: none
- updated: none
- notes: Answered from concepts/approval-policy, process-sandbox, per-action-approval, permission-policy, risk-based-escalation, execution-boundary, delegation-contract, task-scoped-access and four post pages. Raw posts searched only (grep) to confirm the Codex "does not weaken or strengthen" vs. "can broaden ... for a session" wording and to count cross-mentions: the isolation post has 0 "approv" matches; the approval-evidence and autonomy posts have 0 "sandbox" matches. Only how-codex-sandboxes-local-commands states the relationship. Gaps: no approval evidence tested on sandboxed setups; Codex approval policy not mapped to per-action vs. escalation; nothing on who approves widening a sandbox. Proposed (not filed): a synthesis page such as concepts/approval-vs-isolation.
```
````
