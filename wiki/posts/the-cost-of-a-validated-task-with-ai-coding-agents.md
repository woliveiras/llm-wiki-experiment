Post (2026-11-25) on choosing a paid AI coding tool by cost per accepted task rather than monthly price, covering OpenCode, Cursor, Claude Code, Codex, Gemini CLI/Antigravity, and GitHub Copilot.

## Claim

A subscription price describes the purchase, not the value; the useful unit is a task that ends up accepted and stays maintainable, including the human time spent reviewing, reworking, and validating. Public evidence cannot rank the six tools by that cost, so the author proposes a narrow pilot on your own tasks ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).

## Key points

- Metadata: title "Which AI Coding Tool Should You Pay For?", published 2026-11-25, tags ai-engineering, ai-agents, software-engineering, engineering-practices, productivity ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- Defines cost per accepted task as subscription plus extra usage plus infrastructure plus hourly cost times human hours, divided by accepted tasks; failed attempts still consume money and attention ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- Lists four reasons: review is work even while the agent waits, retries consume inference and context, speed can matter for a deadline without saving hours, a passing patch can create later maintenance ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- Reads the 2025 METR study (16 maintainers, 246 tasks, 19% longer with AI), the METR follow-up (possibly 18% and 4% faster, but uncertain and with design problems), and Cui et al. (4,867 developers, about 26% more pull requests per week) as measuring different things and giving no universal multiplier ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- Separates model, harness, execution environment, and subscription; the same model can behave differently in two harnesses ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- Cites harness evidence without listed references: Artificial Analysis (US$ 0.11 to US$ 0.62 per attempt for GPT-6 Luna by harness), RUNTA and Baseten (27,280 runs), CursorBench, and a Spotify Claude Code worker (90% fewer bulk-context token reads) ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- Says context files and generic retrieval can raise inference cost; a short verified specification is cheaper to reason about ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- Gives a usage-pattern table (occasional, daily, parallel delegation, solo product, team) with what to try first and what to measure ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- Summarizes plans and features per tool as of November 25, 2026, plus a "features mentioned" matrix ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- Break-even: a US$ 80 monthly upgrade at US$ 50 per hour needs to save 96 minutes of human work per month ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- Hypothetical model over 40 attempts: premium US$ 100 plan at US$ 22.50 per accepted task, basic US$ 20 at US$ 25.39, lower-cost API at US$ 28.67; explicitly not product measurements ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- Pilot steps: two or three task families, acceptance defined outside the implementation environment (hidden tests in a separate checkout), fixed starting state, detailed metering, a re-run with a new requirement, comparison by cost per accepted task ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- Without a pilot, choose the lowest-cost tier meeting every hard requirement, as a fit-based start, not proof ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- For high-risk work, prioritize permission scope and recovery over monthly price ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).

> Maintainer note: Several body claims have no entry under References: Artificial Analysis, RUNTA and Baseten, CursorBench, Spotify, and the Copilot figure "98% more PRs and 91% more review time". That Copilot figure also does not match the 26% from Cui et al., the only Copilot study cited; its origin is unclear.

> Maintainer note: The feature matrix is titled "Features mentioned for each tool", so a cross likely means "not mentioned in this post", not "unavailable". Read as availability it is odd: Gemini CLI / Antigravity has a cross under CLI / terminal. Treat the matrix as a summary of the post's text, not of the products.

> Maintainer note: For the API route in the chart, the post gives acceptance (33/40) and human minutes (28) but no usage cost. Back-solving from US$ 28.67 implies roughly US$ 13 of usage; this is my arithmetic, not a post figure. The two subscription values reproduce from the stated inputs plus the hypothetical US$ 10 infrastructure.

## Concepts and tools

- [[concepts/cost-per-accepted-task]]
- [[concepts/agent-harness]]
- [[concepts/coding-agent-pilot]]
- [[concepts/human-oversight-of-agents]]
- [[tools/opencode]]
- [[tools/cursor]]
- [[tools/claude-code]]
- [[tools/codex]]
- [[tools/gemini-cli-and-antigravity]]
- [[tools/github-copilot]]

## External sources cited

- [[sources/becker-2025-early-2025-ai-developer-productivity]]
- [[sources/metr-2026-changing-developer-productivity-experiment]]
- [[sources/cui-2026-effects-generative-ai-high-skilled-work]]
- [[sources/willison-2025-parallel-coding-agent-lifestyle]]
- [[sources/lyalin-2026-gemini-cli-to-antigravity-cli]]
- [[sources/github-copilot-plans-docs]]
- [[sources/openai-codex-pricing-docs]]
- [[sources/anthropic-claude-code-pricing-docs]]
- [[sources/cursor-pricing-docs]]
- [[sources/opencode-docs]]
- [[sources/google-ai-antigravity-docs]]

## Related posts

- [[posts/human-approval-agent-workflows-evidence]] — linked for the broader supervision problem; the post says a successful interaction, a completed PR, and a change safe in production are different outcomes ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- [[posts/how-experienced-developers-actually-use-ai-agents-in-their-daily-work]] — linked for the claim that developers with system knowledge plan, supervise, and review ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- [[posts/how-codex-sandboxes-local-commands]] — linked from the word "sandboxing" in the Codex section ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).

> Maintainer note: `how-experienced-developers-actually-use-ai-agents-in-their-daily-work` has not been ingested; that link has no page yet. The filename slug (validated task) differs from the title (which tool to pay for), and the body says "accepted", not "validated".

> Maintainer note: [[posts/how-much-autonomy-should-an-ai-agent-have]] (later, does not link here) uses cost per verified resolution with the same structure as cost per accepted task. Connection is synthesis.
