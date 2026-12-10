Published studies of AI coding tools measure different things, so they do not give one productivity multiplier that a team can apply to its own work.

## Definition

- The post groups public evidence by what each study measured: time spent on tasks, counts of pull requests, or cost and acceptance in a pilot ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- A higher count of submitted changes does not show that more of them were accepted, reviewed faster, or cost less to maintain ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).

## What the blog says

- METR's 2025 study: 16 experienced open-source maintainers completed 246 tasks in repositories they knew. Tasks took 19% longer on average when AI was available ([[sources/becker-2025-measuring-early-2025-ai-productivity]], [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- METR's follow-up estimated tasks might have been 18% faster for returning participants and 4% faster for new ones. The post says the results were uncertain enough that the tasks could have been faster or slower, and describes problems with how the follow-up was run ([[sources/metr-2026-developer-productivity-experiment-design]], [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- Cui et al. ran three experiments with 4,867 developers at three companies using GitHub Copilot autocomplete. The researchers estimated about 26% more pull requests per week among those who used the tool ([[sources/cui-2026-generative-ai-high-skilled-work]], [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- The post's advice for a buying decision is to measure task duration, acceptance, and review and rework time in your own team ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).

## Tensions and open questions

- The METR 2025 result was measured with the tools available at that time. The post does not say whether it applies to later versions ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- The METR follow-up's sign and size are uncertain, so it neither confirms nor overturns the 2025 result ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).

> Maintainer note: The post's "98% more PRs and 91% more review time" figures for Copilot are not sourced, so they do not belong on this page as evidence. See [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]].

> Maintainer note: [[concepts/review-habituation]] and [[concepts/approval-evidence]] show a related problem: approval counts and PR counts can rise without showing more careful review. This is my synthesis; the post does not connect them.

## Related

- [[concepts/cost-per-accepted-task]]
- [[concepts/approval-evidence]]
- [[concepts/review-habituation]]
- [[sources/becker-2025-measuring-early-2025-ai-productivity]]
- [[sources/cui-2026-generative-ai-high-skilled-work]]
- [[sources/metr-2026-developer-productivity-experiment-design]]
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]
