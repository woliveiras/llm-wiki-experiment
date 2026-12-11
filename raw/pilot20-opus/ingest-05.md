# pilot20-opus ingest-05

- Model: `claude-opus-5-5`
- Started (UTC): 2026-12-10T09:50:28.135Z
- Last message (UTC): 2026-12-10T09:52:57.470Z

## Prompt

````text
You are the maintainer of an LLM wiki at <RUNS>/pilot20-opus/llm-wiki. Read <RUNS>/pilot20-opus/llm-wiki/AGENTS.md first and follow it exactly. You have no memory of previous sessions; the wiki itself is your memory.

Operation: ingest ONE source, the blog post <RUNS>/pilot20-opus/src/content/blog/writing-code-coding-agents-can-navigate.mdx. Use today's date 2026-12-10 in the log.

Rules: write only inside llm-wiki/. Do not run git. Do not fetch the web. Do not modify the post.

When finished, reply with: pages created (paths), pages updated (paths), anything you found ambiguous or hard to decide, and any schema change you would propose. Keep the report under 250 words.
````

## Final report

````text
I ingested writing-code-coding-agents-can-navigate.mdx. All wiki links resolve. I wrote only inside llm-wiki/, ran no git, did not fetch the web and did not touch the post.

**Pages created** (all under llm-wiki/wiki/)
- posts/writing-code-coding-agents-can-navigate.md
- concepts/discoverable-boundary.md
- concepts/hidden-dependency.md
- concepts/smallest-coherent-change.md

**Pages updated**
- concepts/: repository-navigation, context-engineering, structural-erosion, trajectory-observability, independent-test-oracle, maker-checker-verifier, agent-harness, harness-evaluation, executable-controls, loop-failure-modes
- tools/: claude-code, swe-bench-verified
- sources/: trivedi-code-cleanliness, le-when-names-disappear, paipuru-codecompass, orlanski-slopcodebench, bai-ai-agents-spend-money
- posts/how-to-build-a-reliable-coding-agent-harness (related post)
- llm-wiki/index.md and llm-wiki/log.md

**Ambiguous or hard to decide**
- The post covers much of the same ground as the harness post. It cites 5 of the harness post's 9 sources and repeats their figures with more detail. I had to choose between new pages and extending existing ones. I extended repository-navigation and created three code-side concepts. All three page names are my choice.
- The links go one way: this post links the harness post three times, but the harness post does not link back. why-git-worktrees-matter-coding-agents links here and is not ingested yet.
- Small mismatches between the two posts, both flagged on the pages:
  - Bai et al. has no "version 2" here, but the harness post lists it.
  - Le et al.'s score is "87.3" here and "87.3%" on the harness post page.
- The post says "In my experience" a focused review works better. I recorded that as the author's claim, not as evidence.
- The slug and the title differ.

**Proposed schema changes**
- Add a `## Related` section to source pages. The pages currently use an informal "Related wiki pages:" list.
- Add a convention for companion posts that cite the same sources, so repeated figures aren't duplicated on every concept page.
````
