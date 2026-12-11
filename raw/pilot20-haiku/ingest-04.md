# pilot20-haiku ingest-04

- Model: `claude-haiku-5-5`
- Started (UTC): 2026-12-10T09:40:10.541Z
- Last message (UTC): 2026-12-10T09:46:50.265Z

## Prompt

````text
You are the maintainer of an LLM wiki at <RUNS>/pilot20-haiku/llm-wiki. Read <RUNS>/pilot20-haiku/llm-wiki/AGENTS.md first and follow it exactly. You have no memory of previous sessions; the wiki itself is your memory.

Operation: ingest ONE source, the blog post <RUNS>/pilot20-haiku/src/content/blog/how-to-build-a-reliable-coding-agent-harness.mdx. Use today's date 2026-12-10 in the log.

Rules: write only inside llm-wiki/. Do not run git. Do not fetch the web. Do not modify the post.

When finished, reply with: pages created (paths), pages updated (paths), anything you found ambiguous or hard to decide, and any schema change you would propose. Keep the report under 250 words.
````

## Final report

````text
Ingest complete: "How to Build a Reliable Coding-Agent Harness" (2026-12-10). Wiki root: <RUNS>/pilot20-haiku/llm-wiki. Link check: 94 pages, no broken links, every page indexed.

Pages created (under wiki/):
- posts/how-to-build-a-reliable-coding-agent-harness.md
- concepts/: agent-navigation, executable-controls, independent-oracle, longitudinal-erosion, mutation-testing, proportional-verification, run-variance, trajectory-telemetry (.md)
- tools/: claude-code, mini-swe-agent, openhands, sonarqube (.md)
- sources/: bai-token-consumption-agentic-coding-2026, chen-agent-generated-tests-2026, dipongkor-agentic-pr-coverage-2026, konstantinou-coding-before-testing-2026, le-when-names-disappear-2025, li-regression-suite-mutation-2026, orlanski-slopcodebench-2026, paipuru-codecompass-2026, trivedi-code-cleanliness-2026 (.md)

Pages updated: wiki/concepts/harness-engineering.md (broader post definition, scope maintainer note), wiki/concepts/loop-failure-modes.md, wiki/concepts/maker-checker-verifier.md, wiki/posts/hype-check-on-loop-engineering.md, wiki/posts/your-code-looks-professional-can-you-explain-it.md (cross-links), index.md, log.md.

Ambiguous or hard to decide:
- The body calls arXiv:2604.01518 "STING," but the reference gives a different title. I used the reference title.
- The token study gives "roughly 1,000 times" in the abstract and 3,500 and 1,200 times in the body. Both are recorded.
- Dipongkor et al. is "to appear" at ICSME 2026 per the post. Not verified.
- No web fetch, so no arXiv record was checked. All figures are as the post states them.
- The reference architecture and the routine, significant, and critical tiers are the post's synthesis. Its sources did not test them.
- Codex, Pi, and OpenCode appear once with no claims, so I created no pages for them.

Schema changes I would propose:
- Add a "Verified against primary record" field to source pages. This ingest had no web access, so every source page records "no."
- Allow a benchmarks or models category. SWE-bench Verified and named models (Claude Sonnet 4.6, GPT-5.2) recur across sources and currently have no page.
````
