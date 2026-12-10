A buying guide (2026-11-25), titled "Which AI Coding Tool Should You Pay For?", that compares OpenCode, Cursor, Claude Code, Codex, Gemini CLI/Antigravity, and Copilot by cost per accepted task instead of monthly price.

## Claim

A subscription's monthly price describes the purchase, not the value; the useful unit is a task that ends up accepted and stays maintainable, with human review, retries, and failed attempts counted in. No independent public comparison ranks the six tools by cost across the full development cycle, so the post proposes a small, controlled pilot, and without one, the lowest-cost tier that meets every hard requirement. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])

## Key points

- The time an agent saves does not disappear from the bill: inspecting diffs, running tests, correcting, and discarding results move it to the developer. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Proposes cost per accepted task, `C_a = (S + U + I + rH) / A`: subscription, extra usage, infrastructure, and hourly human cost times interaction, review, rework, and validation time, divided by accepted tasks. Failed attempts stay in the numerator. See [[concepts/cost-per-accepted-task]]. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Public studies do not support a universal productivity multiplier. METR's 2025 study (16 maintainers, 246 tasks) found tasks took 19% longer with AI; METR's follow-up estimated 18% faster for returning and 4% faster for new participants, but with wide uncertainty and design problems METR itself described. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Cui et al. (three field experiments, 4,867 developers, Copilot autocomplete) estimated about 26% more pull requests per week, which does not show acceptance, review time, or maintenance cost. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Model, harness, execution environment, and subscription are separate choices; the same model can behave and cost differently across harnesses. See [[concepts/agent-harness]]. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Unsourced in the post's References: Artificial Analysis estimated US$ 0.11 to 0.62 per attempt for "GPT-6 Luna" depending on harness; RUNTA and Baseten measured 27,280 runs with model–harness–task interactions; CursorBench publishes scores and cost ranges without review time; Spotify reported a 90% cut in bulk-context token reads with a Claude Code worker. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Benchmarks are a starting point: they show a combination does well on its own tests, not that it lowers cost per accepted task in your repository. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- A usage-pattern table (occasional, daily, many parallel tasks, solo product, team) suggests what to try first and what to measure, explicitly not a ranking. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Per-tool prices and features as of November 25, 2026; see the tool pages. A feature matrix closes the section, with a caveat that availability depends on plan, account, and surface. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Break-even example: moving from US$ 20 to US$ 100 at US$ 50/hour must save 96 minutes of human work per month on labor alone. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Hypothetical model over 40 attempts: basic US$ 20 plan (34 accepted, 25 min/attempt) US$ 25.39; premium US$ 100 plan (36 accepted, 21 min) US$ 22.50; lower-cost API (33 accepted, 28 min) US$ 28.67 per accepted task. Labeled illustrative, not product measurements. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Pilot method: fix task, starting state, acceptance criteria, budget, and a maintainability check; use two or three task families; define acceptance outside the implementation environment with hidden tests in a separate checkout; keep snapshot, packages, network, seed, and prompt fixed; log model, harness, tokens, cache, retries, and human times; re-run a subset with a new requirement. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- If full logging is not possible, start with an invoice export and a per-task-family ledger that marks interrupted or abandoned sessions. Missing evidence means keeping the pilot narrow, not choosing by intuition. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- A closing decision table: occasional use starts with credits or a capped API; daily use with the best repository fit; high volume checks limits first; local/privacy needs include hardware and fallback quality; teams include seats, governance, and runners; high-risk work prioritizes permission scope and recovery over price. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])

> Maintainer note: the slug (the-cost-of-a-validated-task-...) differs from the title ("Which AI Coding Tool Should You Pay For?"); the body says "accepted task," not "validated task." Page named by slug.

> Maintainer note: I checked the chart arithmetic. Basic and premium match with the stated US$ 10/month infrastructure. The API figure implies about US$ 12.67 of usage cost over 40 attempts, which the post does not state.

> Maintainer note: the Copilot paragraph says a team adding "98% more PRs and 91% more review time" without a source or a link to where those numbers come from.

## Concepts and tools

- [[concepts/cost-per-accepted-task]]
- [[concepts/agent-harness]]
- [[concepts/harness-evaluation]]
- [[concepts/loop-metrics]]
- [[concepts/inference-capacity-economics]]
- [[concepts/independent-test-oracle]]
- [[concepts/parallel-agents]]
- [[tools/opencode]]
- [[tools/cursor]]
- [[tools/claude-code]]
- [[tools/codex]]
- [[tools/antigravity]]
- [[tools/github-copilot]]

## External sources cited

- [[sources/github-copilot-plans]]
- [[sources/github-copilot-models-and-pricing]]
- [[sources/openai-codex-pricing]]
- [[sources/openai-chatgpt-plus-help]]
- [[sources/openai-codex-git-worktrees]]
- [[sources/openai-codex-cloud-environments]]
- [[sources/anthropic-claude-pricing]]
- [[sources/claude-code-features-overview]]
- [[sources/claude-code-on-the-web]]
- [[sources/cursor-pricing]]
- [[sources/cursor-models-and-pricing]]
- [[sources/cursor-cloud-agent-capabilities]]
- [[sources/opencode-intro]]
- [[sources/opencode-go]]
- [[sources/opencode-providers]]
- [[sources/google-ai-pro-ultra]]
- [[sources/antigravity-plans]]
- [[sources/antigravity-browser-use]]
- [[sources/antigravity-remote-agents]]
- [[sources/lyalin-gemini-cli-to-antigravity-cli]]
- [[sources/metr-early-2025-developer-study]]
- [[sources/metr-uplift-update-2026]]
- [[sources/cui-generative-ai-high-skilled-work]]
- [[sources/willison-parallel-coding-agents]]

> Maintainer note: every external source appears only under References; the body links no external page, so all claim mappings on source pages are my inference. Willison's parallel-agents post and the Gemini CLI transition announcement map to no specific body claim. Product docs are grouped per vendor in one References line; I gave each URL its own page, following earlier ingests.

## Related posts

- [[posts/human-approval-agent-workflows-evidence]] — linked as the broader supervision problem; a successful interaction, a completed PR, and a safe production change are different outcomes. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- [[posts/how-codex-sandboxes-local-commands]] — linked from the Codex section's mention of sandboxing. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Not ingested: how-experienced-developers-actually-use-ai-agents-in-their-daily-work, linked for developers with system knowledge planning, supervising, and reviewing. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]] — the organization-side view of the same subscription decision (seats vs shared capacity); this post takes the individual and team buyer's side. (maintainer link; neither post links the other)
- [[posts/hype-check-on-loop-engineering]] — its "cost per completed task" metric also counts human review time. (maintainer link; neither post links the other)
- [[posts/how-to-build-a-reliable-coding-agent-harness]] — independent oracles and repeated, cost-reported evaluation, close to this post's pilot design. (maintainer link; neither post links the other)
- [[posts/intention-is-all-you-need]] — cites the same two METR documents with a different reading of the follow-up. (maintainer link; neither post links the other)
- [[posts/why-git-worktrees-matter-coding-agents]] — parallel agents move pressure onto review, matching this post's "review capacity" measure for parallel delegation. (maintainer link; neither post links the other)
- [[posts/how-much-autonomy-should-an-ai-agent-have]] — a later post whose cost per verified resolution parallels cost per accepted task. (maintainer link; neither post links the other)
