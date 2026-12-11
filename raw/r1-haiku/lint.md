# r1-haiku lint

- Model: `claude-haiku-5-5`
- Started (UTC): 2026-12-10T09:20:33.357Z
- Last message (UTC): 2026-12-10T09:23:45.795Z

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
Lint of llm-wiki, 2026-12-10. Read-only: no edits, no git, no web. I checked all 86 pages mechanically and confirmed key claims against the raw posts. No broken links, no orphans, and the index is complete.

1. FINDINGS (author first)

Contradictions and errors in posts
- Cost post: the API route's US$ 28.67 does not follow from its inputs (28 min x 40 attempts at US$ 50/h over 33 accepted = US$ 28.28), and no usage cost is given for that route. Confirmed in post. Action: state the missing cost or fix the figure. Page: posts/the-cost-of-a-validated-task-with-ai-coding-agents.
- Cost post: "98% more PRs and 91% more review time" for Copilot has no source; Cui et al. gives 26%. Confirmed in post. Action: cite or cut.
- Host-sandbox post says the Codex post "runs `cat` and a network probe." The Codex post has no such example. Confirmed in post. tools/codex repeats this with a muddled line ("earlier companion post ... is this one") although both posts are dated 2026-11-23. Action: add the example or fix the sentence.
- Codex post: an approval "does not weaken or strengthen" the sandbox, yet can "broaden" a session's action, with no mechanism given. Confirmed in post. Page: concepts/approval-policy.
- Bot post: the login code goes to "your own mail client," but the post also says to keep the personal mailbox out. The receiving mailbox is never named. Confirmed in post.
- Human-approval post: Yan's "20.1 percentage points fewer ... blocked" is directionally ambiguous. Confirmed in post.
- Wiki only: concepts/risk-based-escalation defines escalation as real-time detection, but Yan's routing was preset. concepts/agent-harness counts permissions as part of the harness, which conflicts with the Codex layering.

Stale or version-dependent claims (wiki only)
- Six tool pages and the cost post carry prices "as of 2026-11-25." Highest decay. Action: add a last-checked date.
- OpenBot: the installer is pinned to v0.81.0, but the script fetches the current release, so the pin covers the script, not the binary.
- Unverified version claims: Lima hostLoopback (2.3), Codex's Windows MXC transition (undated), gVisor's Directfs default, Docker Desktop's architecture (undated).

Missing cross-links and pages
- The bot post links to the Codex and human-approval posts; neither links back.
- Three posts linked from the wiki exist in src/content/blog but are not ingested: coding-agent-execution-boundaries (titled "Designing Execution Boundaries for Coding Agents"), code-review-in-the-ai-era-we-need-to-change, and how-experienced-developers-actually-use-ai-agents-in-their-daily-work.
- Named without a page: OpenClaw (bot post); MXC and stdio MCP servers (Codex post). Artificial Analysis, CursorBench, RUNTA/Baseten and Spotify (cost post) have no reference entries. Confirmed in post for Artificial Analysis and Spotify, which appear once each.

Sources cited by several posts
- Only two: Bolin (Codex and host-sandbox posts) and OWASP LLM06 (bot and autonomy posts). Neither post links Bolin inline, so the Codex claims cannot be traced to it.

2. POST IDEAS (recurring, no post of their own)
1. Measuring an agent pilot on your own work. concepts/verified-outcome-measurement, concepts/cost-per-accepted-task, concepts/productivity-evidence, sources/anthropic-demystifying-evals-2026. Recurs in the cost, autonomy and human-approval posts. Strongest.
2. Checking what an agent can reach before it runs. concepts/resource-exposure, concepts/least-privilege-boundary, concepts/ambient-account-access, concepts/execution-boundary-scope. Four posts run this check; none gives it as a checklist.
3. What an approver should see. concepts/approval-evidence, concepts/delegation-contract, concepts/developer-intervention-points. Three posts specify approval contents.
4. Plan price drift in AI coding tools. Six tool pages plus the cost post. Time-sensitive, so it suits a recurring update.
5. Harness, model and subscription (weakest). concepts/agent-harness and the Cursor, Claude Code and OpenCode pages. Its figures are unsourced, so verify first.

3. STRUCTURAL PROBLEMS
- Single-source sprawl: 14 of 26 concepts and 12 of 13 tools cite one post. Merge candidates: execution-boundary-scope into process-sandbox, least-privilege-boundary into resource-exposure, userspace-kernel into tools/gvisor.
- Source over-splitting: 41 source pages for 6 posts, including 3 gVisor, 2 Lima, 2 OpenBot and 2 Docker pages. Merge per project. Three pages (Willison, the Codex 0.171.0 release, the Gemini transition) support no claim.
- Term collisions: "authority" (agent-autonomy vs execution-authority-accountability) and "sandbox" (process-sandbox vs Codex's sandbox, which includes approval). Assign one sense per page.
- Format drift: about 25 inline "Maintainer note" lines sit in Related sections, not in > blockquotes as the schema requires.

4. LOG ENTRY (for you to append)

## [2026-12-10] lint | Whole wiki
- created: none
- updated: none
- notes: First lint. 86 pages checked: no broken links, no orphans, index complete. Confirmed in post: host-sandbox vs Codex "cat" example; API route cost (28.28 computed vs 28.67 shown); Copilot 98%/91% unsourced; Codex approval "broaden" sentence; bot login mailbox; Yan 20.1-point direction. Three linked posts exist in src/content/blog and are not ingested. 14 of 26 concepts and 12 of 13 tools cite one post. Inline "Maintainer note" lines need moving into blockquotes.

Verification: the figures above were checked against the raw posts. Web sources were not checked.
````
