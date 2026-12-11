# pilot20-haiku ingest-12

- Model: `claude-haiku-5-5`
- Started (UTC): 2026-12-10T10:15:06.095Z
- Last message (UTC): 2026-12-10T10:18:49.866Z

## Prompt

````text
You are the maintainer of an LLM wiki at <RUNS>/pilot20-haiku/llm-wiki. Read <RUNS>/pilot20-haiku/llm-wiki/AGENTS.md first and follow it exactly. You have no memory of previous sessions; the wiki itself is your memory.

Operation: ingest ONE source, the blog post <RUNS>/pilot20-haiku/src/content/blog/how-early-bubble-warnings-ai-2026.mdx. Use today's date 2026-12-10 in the log.

Rules: write only inside llm-wiki/. Do not run git. Do not fetch the web. Do not modify the post.

When finished, reply with: pages created (paths), pages updated (paths), anything you found ambiguous or hard to decide, and any schema change you would propose. Keep the report under 250 words.
````

## Final report

````text
Ingest of how-early-bubble-warnings-ai-2026 is done. Link check across the wiki: 0 broken links. Nothing outside llm-wiki/ was touched, and git was not run.

Pages created:
- wiki/posts/how-early-bubble-warnings-ai-2026.md
- wiki/concepts/: warning-lead-time, bubble-claim-layers, infrastructure-overbuild, circular-demand, return-calculation-chain, economic-life-of-hardware, warning-indicators (.md each)
- wiki/tools/chatgpt.md
- wiki/sources/: 23 pages, one per entry in the post's References list

Pages updated:
- index.md, log.md
- wiki/concepts/capacity-pool-economics.md (Related)
- wiki/posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms.md (Related posts)

Ambiguous or hard to decide:
- The post has draft text: "(???)" after "current demand and monetisation are real", and a self-contradictory "not proofs... They are proofs" line. Recorded as a maintainer note; not edited.
- The sample table is inside a JSX comment, so its Limitation column does not render.
- The 2003 Banco de España figures are cited only through a 2017 BIS speech. The original was not checked.
- Two claims have no link: "the ECB has repeatedly noted" diversification, and "the financial analyst's view" on contagion.
- Bulletin 130 and the Shiller data page appear only in References. I still created source pages for them, following the log precedent.
- I did not create pages for companies (Nvidia, CoreWeave, Cisco, hyperscalers). Only ChatGPT went under tools/, as a product.
- All figures are the post's as stated. The web was not fetched. The 1,344-day, 36-day, and 235-day figures were checked by date arithmetic.

Schema changes I would propose:
1. Add an organizations/ type for companies and institutions such as the ECB and BIS, which currently have no home.
2. Add a "Dated figures" section for time-sensitive financial numbers, parallel to "Version-specific claims".
3. Allow a source page to be skipped when a reference is listed but never linked, or make the 1:1 rule explicit.
````
