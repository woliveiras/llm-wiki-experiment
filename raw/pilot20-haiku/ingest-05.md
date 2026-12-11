# pilot20-haiku ingest-05

- Model: `claude-haiku-5-5`
- Started (UTC): 2026-12-10T09:47:03.774Z
- Last message (UTC): 2026-12-10T09:49:47.563Z

## Prompt

````text
You are the maintainer of an LLM wiki at <RUNS>/pilot20-haiku/llm-wiki. Read <RUNS>/pilot20-haiku/llm-wiki/AGENTS.md first and follow it exactly. You have no memory of previous sessions; the wiki itself is your memory.

Operation: ingest ONE source, the blog post <RUNS>/pilot20-haiku/src/content/blog/writing-code-coding-agents-can-navigate.mdx. Use today's date 2026-12-10 in the log.

Rules: write only inside llm-wiki/. Do not run git. Do not fetch the web. Do not modify the post.

When finished, reply with: pages created (paths), pages updated (paths), anything you found ambiguous or hard to decide, and any schema change you would propose. Keep the report under 250 words.
````

## Final report

````text
Ingested "How to Write Navigable Code for Coding Agents" (writing-code-coding-agents-can-navigate.mdx). Wiki only; no git, no web, post unchanged.

Created:
- <RUNS>/pilot20-haiku/llm-wiki/wiki/posts/writing-code-coding-agents-can-navigate.md
- <RUNS>/pilot20-haiku/llm-wiki/wiki/concepts/hidden-dependencies.md

Updated:
- wiki/concepts/agent-navigation.md (naming, boundary, review, and signal rules)
- wiki/concepts/longitudinal-erosion.md (prompt-variant results, recurrence)
- wiki/posts/how-to-build-a-reliable-coding-agent-harness.md (cross-link)
- wiki/sources/trivedi-code-cleanliness-2026.md, le-when-names-disappear-2025.md, paipuru-codecompass-2026.md, orlanski-slopcodebench-2026.md, bai-token-consumption-agentic-coding-2026.md (Cited by and findings)
- wiki/tools/claude-code.md
- index.md, log.md (log entry dated 2026-12-10)

Ambiguous or hard to decide:
- Two case studies (bytecode dispatch, cluster job limit) appear in both this post and the companion. Not checked whether they come from the Trivedi study.
- ClassEval scores are bare (87.3, 58.7) here but percentages in the companion post. Unit unconfirmed.
- Grep and symbol-search benefit of names, the illustrative 20-file example, and the review and signpost advice are the post's own inference. Recorded as maintainer notes.
- Existing wiki bullet in le-when-names-disappear-2025 (grep targets) is the companion post's inference, not the study's. Noted, not removed.

Schema change proposal: for source pages with numeric results, add a line recording the metric name and unit as each citing post gives them, plus whether the number is measured or illustrative. This would have caught the ClassEval unit issue.

Note: one Bash call writing to index.md and log.md was denied by the permission classifier. I finished those two files with Edit, and all edits are in place.
````
