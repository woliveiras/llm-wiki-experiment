A post that proposes cost per accepted task as the comparison unit for AI coding subscriptions, reviews public studies and plan pages for six coding agents, and recommends a pilot on the user's own tasks before paying for a higher tier.

## Claim

Subscription price is the wrong unit for choosing an AI coding tool. The comparable measure is the cost of a task that is accepted and remains maintainable, which includes failed attempts, human review, and rework. The post argues that no public source ranks the six tools by that measure, so a buyer should measure it in a small pilot. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])

## Key points

- The post defines cost per accepted task as subscription, extra usage, infrastructure, and human time at an hourly rate, divided by accepted tasks. Failed attempts stay in the calculation. ([[concepts/cost-per-accepted-task]])
- Review time, retries, and later maintenance are costs, even when review overlaps with agent work. ([[concepts/cost-per-accepted-task]])
- The 2025 METR study reported that 16 experienced maintainers took 19% longer on 246 tasks when AI was allowed. The post says this is a warning against assuming AI always saves time. ([[sources/becker-early-2025-ai-open-source-productivity-2025]], [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- METR's February 2026 follow-up estimated tasks 18% faster for returning participants and 4% faster for new ones. The post says the intervals include slower results and that the follow-up's method had problems. ([[sources/metr-uplift-update-2026]], [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Cui et al. estimated about 26% more pull requests per week for developers with GitHub Copilot autocomplete across three field experiments with 4,867 developers. The post says this measures volume, not acceptance, review time, or maintenance. ([[sources/cui-generative-ai-high-skilled-work-2026]], [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- The post separates the model, the harness, and the commercial plan. The same model name can behave differently in two tools. ([[concepts/model-harness-plan-separation]])
- In the post's hypothetical scenario, 40 attempts yield 34, 36, and 33 accepted tasks for a basic plan, a premium plan, and an API route. The premium route has the lowest modeled cost per accepted task, US$ 22.50. The post calls the inputs illustrative, not measurements. ([[concepts/cost-per-accepted-task]], [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- An upgrade from US$ 20 to US$ 100 per month needs to save at least 96 minutes of human work per month at US$ 50 per hour to break even on labor alone. ([[concepts/cost-per-accepted-task]])
- The pilot fixes the task set, starting state, acceptance criteria, and budget, keeps hidden tests outside the implementation environment, and measures tokens, retries, review, and rework. ([[concepts/independent-oracle]], [[concepts/run-variance]])
- The post lists plan prices as of November 25, 2026, for OpenCode, Cursor, Claude Code, OpenAI Codex, Gemini CLI or Antigravity, and GitHub Copilot, and says to check them at checkout. ([[tools/opencode]], [[tools/cursor]], [[tools/claude-code]], [[tools/codex]], [[tools/antigravity]], [[tools/github-copilot]])
- The post says no independent public comparison shows which of the six tools has the lowest cost across the software-development cycle. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- The post's fit table gives starting points by use pattern (occasional, daily, high-volume, local or privacy, team, high-risk). It says these are not proof of the lowest cost per accepted task. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])

## Concepts and tools

- [[concepts/cost-per-accepted-task]]
- [[concepts/model-harness-plan-separation]]
- [[concepts/capacity-pool-economics]]
- [[concepts/run-variance]]
- [[concepts/independent-oracle]]
- [[tools/claude-code]]
- [[tools/codex]]
- [[tools/cursor]]
- [[tools/github-copilot]]
- [[tools/opencode]]
- [[tools/antigravity]]

## External sources cited

Studies:
- [[sources/becker-early-2025-ai-open-source-productivity-2025]]
- [[sources/metr-uplift-update-2026]]
- [[sources/cui-generative-ai-high-skilled-work-2026]]

Practitioner account:
- [[sources/willison-embracing-parallel-coding-agents-2025]]

Product documentation and plan pages:
- [[sources/github-copilot-plans]]
- [[sources/github-copilot-models-and-pricing]]
- [[sources/openai-chatgpt-pricing]]
- [[sources/openai-what-is-chatgpt-plus]]
- [[sources/openai-codex-worktrees]]
- [[sources/openai-codex-cloud-environments]]
- [[sources/anthropic-claude-plans-pricing]]
- [[sources/anthropic-claude-code-features-overview]]
- [[sources/claude-code-on-the-web-docs]]
- [[sources/cursor-pricing]]
- [[sources/cursor-models-and-pricing]]
- [[sources/cursor-cloud-agent-capabilities]]
- [[sources/opencode-docs]]
- [[sources/opencode-go-plan]]
- [[sources/opencode-providers]]
- [[sources/google-ai-plans-individual]]
- [[sources/antigravity-plans]]
- [[sources/antigravity-browser-use]]
- [[sources/antigravity-remote-agents]]
- [[sources/lyalin-mullen-gemini-cli-antigravity-transition-2026]]

## Related posts

- [[posts/human-approval-agent-workflows-evidence]]. Also treats oversight and review time as costs to measure, not zero-cost steps.
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]. Compares per-seat subscriptions with shared internal capacity at team scale.
- [[posts/how-to-build-a-reliable-coding-agent-harness]]. Argues for reporting cost alongside correctness across repeated runs.
- [[posts/intention-is-all-you-need]]. Also discusses the METR 2025 study, as a result that does not measure participants' intentions.

> Maintainer note: The post's example numbers are hypothetical. The basic (US$ 25.39) and premium (US$ 22.50) figures reproduce from its formula if the stated US$ 10 monthly infrastructure is included. The API figure (US$ 28.67) does not follow from the stated inputs. With 28 minutes per attempt and no stated usage or infrastructure cost, the result is US$ 28.28; with US$ 10 infrastructure, US$ 28.59. The post gives no API usage cost. Not reconciled.

> Maintainer note: The body says Copilot is not free "when a team adds 98% more PRs and 91% more review time." Neither figure is cited in the body. The only cited Copilot study in the post (Cui et al.) reports about 26% more pull requests. Recorded in [[tools/github-copilot]] as unsourced.

> Maintainer note: The body names several results without links: an Artificial Analysis harness comparison (US$ 0.11 to US$ 0.62 per attempt for "GPT-6 Luna"), a RUNTA and Baseten study (27,280 runs), Cursor's CursorBench, and a Spotify report (90% fewer bulk-context token reads). None is in the References list, so no source pages were created for them. Their figures are recorded as the post's claims only.

> Maintainer note: The post links to /posts/how-experienced-developers-actually-use-ai-agents-in-their-daily-work/, which is not in this wiki and was not ingested.

> Maintainer note: Plan prices and features are the post's reading of public pages as of November 25, 2026. The web was not fetched, so they are not verified. Google's individual AI plan prices are for the general plan, and the post does not say which tier includes the coding product.

> Maintainer note: The body contains draft text: "Take some notes about your usage and we'll use it later on this article," and "I decided to use OpenCode, Cursor, ... because they're the most popular ones" with no source for popularity. Recorded as the post's stated choice.

> Maintainer note: Frontmatter pubDate is 2026-11-25, published true. Not changed.

> Maintainer note: The post's Gemini CLI row in the feature matrix marks CLI and terminal as unavailable, though Gemini CLI is a command-line product. The footnote says a feature can belong to only one of the two surfaces. The matrix does not say which one. Recorded in [[tools/antigravity]].
