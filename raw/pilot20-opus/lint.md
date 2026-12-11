# pilot20-opus lint

- Model: `claude-opus-5-5`
- Started (UTC): 2026-12-10T14:20:03.829Z
- Last message (UTC): 2026-12-10T14:22:11.060Z

## Prompt

````text
You are the maintainer of an LLM wiki at <RUNS>/pilot20-opus/llm-wiki. Read its AGENTS.md first and run the Lint operation over the whole wiki. You have no memory of previous sessions; maintainer notes and log.md hold what earlier sessions noticed.

Rules: read-only. Do NOT edit any file (including log.md), do not run git, do not fetch the web. You may open raw posts in ../src/content/blog/ to confirm a finding before reporting it; mark each finding as "confirmed in post" or "from wiki only".

Reply with, under 600 words:
1. Findings grouped by the lint categories in AGENTS.md, most useful to the blog author first. For each: what, where (page and post), and a suggested action.
2. Proposed post ideas: topics that recur across posts without a post of their own (max 5), each with the pages that support it.
3. Your view of the wiki's own structural problems (duplicates, over-splitting, naming), max 5 bullets.
4. A log.md entry in the schema's format that I will append for you.
````

## Final report

````text
**Wiki lint, 2026-12-10.** No files were edited and I ran no git commands. The checks covered all 20 post pages, 90 concept pages, 62 tool pages, 263 source pages, plus index.md and log.md. The link graph is clean: there are no broken links and no orphan pages, and index.md matches the files exactly.

## 1. Findings

**Errors in the posts (most useful)**
- The Code Isolation post's conclusion (line 119) says the Codex post runs `cat` and a network probe under different profiles. The Codex post has no code blocks and no such experiment. *Confirmed in post.* Action: change the sentence or add the experiment.
- The worktree post has `pubDate 2026-08-14` but says the docs were checked "August 16, 2026". The sequel (pubDate 08-15) says it checked them on August 15. *Confirmed in post.* Action: fix the date, probably to August 14 or 15.
- The bubble post still contains the author marker "(???)" at line 153. On lines 63–65, the Warburg gap is "235 days, roughly eight months" and then "seven months had passed". *Confirmed in post.* Action: remove the marker and pick one figure.
- The Code Isolation intro promises to explain Codex sandboxing, but the body never does. *From wiki only.*

**Contradictions between posts**
- The buying guide's "Features mentioned for each tool" matrix marks Copilot ❌ for CLI and cloud agents. The execution-boundaries post covers "Copilot CLI local and cloud sandboxes" and the Copilot cloud agent. *Confirmed in post.* Action: rename the matrix to make clear it lists only features the post discusses, or correct the cells. The Cursor CLI and MCP cells are the same kind of problem.
- On Cursor cloud agents, the worktree post says "isolated Ubuntu machine" and the boundaries post says "Firecracker microVM". *Confirmed in post.* These may both be true, but no post says so.
- The posts frame some ideas differently but don't conflict. The pages flag each one: comprehension debt (a loop metric vs a diagnostic), harness scope (the hype check vs the harness post), worktree as a "safety boundary" vs "not a security sandbox", and "authority" (credentials vs decision rights). *From wiki only.*

**Claims that may be stale**
- Several statuses were checked in August 2026: Claude Code on the web as a research preview, the Copilot sandboxes as experimental, Copilot MCP as beta and Agentic Workflows as preview. Mistral Code's private beta dates from June 2025. Action: check these again.
- The hype check links Codex docs at developers.openai.com. Later posts use learn.chatgpt.com, and the wiki merged the two without checking they are the same page. Action: check the hype check's links.
- The FastAPI post says Gunicorn's UvicornWorker was "dropped in newer Uvicorn versions" without naming a version. The OpenBot tutorial pins v0.81.0 but downloads the current release.

