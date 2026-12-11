# pilot20-opus ingest-01

- Model: `claude-opus-5-5`
- Started (UTC): 2026-12-10T09:32:34.918Z
- Last message (UTC): 2026-12-10T09:35:07.169Z

## Prompt

````text
You are the maintainer of an LLM wiki at <RUNS>/pilot20-opus/llm-wiki. Read <RUNS>/pilot20-opus/llm-wiki/AGENTS.md first and follow it exactly. You have no memory of previous sessions; the wiki itself is your memory.

Operation: ingest ONE source, the blog post <RUNS>/pilot20-opus/src/content/blog/hype-check-on-loop-engineering.mdx. Use today's date 2026-12-10 in the log.

Rules: write only inside llm-wiki/. Do not run git. Do not fetch the web. Do not modify the post.

When finished, reply with: pages created (paths), pages updated (paths), anything you found ambiguous or hard to decide, and any schema change you would propose. Keep the report under 250 words.
````

## Final report

````text
I ingested the loop engineering post. The wiki was empty, so every page is new. All links resolve, and every link has a link back.

**Pages created** (all under `<RUNS>/pilot20-opus/llm-wiki/wiki/`):
- `posts/hype-check-on-loop-engineering.md`
- 16 concept pages in `concepts/`: loop-engineering, agent-harness, agentic-workflow, subagent, maker-checker-verifier, loop-stop-conditions, closed-and-open-loops, worktree-isolation, process-sandbox, least-privilege-credentials, prompt-injection, context-engineering, loop-metrics, comprehension-debt, loop-failure-modes, spec-driven-development
- 3 tool pages in `tools/`: codex, claude-code, geremmyas
- 18 source pages in `sources/`, one per reference.

**Pages updated:** `llm-wiki/index.md` (first entries) and `llm-wiki/log.md` (entry dated 2026-12-10).

**Ambiguous or hard to decide:**
- The post lists all 18 references only at the end and never links one next to a claim. So every "Used to support" entry is my own inference, and each is marked with a maintainer note.
- One reference (Zhou et al., Language Agent Tree Search) supports nothing in the body.
- The arXiv papers have only a year: no version, no submission date, no review status. Most OpenAI, Anthropic and OWASP docs have no date. This falls short of the blog's own reference rules and is flagged for a human look.
- The post links to a post that isn't ingested yet (code-review-in-the-ai-era-we-need-to-change) and to a chapter of the author's book. I gave neither a page and mentioned them as plain text.
- I nearly made pages for minor items (pnpm, tsc, biome, AGENTS.md) and left them out.

**Proposed schema changes:**
1. Add a `## Related` section to source pages. For now I put their links back to concept and tool pages under a "Related wiki pages:" line inside "Used to support".
2. Say how to handle references that appear only in a reference list, for example marking them "reference-list only".
3. Add a rule for internal targets that have no page yet (posts not ingested, book chapters), either as stub pages or as plain-text mentions.
````
