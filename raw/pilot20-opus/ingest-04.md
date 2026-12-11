# pilot20-opus ingest-04

- Model: `claude-opus-5-5`
- Started (UTC): 2026-12-10T09:46:57.490Z
- Last message (UTC): 2026-12-10T09:50:15.398Z

## Prompt

````text
You are the maintainer of an LLM wiki at <RUNS>/pilot20-opus/llm-wiki. Read <RUNS>/pilot20-opus/llm-wiki/AGENTS.md first and follow it exactly. You have no memory of previous sessions; the wiki itself is your memory.

Operation: ingest ONE source, the blog post <RUNS>/pilot20-opus/src/content/blog/how-to-build-a-reliable-coding-agent-harness.mdx. Use today's date 2026-12-10 in the log.

Rules: write only inside llm-wiki/. Do not run git. Do not fetch the web. Do not modify the post.

When finished, reply with: pages created (paths), pages updated (paths), anything you found ambiguous or hard to decide, and any schema change you would propose. Keep the report under 250 words.
````

## Final report

````text
Ingest is done. All links resolve, and index.md lists all 105 pages.

**Pages created (19):** all under `llm-wiki/wiki/`
- `posts/how-to-build-a-reliable-coding-agent-harness.md`
- `concepts/`: `repository-navigation`, `executable-controls`, `independent-test-oracle`, `diff-coverage`, `proportional-verification`, `structural-erosion`, `trajectory-observability`, `harness-evaluation`
- `tools/swe-bench-verified.md`
- `sources/`: `bai-ai-agents-spend-money`, `chen-agent-generated-tests`, `dipongkor-test-coverage-agentic-prs`, `konstantinou-coding-before-testing`, `le-when-names-disappear`, `li-sting-mutation-regression-suites`, `orlanski-slopcodebench`, `paipuru-codecompass`, `trivedi-code-cleanliness`

**Pages updated:**
- `concepts/`: `agent-harness`, `maker-checker-verifier`, `context-engineering`, `loop-metrics`, `loop-failure-modes`, `comprehension-debt`, `loop-stop-conditions`
- `tools/`: `claude-code`, `codex`
- `sources/`: `claude-code-hooks-guide`, `openai-codex-hooks`
- `posts/`: `your-code-looks-professional-can-you-explain-it`, `hype-check-on-loop-engineering`
- `index.md`, `log.md`

**Ambiguous or hard to decide:**
- The two posts define "harness" differently. This post puts verification and the decision about when work is done inside the harness; the hype check gives those jobs to the loop. I kept both definitions and flagged the difference on `concepts/agent-harness`.
- Dipongkor et al. is "to appear" at ICSME in References but "the ICSME 2026 paper" in the body. I recorded it as accepted, not yet published.
- The post's list names "Claude", not "Claude Code", so it may mean the model.
- I chose all the concept page names myself.
- Pi, OpenCode, OpenHands, mini-SWE-agent and SonarQube are only mentioned briefly, so I gave them no pages.
- Three ingested posts now link `code-review-in-the-ai-era-we-need-to-change`, which is still not ingested.

**Proposed schema changes:**
- Give source pages a `## Related` section. Right now a "Related wiki pages" list sits inside "Used to support".
- Say whether benchmarks (SWE-bench Verified, SlopCodeBench) belong under `tools/` or need their own type.
- Add an optional field on source pages for the post's location pointers, such as table or section numbers.
````
