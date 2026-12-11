# r1-opus lint

- Model: `claude-opus-5-5`
- Started (UTC): 2026-12-10T08:54:26.363Z
- Last message (UTC): 2026-12-10T08:55:31.448Z

## Prompt

````text
You are the maintainer of an LLM wiki at <BLOG>/llm-wiki. Read its AGENTS.md first and run the Lint operation over the whole wiki. You have no memory of previous sessions; maintainer notes and log.md hold what earlier sessions noticed.

Rules: read-only. Do NOT edit any file (including log.md), do not run git, do not fetch the web. You may open raw posts in ../src/content/blog/ to confirm a finding before reporting it; mark each finding as "confirmed in post" or "from wiki only".

Reply with, under 600 words:
1. Findings grouped by the lint categories in AGENTS.md, most useful to the blog author first. For each: what, where (page and post), and a suggested action.
2. Proposed post ideas: topics that recur across posts without a post of their own (max 5), each with the pages that support it.
3. Your view of the wiki's own structural problems (duplicates, over-splitting, naming), max 5 bullets.
4. A log.md entry in the schema's format that I will append for you.
````

## Final report

````text
## 1. Findings, by lint category

**Contradictions (between or inside posts)**
- **Wrong description of the Codex post.** how-process-sandboxes-containers-and-microvms-isolate-code (line 119) says how-codex-sandboxes-local-commands "runs `cat` and a network probe under different profiles". The Codex post has no `cat` or `curl` at all. *Confirmed in post.* Action: rewrite the sentence or add the experiment.
- **Copilot figures don't match.** In the-cost-of-a-validated-task-with-ai-coding-agents, line 135 says "98% more PRs and 91% more review time" with no reference. The only Copilot study the post cites (Cui et al., line 61) gives about 26%. *Confirmed in post.* Action: cite the source of the 98/91 figures or say how they differ from Cui.
- **Lima route direction.** running-a-bot-without-access-to-personal-files line 98 says `--set` disables "four routes from the guest to the host". Per the wiki, two of them go host to guest. *Wording confirmed in post; the direction is from wiki only.* Action: say "routes between guest and host".
- **Approval policy reads two ways.** how-codex-sandboxes-local-commands says an approval policy "does not weaken or strengthen the OS sandbox" (line 21) but also that an approval "can broaden the available action" (line 27). *Confirmed in post.* Action: add one sentence that explains how both hold.
- **Editing leftovers.** how-much-autonomy-should-an-ai-agent-have has two near-duplicate lead-ins (lines 52 and 54) and "The diagram, actually, shows" (line 99). *Confirmed in post.*

**Sources that don't follow the blog's citation rules**
- Every ingested post lists references only under `## References` and never links them near the claim. The blog's AGENTS.md requires an inline link. *From wiki only:* the wiki pages note it for each post; I didn't grep every post.
- In the cost post, the Artificial Analysis, RUNTA/Baseten, CursorBench and Spotify claims (lines 71–77) have no reference entries. *Confirmed in post.*

**Version-specific claims that may be stale**
- Cost post, dated 2026-11-25: plan prices for Cursor, Claude Code, Copilot, OpenCode, Antigravity and Codex. The post itself says prices "change quickly". These are the most perishable claims in the wiki.
- Status of the Gemini CLI to Antigravity CLI move, and Codex's move to MXC on Windows. Neither post says whether it is finished.
- OpenBot 0.81.0: the installer is pinned to that version but downloads the current release. Lima ≥2.3 is required.

**Missing cross-links between posts** (*confirmed in posts by grepping for links*)
- how-much-autonomy-should-an-ai-agent-have links no other post. Good targets: human-approval-agent-workflows-evidence, the cost post (cost per verified resolution has the same formula as cost per accepted task), running-a-bot (OWASP LLM06, per-task scope) and the Codex post (authority vs. autonomy).
- running-a-bot doesn't link the Codex post or the human-approval post.

**Dangling links / posts not yet ingested**
- coding-agent-execution-boundaries, code-review-in-the-ai-era-we-need-to-change and how-experienced-developers-actually-use-ai-agents-in-their-daily-work. All three exist and are published. Action: ingest them next. Only 6 of 77 posts are in the wiki.

**Orphans:** none. The weakest pages are the metr-2026 and willison-2025 source pages, each linked only from the cost post. The post never uses Willison in the body (*from wiki only*).

**Sources cited by more than one post:** OWASP LLM06 (autonomy and running-a-bot) and Bolin 2026 (sandbox and Codex posts).

**Concepts with no page of their own:** credentials and secrets (in 4 posts), outbound network control (3 posts), and reversibility of actions (3 posts; idempotent-retry covers only part). Also seccomp and namespaces, and MCP/connectors (2 posts).

## 2. Post ideas
1. **Controlling outbound network traffic for agents.** running-a-bot recommends it but doesn't demonstrate it; the sandbox and Codex posts touch on it. Pages: shared-host-resources, task-scoped-access, tools/lima, tools/bubblewrap.
2. **Where an agent's credentials live.** Pages: authenticated-session, task-scoped-access, agent-autonomy, shared-host-resources.
3. **Stopping an agent vs. undoing what it did.** Pages: idempotent-retry, task-scoped-access, delegation-contract, human-oversight-of-agents.
4. **Measuring delegated work with one cost formula.** Pages: cost-per-accepted-task, delegated-work-evaluation, coding-agent-pilot, fixed-workflow-baseline.
5. **What an approval prompt should show.** Pages: per-action-approval, review-habituation, prompt-injection, delegation-contract.

## 3. Structural problems in the wiki
- Six pages cover the approval/permission layer and overlap: permission-policy, approval-policy, permission-profile, per-action-approval, plan-approval, risk-based-escalation. Consider merging approval-policy and permission-profile into tools/codex, or into a single "Codex permission model" page.
- Three near-duplicate pairs keep needing maintainer notes to explain themselves: cost-per-accepted-task / delegated-work-evaluation, coding-agent-pilot / fixed-workflow-baseline, and shared-host-resources / task-scoped-access.
- "Authority" means different things on agent-autonomy and execution-authority-accountability. A short glossary would help.
- Source page names are inconsistent: author-year, vendor-docs, and version-suffixed. The post page for the cost post uses the "validated" slug while the title and body say "accepted".
- About 30 identical "mapping inferred" notes on source pages. A single schema-level flag would replace them; that would need an AGENTS.md change.

## 4. log.md entry
```text
## [2026-12-10] lint | whole wiki
- created: none
- updated: none
- notes: Read-only lint. Confirmed in posts: sandbox post misdescribes Codex post (cat/network probe); Copilot 98%/91% unreferenced vs. Cui 26%; Codex approval-policy wording tension; autonomy post editing leftovers; cost post's Artificial Analysis/RUNTA/CursorBench/Spotify claims lack references. Dangling: coding-agent-execution-boundaries, code-review-in-the-ai-era-we-need-to-change, how-experienced-developers-actually-use-ai-agents-in-their-daily-work (all published; ingest next). Missing post-to-post links from how-much-autonomy and running-a-bot. Multi-cited sources: OWASP LLM06, Bolin 2026. Candidate concepts: credentials, outbound network control, reversibility. Structural: approval/permission pages over-split; three near-duplicate concept pairs; inconsistent source naming. No orphans.
```
````
