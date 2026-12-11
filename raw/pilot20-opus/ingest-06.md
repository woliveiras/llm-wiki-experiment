# pilot20-opus ingest-06

- Model: `claude-opus-5-5`
- Started (UTC): 2026-12-10T09:54:07.961Z
- Last message (UTC): 2026-12-10T10:00:04.467Z

## Prompt

````text
You are the maintainer of an LLM wiki at <RUNS>/pilot20-opus/llm-wiki. Read <RUNS>/pilot20-opus/llm-wiki/AGENTS.md first and follow it exactly. You have no memory of previous sessions; the wiki itself is your memory.

Operation: ingest ONE source, the blog post <RUNS>/pilot20-opus/src/content/blog/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms.mdx. Use today's date 2026-12-10 in the log.

Rules: write only inside llm-wiki/. Do not run git. Do not fetch the web. Do not modify the post.

When finished, reply with: pages created (paths), pages updated (paths), anything you found ambiguous or hard to decide, and any schema change you would propose. Keep the report under 250 words.
````

## Final report

````text
I ingested the platforms post. Every page goes through the `wiki/` links, and the index now lists 157 entries, one for each page. All paths are under `llm-wiki/wiki/`.

**Created (48):**
- `posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms`
- Concepts (7): `control-plane-ownership`, `inference-capacity-economics`, `inference-topology`, `internal-ai-gateway`, `internal-coding-agent-platform`, `model-routing`, `replacement-levels`
- Tools (16): `cloudflare-ai-gateway`, `workers-ai`, `code-puppy`, `codecompose`, `codefuse`, `continue`, `gitlab-duo-self-hosted`, `mellum`, `mistral-code`, `ollama`, `opencode`, `qoder`, `samsung-code-i`, `sglang`, `vllm`, `zup-codegen`
- Sources (24): 16 from References and 8 the post links in the text only. The log has the full list.

**Updated:**
- Concepts: `agent-harness`, `process-sandbox`, `least-privilege-credentials`, `executable-controls`, `trajectory-observability`, `harness-evaluation`, `prompt-injection`
- Tools: `claude-code`, `codex`, `github-copilot`, `fastapi`
- Posts: `how-to-build-a-reliable-coding-agent-harness` (its note that OpenCode had no page was out of date), `hype-check-on-loop-engineering`
- `index.md` and `log.md`

**Ambiguous or hard to decide:**
- The post is built around company case studies, but the schema has no page type for companies. Cloudflare, Walmart, Infralovers, ABANCA and the others ended up on product pages or the post page.
- References give only titles and URLs. Dates come from the body text, and several titles are descriptive or guessed from URL slugs; each one is flagged on its page.
- The post links arXiv HTML pages instead of abstract pages and gives no review status.
- The post contradicts itself in three places: Infralovers' models (30B and 8B) against "the same 14-billion-parameter model", Mellum's size ("fewer than four billion" against "four-billion"), and CodeCompose's language count ("more than nine" against "nine").
- The post defines the harness in a third way, as infrastructure the company operates. Each page involved notes it alongside the other two definitions.
- MCP now appears in several posts but has no page.

**Proposed schema changes:**
- Add a page type for companies or case studies.
- Add a `## Related` section to source pages. Earlier ingests already work around its absence.
- Add a rule for sources linked only in the body text.
````
