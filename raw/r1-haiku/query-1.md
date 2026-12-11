# r1-haiku query-1

- Model: `claude-haiku-5-5`
- Started (UTC): 2026-12-10T09:20:33.314Z
- Last message (UTC): 2026-12-10T09:21:03.793Z

## Prompt

````text
You are the maintainer of an LLM wiki at <BLOG>/llm-wiki. Read its AGENTS.md first and follow the Query operation. You have no memory of previous sessions.

Question from the human: "Across my blog, how do approvals and sandboxes relate? Where do my posts agree, and where do they disagree or leave a gap?"

Rules: read-only. Do NOT edit any file (including log.md) and do not run git or fetch the web. Read raw posts in ../src/content/blog/ only to check a specific detail, and say each time you did so.

Reply with: (1) your answer with citations, under 400 words; (2) the list of files you opened, in order, marking which were wiki pages and which were raw posts; (3) a log.md entry in the schema's format that I will append for you.
````

## Final report

````text
**(1) Answer**

The posts treat approval and sandboxing as separate controls that answer different questions. They agree on most of the rest.

**Where they separate.** The Codex post says the approval policy answers "is this action authorized now?" and the permission profile answers "which operations are possible after authorization?" The sandbox covers a launched process and its descendants, not the repository ([[posts/how-codex-sandboxes-local-commands]], [[concepts/approval-policy]], [[concepts/execution-boundary-scope]]).

**Where they agree.**
- Authority should be bounded outside the model. The autonomy post enforces limits in the service that owns the action ([[posts/how-much-autonomy-should-an-ai-agent-have]], [[concepts/delegation-contract]]). The bot post and the Codex post both grant only the resources a task needs ([[concepts/least-privilege-boundary]], [[posts/running-a-bot-without-access-to-personal-files]]).
- An approval is a decision, not evidence. The approval-evidence concept says so ([[concepts/approval-evidence]], [[posts/human-approval-agent-workflows-evidence]]). The autonomy post binds an approval to the exact effect and rechecks it on resume ([[posts/how-much-autonomy-should-an-ai-agent-have]]). The bot post wants the recipient and attachment shown for a send ([[posts/running-a-bot-without-access-to-personal-files]]).

**Where they conflict or leave a gap.**
- The Codex post says approval "does not weaken or strengthen" the sandbox, then says an approval "can broaden the available action for a session" ([[posts/how-codex-sandboxes-local-commands]]). The second claim is unexplained. I confirmed both sentences in the raw post, and it also says the approval policy "decides who authorizes actions," which differs in wording from its later definition. Maintainer note in the wiki already flags this.
- Where approval belongs is untested. The autonomy post places approval where the approver's information can change the decision, and not on easy reads ([[concepts/human-oversight-strategies]]). The approval post reports that approval for every action and risk-based escalation tied at 64.6% failure in Chen et al., and that 81.4% of Yan's user rules chose "ask" ([[posts/human-approval-agent-workflows-evidence]]). Neither result tests the placement rule.
- No post connects the sandbox to approval evidence. The Codex post does not cover approval evidence, and the approval post says it does not discuss the OS boundary. The studies used navigation, simulated tasks, and pull requests, not sandboxed coding runs.

**(2) Files opened, in order**
- Wiki: `<BLOG>/llm-wiki/AGENTS.md`
- Wiki: `<BLOG>/llm-wiki/index.md`
- Wiki: `wiki/concepts/` approval-policy, process-sandbox, approval-evidence, execution-boundary-scope, permission-profile, review-habituation, human-oversight-strategies, risk-based-escalation, least-privilege-boundary, delegation-contract
- Wiki: `wiki/posts/` how-codex-sandboxes-local-commands, human-approval-agent-workflows-evidence, how-much-autonomy-should-an-ai-agent-have, running-a-bot-without-access-to-personal-files
- Raw: `<BLOG>/src/content/blog/how-codex-sandboxes-local-commands.mdx`, read once with grep, to check the "broaden" sentence and the "decides who authorizes" wording.

I did not open `log.md`, the raw directory, or any web source.

**(3) Proposed log entry (not filed)**

```text
## [2026-12-10] query | Approvals and sandboxes across the blog
- created: none (synthesis proposed as wiki/concepts/approval-vs-sandbox.md; not filed)
- updated: none
- notes: Codex post says approval policy does not weaken or strengthen the sandbox, yet says an approval can broaden a session's actions; unexplained, and confirmed in the raw post. Autonomy post's approval-placement rule has no measured support. No post links sandbox and approval evidence directly. Raw post read once via grep to check wording.
```
````
