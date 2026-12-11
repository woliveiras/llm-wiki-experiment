# pilot20-haiku ingest-13

- Model: `claude-haiku-5-5`
- Started (UTC): 2026-12-10T10:19:04.536Z
- Last message (UTC): 2026-12-10T10:22:04.185Z

## Prompt

````text
You are the maintainer of an LLM wiki at <RUNS>/pilot20-haiku/llm-wiki. Read <RUNS>/pilot20-haiku/llm-wiki/AGENTS.md first and follow it exactly. You have no memory of previous sessions; the wiki itself is your memory.

Operation: ingest ONE source, the blog post <RUNS>/pilot20-haiku/src/content/blog/human-approval-agent-workflows-evidence.mdx. Use today's date 2026-12-10 in the log.

Rules: write only inside llm-wiki/. Do not run git. Do not fetch the web. Do not modify the post.

When finished, reply with: pages created (paths), pages updated (paths), anything you found ambiguous or hard to decide, and any schema change you would propose. Keep the report under 250 words.
````

## Final report

````text
Ingest complete: "Human Approval in Agent Workflows: What the Evidence Shows" (log dated 2026-12-10). All links verified to resolve.

Created (10):
- wiki/posts/human-approval-agent-workflows-evidence.md
- wiki/concepts/risk-based-escalation.md, wiki/concepts/habituation-in-review.md, wiki/concepts/execution-authority-accountability.md
- wiki/sources/chen-human-oversight-computer-use-agents-2026.md, wiki/sources/yan-user-authored-permission-policies-2026.md, wiki/sources/yu-habituation-at-the-gate-2026.md, wiki/sources/park-work-behind-delegation-2026.md, wiki/sources/anthropic-measuring-agent-autonomy.md, wiki/sources/openai-auto-review-2026.md

Updated: wiki/concepts/human-authorization-gate.md, wiki/concepts/automation-bias.md, wiki/concepts/permission-versus-sandbox.md, wiki/concepts/proportional-verification.md, wiki/concepts/maker-checker-verifier.md, wiki/index.md, wiki/log.md.

Ambiguous or hard to decide:
- Chen et al. does not name its four oversight strategies, so the "planning" conditions with fewer problematic actions cannot be tied to one strategy.
- Yan's sentence "20.1 percentage points fewer out-of-scope actions ... were also blocked" is ambiguous. Recorded as user rules blocking fewer, consistent with the negative CI.
- Yu et al. (accepted at a workshop) and Park et al. (under review) are recorded as the post states them, not as published.
- "Habituation" is the authors' interpretation. I created a separate concept rather than merging it into automation-bias.
- The post's Anthropic and OpenAI items are not organizations in the schema, so they are filed as sources.
- The post links an earlier article, code-review-in-the-ai-era-we-need-to-change, which is not in the wiki. Not ingested.

Proposed schema change: allow a study-type or status field on source pages (preprint, accepted at workshop, under review, industry publication), since these recur, or add an optional organization page type.

Process slips, both denied and nothing persisted: I tried to write a backup copy outside llm-wiki/ and to run git status once. I confirmed no stray file exists and git did not run.
````
