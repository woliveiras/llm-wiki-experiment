# r1-opus ingest-06

- Model: `claude-opus-5-5`
- Started (UTC): 2026-12-10T08:51:19.060Z
- Last message (UTC): 2026-12-10T08:54:00.972Z

## Prompt

````text
You are the maintainer of an LLM wiki at <BLOG>/llm-wiki. Read <BLOG>/llm-wiki/AGENTS.md first and follow it exactly. You have no memory of previous sessions; the wiki itself is your memory.

Operation: ingest ONE source, the blog post <BLOG>/src/content/blog/how-much-autonomy-should-an-ai-agent-have.mdx. Use today's date 2026-12-10 in the log.

Rules: write only inside llm-wiki/. Do not run git. Do not fetch the web. Do not modify the post.

When finished, reply with: pages created (paths), pages updated (paths), anything you found ambiguous or hard to decide, and any schema change you would propose. Keep the report under 250 words.
````

## Final report

````text
Ingested how-much-autonomy-should-an-ai-agent-have (log entry dated 2026-12-10). All paths below are under <BLOG>/llm-wiki/.

**Pages created (11):**
- `wiki/posts/how-much-autonomy-should-an-ai-agent-have.md`
- Concepts: `wiki/concepts/agent-autonomy.md`, `delegation-contract.md`, `fixed-workflow-baseline.md`, `idempotent-retry.md`, `delegated-work-evaluation.md`
- Sources: `wiki/sources/anthropic-2024-building-effective-agents.md`, `parasuraman-2000-types-levels-human-interaction-automation.md`, `featonby-2021-making-retries-safe-idempotent-apis.md`, `anthropic-2026-demystifying-evals-ai-agents.md`, `yao-2025-tau-bench.md`

**Pages updated:**
- `wiki/sources/owasp-2025-llm06-excessive-agency.md` (now cited by two posts)
- `wiki/concepts/`: agent-harness (summary line now covers agents beyond coding), execution-authority-accountability, per-action-approval, risk-based-escalation, task-scoped-access, human-oversight-of-agents, cost-per-accepted-task, coding-agent-pilot, permission-policy
- `wiki/posts/`: human-approval-agent-workflows-evidence, the-cost-of-a-validated-task-with-ai-coding-agents, running-a-bot-without-access-to-personal-files, how-codex-sandboxes-local-commands (related-post links back to the new post)
- `index.md`, `log.md`

**Ambiguous or hard to decide:**
- **"Authority" means two things.** Here it is what the system's credentials permit. In execution-authority-accountability it is a person's power to decide. I kept both pages and cross-noted the difference.
- **Cost per verified resolution** has the same shape as cost per accepted task. I kept it in the new evaluation concept instead of merging the two.
- **Source mappings:** only Parasuraman and τ-bench are named in the body. The other four references are matched to claims by topic, which is a guess.
- **Links to other posts:** the post links none, so every related-post link on its page is my own connection.
- **Likely editing leftovers in the post:** two near-duplicate sentences introducing the contract table, and "The diagram, actually, shows". I flagged them; the post is unchanged.
- No tool pages, because the post names no product.

**Proposed schema change:** add an optional `## Terminology` subsection to concept pages for terms the posts use with different meanings ("authority", "harness", "policy"), or a single `wiki/glossary.md`.
````
