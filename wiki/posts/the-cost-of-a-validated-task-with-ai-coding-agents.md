Blog post (published 2026-11-25; file slug `the-cost-of-a-validated-task-with-ai-coding-agents`, frontmatter title "Which AI Coding Tool Should You Pay For?") that proposes cost per accepted task as the way to compare AI coding subscriptions, and reviews the evidence for six tools.

## Claim

A subscription should be compared by the cost of a task that is accepted and remains maintainable, not by its monthly price ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]). Review, retries, and rework move cost from the invoice to the developer's time, so the human side belongs in the calculation ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]). The post says no independent public comparison ranks the six tools by cost per accepted task, so buyers should run a narrow pilot on their own work ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).

## Key points

- The post's formula divides subscription, extra usage, infrastructure, and the hourly cost of human interaction, review, rework, and validation by the number of accepted tasks ([[concepts/cost-per-accepted-task]], [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- Failed attempts stay in the cost even though they are not in the denominator, because they consume money and attention ([[concepts/cost-per-accepted-task]], [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- Public productivity studies measure different things and do not support one multiplier. The METR 2025 study found tasks 19% longer with AI, and the Cui et al. study counted about 26% more pull requests ([[concepts/productivity-evidence]], [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- The post separates the model, the harness, and the subscription, and says the same model can behave differently in different harnesses ([[concepts/agent-harness]], [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- A worked break-even example: moving from US$ 20 to US$ 100 per month costs US$ 80 more, which equals 96 minutes of human work at US$ 50 per hour ([[concepts/cost-per-accepted-task]], [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- In a hypothetical scenario with 40 attempts per route, the US$ 100 plan had the lowest modeled cost per accepted task, US$ 22.50, against US$ 25.39 for the US$ 20 plan and US$ 28.67 for a lower-cost API route ([[concepts/cost-per-accepted-task]], [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- The post offers a pilot method: fix the task, starting state, acceptance criteria, and budget; keep hidden tests outside the implementation environment; measure tokens, retries, agent time, review time, and rework; then compare cost per accepted task ([[concepts/cost-per-accepted-task]], [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- The post gives a fit-based starting table by situation (occasional, daily, high-volume, local or privacy, team, high-risk) and says it is not proof of the lowest cost per accepted task ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- Tool pages for the six products record plan prices as of 2026-11-25 ([[tools/opencode]], [[tools/cursor]], [[tools/claude-code]], [[tools/codex]], [[tools/gemini-cli-antigravity]], [[tools/github-copilot]]).

## Concepts and tools

- [[concepts/agent-harness]]
- [[concepts/cost-per-accepted-task]]
- [[concepts/productivity-evidence]]
- [[concepts/approval-evidence]]
- [[concepts/developer-intervention-points]]
- [[tools/claude-code]]
- [[tools/codex]]
- [[tools/cursor]]
- [[tools/gemini-cli-antigravity]]
- [[tools/github-copilot]]
- [[tools/opencode]]

## External sources cited

- [[sources/anthropic-plans-docs]]
- [[sources/becker-2025-measuring-early-2025-ai-productivity]]
- [[sources/cui-2026-generative-ai-high-skilled-work]]
- [[sources/cursor-pricing-docs]]
- [[sources/gemini-cli-antigravity-transition-2026]]
- [[sources/github-copilot-plans-docs]]
- [[sources/google-ai-plans-docs]]
- [[sources/metr-2026-developer-productivity-experiment-design]]
- [[sources/openai-pricing-docs]]
- [[sources/opencode-docs]]
- [[sources/willison-2025-parallel-coding-agents]]

## Related posts

- [[posts/human-approval-agent-workflows-evidence]]. Both posts argue that a finished agent action is not the same as a trustworthy outcome. This post measures that gap in cost terms, the other in review terms. (Maintainer note: my synthesis; the post does not link to it.)
- [[posts/how-codex-sandboxes-local-commands]]. The post links to it when it mentions Codex sandboxing. The post does not discuss the sandbox mechanism itself.
- [[posts/how-much-autonomy-should-an-ai-agent-have]]. The autonomy post also counts human review and failed attempts, but defines success as independently verified resolution. (Maintainer note: my synthesis. Figures are not comparable.)

> Maintainer note: The file slug and the frontmatter title differ. The slug is `the-cost-of-a-validated-task-with-ai-coding-agents`; the title is "Which AI Coding Tool Should You Pay For?". The wiki uses the slug as the page name.

> Maintainer note: I checked the modeled figures. Basic (US$ 20 + US$ 10 infrastructure, 25 min per attempt, 34 accepted) gives US$ 25.39. Premium (US$ 100 + US$ 10, 21 min, 36 accepted) gives US$ 22.50. Both match the post's numbers. The API route (28 min per attempt, 33 accepted, US$ 50/h) gives US$ 933.33 of labor over 40 attempts, which yields US$ 28.28 per accepted task, not the US$ 28.67 the post shows. The post does not state the API route's usage or infrastructure cost. The implied undisclosed amount is about US$ 12.8 in total.

> Maintainer note: The Copilot section says a team adds "98% more PRs and 91% more review time." The post gives no source for these figures. The only cited study for PR volume is Cui et al. (about 26% more pull requests per week). Treat the 98% and 91% figures as unverified.

> Maintainer note: The post cites Artificial Analysis (harness cost range of US$ 0.11 to US$ 0.62 per attempt for "GPT-6 Luna"), RUNTA and Baseten (27,280 runs), CursorBench, and Spotify (a 90% reduction in bulk-context token reads). None of these has an entry in the post's References list, so no source pages were created. I have not verified them.

> Maintainer note: The post links to `/posts/how-experienced-developers-actually-use-ai-agents-in-their-daily-work/`, which is not in the wiki. It also links to `/posts/how-codex-sandboxes-local-commands/`, which is ingested.

> Maintainer note: The usage-pattern table ends with an unfinished sentence ("Take some notes about your usage and we'll use it later on this article"), and the post never returns to that usage pattern. The author says the six products were chosen because they are the most popular. The post does not claim they are representative of the market.

> Maintainer note: Plan prices are stated as of November 25, 2026 and the post says they should be checked at checkout. Treat every price in the tool pages as time-sensitive.
