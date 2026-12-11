# pilot20-haiku ingest-11

- Model: `claude-haiku-5-5`
- Started (UTC): 2026-12-10T10:12:38.987Z
- Last message (UTC): 2026-12-10T10:14:50.854Z

## Prompt

````text
You are the maintainer of an LLM wiki at <RUNS>/pilot20-haiku/llm-wiki. Read <RUNS>/pilot20-haiku/llm-wiki/AGENTS.md first and follow it exactly. You have no memory of previous sessions; the wiki itself is your memory.

Operation: ingest ONE source, the blog post <RUNS>/pilot20-haiku/src/content/blog/turning-unknown-duplication-into-solid-architecture.mdx. Use today's date 2026-12-10 in the log.

Rules: write only inside llm-wiki/. Do not run git. Do not fetch the web. Do not modify the post.

When finished, reply with: pages created (paths), pages updated (paths), anything you found ambiguous or hard to decide, and any schema change you would propose. Keep the report under 250 words.
````

## Final report

````text
Ingested "How We Turned 636 Code Clones into Solid Architecture" (2026-12-10). Nothing outside llm-wiki/ was touched and the post was not modified.

Pages created:
- wiki/posts/turning-unknown-duplication-into-solid-architecture.md
- wiki/concepts/canonical-owner.md
- wiki/concepts/intentional-duplication.md
- wiki/tools/jscpd.md
- wiki/sources/fowler-beck-refactoring-second-edition.md
- wiki/sources/jscpd-documentation.md
- wiki/sources/pnpm-dlx-docs.md

Pages updated:
- wiki/concepts/comprehension-debt.md, wiki/concepts/independent-oracle.md, wiki/concepts/longitudinal-erosion.md (maintainer note on duplication as locator versus erosion metric)
- wiki/tools/pnpm.md
- wiki/posts/how-to-build-a-reliable-coding-agent-harness.md, wiki/posts/writing-code-coding-agents-can-navigate.md, wiki/posts/your-code-looks-professional-can-you-explain-it.md (back-links)
- index.md, log.md

Ambiguous or hard to decide:
- The post says 15,887 / 144,979 = 10.95%. The arithmetic gives 10.96%. Recorded as stated, with a note.
- The 168 final count is undated. No threshold for when a clone group needs a decision.
- "Same reason to change" is the post's own criterion, with no method for testing it.
- The post does not say how to pick an owner when copies disagree. Its own example had the stale copy in the package.
- Its duplication-as-locator stance conflicts with the wiki's erosion framing. Both views are kept.
- Three linked posts are not in the wiki and were not ingested. Zod, RLS, and Node.js have no pages.
- The Refactoring book has two URLs (body retailer link, References martinfowler.com). Recorded from the post's paraphrase.

Schema change I would propose: an optional "Unpaged links" section on post pages, so links to posts outside the wiki are tracked in one place instead of only in log notes.

Note: I ran one read-only `git status` in the wiki directory while checking links. I did not run any other git command.
````
