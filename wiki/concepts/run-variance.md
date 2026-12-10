Run variance is the spread in cost and outcome across repeated runs of the same agent task, which a single successful run can hide.

## Definition

The post's efficiency requirement: evaluate repeated runs, report distributions, and report cost alongside correctness. Tokens are a resource measure, not money. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

## What the blog says

- Agentic coding consumes far more tokens than code reasoning and chat. The abstract summarizes it as roughly 1,000 times; the body reports about 3,500 times for a single-round reasoning task and 1,200 times for a multi-round coding chat, with repeated input context dominating. ([[posts/how-to-build-a-reliable-coding-agent-harness]], [[sources/bai-token-consumption-agentic-coding-2026]])
- Runs on the same task differed by up to 30 times in the token study, across eight frontier models with four runs per problem. ([[posts/how-to-build-a-reliable-coding-agent-harness]], [[sources/bai-token-consumption-agentic-coding-2026]])
- More tokens did not reliably improve accuracy. Accuracy peaked at an intermediate cost and then saturated. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Models predicted their own consumption poorly. The best Pearson correlation was 0.39, with systematic underestimation. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- In the cleanliness study, the most expensive input-token run of ten repetitions typically cost about 2.5 times the cheapest, and about 72% of task-side groups exceeded 2x. ([[posts/how-to-build-a-reliable-coding-agent-harness]], [[sources/trivedi-code-cleanliness-2026]])
- Cleaner-versus-messier changes ranged from -47% to +44% in input tokens across 27 non-calibration tasks. Cleaner code used fewer tokens on 16 tasks and more on 11. ([[posts/how-to-build-a-reliable-coding-agent-harness]], [[sources/trivedi-code-cleanliness-2026]])
- Evaluation should pair comparisons by task, stratify by topology, include calibration tasks, and define outlier handling in advance. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

## Tensions and open questions

> Maintainer note: The abstract and body figures for the token study differ in scale. Both are recorded as the post states them. Check the source before citing either figure as a headline number.

> Maintainer note: Financial cost also depends on pricing, cache behavior, queueing, and infrastructure, which the post lists but does not quantify. Not verified.

> Maintainer note: The cost post's pilot ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]) asks for repeated measurements of tokens, retries, review, and rework on a buyer's own tasks. It does not cite the run-variance studies on this page.

## Related

- [[concepts/trajectory-telemetry]]
- [[concepts/longitudinal-erosion]]
- [[concepts/loop-engineering]]
- [[posts/how-to-build-a-reliable-coding-agent-harness]]
- [[concepts/cost-per-accepted-task]]. Averages cost over accepted tasks; this page covers the spread the average can hide.