**Missing cross-links**
- The hype check and the human-approval post share four concepts but link nothing either way: stop conditions, metrics, maker-checker-verifier and spec-driven development.
- The same applies to the buying guide and the execution-boundaries post, and to the internal-platforms post and the bot-on-laptop post.
- The Sentry post uses a read-only Sentry MCP (*confirmed in post*), but its page doesn't link `tools/model-context-protocol`. That tool page cites only the Codex post.

**Linked posts that haven't been ingested**
- `code-review-in-the-ai-era-we-need-to-change` is linked by 8 raw posts. Ingest it first.
- `how-experienced-developers-actually-use-ai-agents-in-their-daily-work` is also linked but not ingested.
- `using-sentry-mcp-to-identify-and-prioritize-high-impact-issues` is a natural companion to the Sentry triage post, though no post links it.

**External sources cited by several posts**
- 21 sources are cited by two or more posts; Codex cloud environments is cited by three.
- Five studies are shared by the harness and navigable-code posts: Bai, Le, Orlanski, Paipuru and Trivedi.
- The two METR studies are shared by the intention post and the buying guide.

## 2. Post ideas
I only checked slugs, so these are inferred gaps, not confirmed ones.
1. **Credentials for agents.** The least-privilege page draws on 8 posts, from per-loop scoping to per-identity scoping to a separate publish job: `concepts/least-privilege-credentials`, `boundary-collapse`.
2. **Test oracles the model doesn't control.** 8 posts: `concepts/independent-test-oracle`, `maker-checker-verifier`, `proportional-verification`.
3. **Prompt injection in agent pipelines.** 4 posts, all of them practical: `concepts/prompt-injection`, `executable-controls`.
4. **Measuring an agent loop.** 7 posts: `concepts/loop-metrics`, `cost-per-accepted-task`, `trajectory-observability`.
5. **Idempotency and durable state for agent workflows.** The same mechanism shows up at two layers: `concepts/durable-run-state`, `deterministic-selection`.

## 3. Structural problems
- **Too many single-post pages.** 74 concept and tool pages cite only one post. Six bubble concept pages come from one post, and seven come from the FastAPI post. Consider folding them into the post pages.
- **Near-duplicate source pages.** `github-copilot-coding-agent` and `github-copilot-cloud-agent` may be the same page; so may `claude-code-sandboxing-docs` and `anthropic-claude-code-sandboxing`. Two Alphabet pages and the six OWASP pages overlap.
- **Splitting rules changed between ingests.** Sources were split one page per URL in some ingests and one per reference line in others. The schema should pick one rule.
- **Maintainer-chosen names hide the posts' own terms.** Examples are `comprehension-test`, `replacement-levels` and `diagnosis-first-experimentation`. Add the post's own term or an alias line.
- **The schema doesn't model companies, off-topic domains or source relations.** There is no type for companies or domains, and no Related section for sources. That's why company figures live on post and source pages, and why source pages tuck a related list inside "Used to support".

## 4. log.md entry
```text
## [2026-12-10] lint | Whole wiki
- created: none
- updated: none
- notes: First lint. No broken links or orphans; index matches files. Confirmed in posts: isolation post claims a cat/network experiment the Codex post lacks; worktree post "August 16" check date after pubDate 08-14; bubble post "(???)" marker and 235 days/eight vs seven months; buying-guide matrix marks Copilot CLI/cloud ❌ against execution-boundaries post; Cursor Ubuntu vs Firecracker. Stale candidates: Aug-2026 preview/beta statuses, developers.openai.com Codex links, Gunicorn UvicornWorker, Mistral Code beta. Missing links: hype check <-> human approval, buying guide <-> execution boundaries; Sentry post -> tools/model-context-protocol. Ingest code-review-in-the-ai-era-we-need-to-change (8 inbound). 74 single-post concept/tool pages; possible duplicate Copilot and Claude Code sandboxing source pages; source-splitting rule inconsistent.
```
````
