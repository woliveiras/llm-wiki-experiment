# pilot20-haiku ingest-20

- Model: `claude-haiku-5-5`
- Started (UTC): 2026-12-10T10:48:13.031Z
- Last message (UTC): 2026-12-10T10:52:06.838Z

## Prompt

````text
You are the maintainer of an LLM wiki at <RUNS>/pilot20-haiku/llm-wiki. Read <RUNS>/pilot20-haiku/llm-wiki/AGENTS.md first and follow it exactly. You have no memory of previous sessions; the wiki itself is your memory.

Operation: ingest ONE source, the blog post <RUNS>/pilot20-haiku/src/content/blog/how-much-autonomy-should-an-ai-agent-have.mdx. Use today's date 2026-12-10 in the log.

Rules: write only inside llm-wiki/. Do not run git. Do not fetch the web. Do not modify the post.

When finished, reply with: pages created (paths), pages updated (paths), anything you found ambiguous or hard to decide, and any schema change you would propose. Keep the report under 250 words.
````

## Final report

````text
Ingested <RUNS>/pilot20-haiku/src/content/blog/how-much-autonomy-should-an-ai-agent-have.mdx into the wiki (log entry dated 2026-12-10). No git, no web fetch, post not modified.

Pages created:
- <RUNS>/pilot20-haiku/llm-wiki/wiki/posts/how-much-autonomy-should-an-ai-agent-have.md
- wiki/concepts/agent-autonomy.md, delegation-contract.md, fixed-workflow-baseline.md, unknown-outcome-reconciliation.md
- wiki/sources/anthropic-building-effective-agents.md, anthropic-demystifying-evals-for-agents.md, featonby-making-retries-safe-idempotent-apis.md, parasuraman-sheridan-wickens-2000.md, yao-tau-bench-2025.md

Pages updated: 12 concepts (human-authorization-gate, idempotent-task-creation, stop-conditions, independent-oracle, cost-per-accepted-task, risk-based-escalation, execution-authority-accountability, ambient-authority, agentic-loop, subagents, harness-engineering, trajectory-telemetry), sources/owasp-llm06-excessive-agency.md, posts/human-approval-agent-workflows-evidence.md, index.md, log.md. All wiki links in touched files resolve.

Ambiguous or hard to decide:
- The body has no inline links to the six References. Anthropic's two articles, Featonby, and OWASP are recorded as listed only, with no attributed claim.
- The decision list is the post's account of Parasuraman et al.; the 2000 paper was not checked.
- The numeric limits (six tool calls, 30 seconds) are "one starting point" with no basis. They differ from the hype-check post's sample contract. Both are marked illustrative.
- The post's advice to approve money movements per action and let reads run is not tied to any cited study. A maintainer note links it to habituation-in-review as a synthesis.
- The post does not name the payment provider's idempotency mechanism.
- Arithmetic in the worked example checks out (62%, 80%, USD 3 per verified resolution).

Schema change I would propose: a convention for sources listed only in References. Currently "Used to support" must hold a bullet, so I wrote a "listed only, no attributed claim" line. A named convention would make that consistent across ingests.
````
