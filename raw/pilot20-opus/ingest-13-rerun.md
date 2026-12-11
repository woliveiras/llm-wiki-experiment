# pilot20-opus ingest-13-rerun

- Model: `claude-opus-5-5`
- Started (UTC): 2026-12-10T10:26:36.622Z
- Last message (UTC): 2026-12-10T10:29:11.636Z

## Prompt

````text
You are the maintainer of an LLM wiki at <RUNS>/pilot20-opus/llm-wiki. Read <RUNS>/pilot20-opus/llm-wiki/AGENTS.md first and follow it exactly. You have no memory of previous sessions; the wiki itself is your memory.

Operation: ingest ONE source, the blog post <RUNS>/pilot20-opus/src/content/blog/human-approval-agent-workflows-evidence.mdx. Use today's date 2026-12-10 in the log.

Rules: write only inside llm-wiki/. Do not run git. Do not fetch the web. Do not modify the post.

When finished, reply with: pages created (paths), pages updated (paths), anything you found ambiguous or hard to decide, and any schema change you would propose. Keep the report under 250 words.
````

## Final report

````text
I ingested "Human Approval in Agent Workflows: What the Evidence Shows". Every wiki link resolves to an existing page.

**Pages created (all under llm-wiki/wiki/):**
- `posts/human-approval-agent-workflows-evidence.md`
- `concepts/human-oversight-strategies.md`, `concepts/approval-habituation.md`, `concepts/intervention-points.md`, `concepts/execution-authority-accountability.md`
- `sources/chen-human-oversight-computer-use-agents.md`, `sources/yan-user-authored-permission-policies.md`, `sources/yu-habituation-at-the-gate.md`, `sources/park-work-behind-delegation.md`, `sources/openai-auto-review-agent-actions.md`, `sources/anthropic-measuring-agent-autonomy.md`

**Pages updated:**
- concepts: `approval-policy`, `automation-bias`, `proportional-verification`, `progressive-rollout`, `loop-stop-conditions`, `loop-metrics`, `maker-checker-verifier`
- posts (Related posts links back): `automating-weekly-sentry-triage-github-actions-copilot`, `coding-agent-execution-boundaries`, `how-to-build-a-reliable-coding-agent-harness`, `your-code-looks-professional-can-you-explain-it`
- `index.md`, `log.md`

**Ambiguous or hard to decide:**
- The post only links code-review-in-the-ai-era-we-need-to-change, which is not ingested. Seven posts now link it. So every related-post link is my own.
- No tool pages. The OpenAI and Anthropic sources name no product, so I didn't link them to Codex or Claude Code.
- "Authority" means a person's decision rights here, but agent credentials in the execution-boundaries post. I flagged this on both sides.
- I left out a link to spec-driven-development. The post's "previous article" on specs is probably the code-review post.
- The post gives no numbers for the habituation comment decline.
- This Chen is a different author from the one on `sources/chen-agent-generated-tests`. I added a note.
- I chose the concept names myself.

**Proposed schema changes:**
- Add an optional "Editorial status" field to source references (preprint, accepted, under review, industry). The blog's AGENTS.md now requires this, and the current format has no slot for it.
- Add a convention for stub entries of linked-but-uningested posts, so links like code-review-in-the-ai-era stop repeating as "Not ingested" notes.
````
