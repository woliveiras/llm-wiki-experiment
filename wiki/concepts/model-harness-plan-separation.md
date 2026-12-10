Model, harness, and plan separation is the post's distinction between the model that generates text, the harness that supplies tools and context, and the commercial plan that grants access, so a cost comparison can hold one layer fixed.

## Definition

The post's three layers. The model generates and interprets text. The harness adds context, tools, permissions, retries, checkpoints, and recording. The subscription is the entitlement that grants access through a route. The execution environment supplies the runtime. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])

## What the blog says

- The same model name can behave differently in two tools, so a model name alone does not predict cost or acceptance. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- The post cites an Artificial Analysis comparison of coding-agent harnesses in 2026, which estimated US$ 0.11 to US$ 0.62 per attempt for one model, depending on the harness. The body gives no link. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- The post cites a RUNTA and Baseten study of 27,280 runs that found model, harness, and task interactions. The body gives no link. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Cursor's CursorBench published scores and cost ranges for model and effort combinations. The post says it does not include review time or maintenance. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- The post reports a Spotify result of a 90% reduction in bulk-context token reads with a Claude Code worker. It also says the worker consumed inference and could miss concurrency problems. The body gives no link. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Benchmarks show how a combination performs on its own tests. They do not show the cost of an accepted task in one's own repository. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Context files and generic retrieval can raise inference cost, according to the post. A short, verified specification may be cheaper. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])

## Tensions and open questions

> Maintainer note: The three layers are the post's model. The harness-level results it cites (the Artificial Analysis range, the RUNTA and Baseten runs, CursorBench, and the Spotify figure) have no links and were not checked. They are recorded as the post's claims only.

> Maintainer note: The sense of "harness" here is narrower than in [[concepts/harness-engineering]], which covers the whole operating environment and verification system. The two uses are compatible, but this page is about cost.

## Related

- [[concepts/harness-engineering]]
- [[concepts/cost-per-accepted-task]]
- [[concepts/run-variance]]
- [[concepts/model-routing]]
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]
