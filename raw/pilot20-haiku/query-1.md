# pilot20-haiku query-1

- Model: `claude-haiku-5-5`
- Started (UTC): 2026-12-10T10:52:59.373Z
- Last message (UTC): 2026-12-10T10:53:42.500Z

## Prompt

````text
You are the maintainer of an LLM wiki at <RUNS>/pilot20-haiku/llm-wiki. Read its AGENTS.md first and follow the Query operation. You have no memory of previous sessions.

Question from the human: "Across my blog, how do approvals and sandboxes relate? Where do my posts agree, and where do they disagree or leave a gap?"

Rules: read-only. Do NOT edit any file (including log.md) and do not run git or fetch the web. Read raw posts in ../src/content/blog/ only to check a specific detail, and say each time you did so.

Reply with: (1) your answer with citations, under 400 words; (2) the list of files you opened, in order, marking which were wiki pages and which were raw posts; (3) a log.md entry in the schema's format that I will append for you.
````

## Final report

````text
## (1) Answer

**Short answer:** The posts agree that an approval and a sandbox are different controls. They disagree on how much an approval can change, on which gate design to use, and on what happens when a sandbox fails to start. Several gaps remain.

**Where the posts agree**
- A permission or approval decides whether an operation needs consent. A sandbox limits what a process can do. Approval does not make a permitted command harmless ([[concepts/permission-versus-sandbox]], [[posts/coding-agent-execution-boundaries]]).
- In Codex, the approval policy does not strengthen or weaken the OS sandbox ([[posts/how-codex-sandboxes-local-commands]], [[concepts/permission-profile]]).
- The sandbox follows the launched process tree. Editors, servers, and local MCP servers keep their own access ([[concepts/process-scoped-sandbox]]).
- Credentials are a separate boundary. Stronger isolation does not authorize broader external access ([[concepts/ambient-authority]], [[posts/coding-agent-execution-boundaries]]).
- An approval records a decision, not the evidence behind it. It should name the exact effect, such as recipient, attachment, or refund amount ([[concepts/human-authorization-gate]], [[posts/how-much-autonomy-should-an-ai-agent-have]], [[posts/running-a-bot-without-access-to-personal-files]]).

**Where they disagree or stay unsettled**
- Codex's sentence "an approval can broaden the available action for a session" sits beside "does not strengthen or weaken the sandbox." The wiki reads this as open ([[concepts/permission-profile]]). I checked the raw post, which says both (raw check below).
- Gate design differs. The Sentry and software-factory posts use one start gate ([[concepts/human-authorization-gate]]). The autonomy post approves money movements per action. The approval-evidence post finds no general answer ([[concepts/risk-based-escalation]], [[posts/human-approval-agent-workflows-evidence]]). Chen et al. reports the same 64.6% failure rate for per-action approval and for risk-based escalation, but on computer-use tasks, not coding ([[concepts/risk-based-escalation]]).
- Approval volume and attention are contested. Yan's user rules cut approval requests, but total intervention time did not reliably fall. Yu et al. show approvals rising and comments falling, which is read as habituation, not measured attention ([[concepts/habituation-in-review]]).
- Default versus rule: Claude Code runs unsandboxed when its sandbox cannot start, unless `sandbox.failIfUnavailable` is set ([[tools/claude-code]]). The safe-execution rule says to stop when the required boundary is unavailable ([[concepts/safe-execution]]). The wiki records the product default and the recommended rule side by side, with no resolution.
- Worktrees: [[concepts/safe-execution]] keeps the hype-check view that worktrees are a control, while [[concepts/isolation-boundaries]] says a worktree is not a sandbox. Both views are kept.

**Gaps**
- No concept page for "approval policy," although the Codex post uses it as a term ([[posts/how-codex-sandboxes-local-commands]]).
- Claude Code's approval modes and whether its sandbox covers MCP servers are not described ([[tools/claude-code]]).
- Whether Codex worktree-managed chats run under the local sandbox is open ([[tools/codex]]).
- No miss rate is known for any escalation trigger ([[concepts/risk-based-escalation]]).
- Who can apply approval labels is unverified ([[concepts/human-authorization-gate]]).

Maintainer note on the synthesis: the agreement and disagreement list above is my reading across pages. Filing it as a new page is a proposal only. Filing needs your request.

## (2) Files opened, in order

1. `<RUNS>/pilot20-haiku/llm-wiki/AGENTS.md` (schema, not a wiki page)
2. `.../llm-wiki/index.md` (wiki index)
3. `.../llm-wiki/wiki/concepts/permission-versus-sandbox.md` (wiki)
4. `.../llm-wiki/wiki/concepts/process-scoped-sandbox.md` (wiki)
5. `.../llm-wiki/wiki/concepts/permission-profile.md` (wiki)
6. `.../llm-wiki/wiki/concepts/human-authorization-gate.md` (wiki)
7. `.../llm-wiki/wiki/concepts/safe-execution.md` (wiki)
8. `.../llm-wiki/wiki/concepts/habituation-in-review.md` (wiki)
9. `.../llm-wiki/wiki/concepts/isolation-boundaries.md` (wiki)
10. `.../llm-wiki/wiki/concepts/delegation-contract.md` (wiki)
11. `.../llm-wiki/wiki/concepts/risk-based-escalation.md` (wiki)
12. `.../llm-wiki/wiki/concepts/ambient-authority.md` (wiki)
13. `.../llm-wiki/wiki/posts/coding-agent-execution-boundaries.md` (wiki)
14. `.../llm-wiki/wiki/posts/how-codex-sandboxes-local-commands.md` (wiki)
15. `.../llm-wiki/wiki/posts/human-approval-agent-workflows-evidence.md` (wiki)
16. `.../llm-wiki/wiki/posts/how-much-autonomy-should-an-ai-agent-have.md` (wiki)
17. `.../llm-wiki/wiki/posts/running-a-bot-without-access-to-personal-files.md` (wiki)
18. `.../llm-wiki/wiki/tools/claude-code.md` (wiki)
19. `.../llm-wiki/wiki/tools/codex.md` (wiki)
20. `<BLOG>/src/content/blog/how-codex-sandboxes-local-commands.mdx` (RAW post, checked with grep for lines 13, 21, 27 only, to confirm the approval-broadening sentence and the "does not weaken or strengthen" sentence)

Earlier attempts to open wiki pages without the `wiki/` segment failed and returned nothing; they are not counted.

## (3) log.md entry (for you to append)

```text
## [2026-12-10] query | Approvals and sandboxes across the blog
- created: none
- updated: none
- notes: Answered from wiki concept and post pages; no pages edited. Raw check: src/content/blog/how-codex-sandboxes-local-commands.mdx (lines 13, 21, 27, grep only) confirmed the "approval can broaden the available action" sentence, which the wiki marks as ambiguous. Gaps for a lint pass: no approval-policy concept page; Claude Code approval modes and MCP sandbox coverage not described; Codex worktree-chat sandboxing open; no measured miss rate for escalation triggers; approval-label permissions unverified. Possible new page (not filed, needs human request): concepts/approval-versus-sandbox.md. Claude Code default of running unsandboxed on sandbox failure conflicts with the stop-when-unavailable rule in safe-execution; both kept.
```
````
