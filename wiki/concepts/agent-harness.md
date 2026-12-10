The software around a model that supplies context, tools, permissions, retries, checkpoints, and recording in a coding agent.

## Definition

The blog separates four layers: the model generates and interprets text; the harness adds context, tools, permissions, retries, checkpoints, and recording; the execution environment supplies the runtime; the subscription is the entitlement that grants access through a particular route ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).

## What the blog says

- The same model name can behave differently in two tools ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- Artificial Analysis (2026) estimated US$ 0.11 to US$ 0.62 per attempt for GPT-6 Luna depending on the harness ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- RUNTA and Baseten measured 27,280 runs and found model–harness–task interactions ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- CursorBench publishes scores and cost ranges for model and effort combinations but excludes review time and maintenance ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- Benchmarks are a starting point; they cannot show that a combination lowers cost per accepted task in your repository ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).

> Maintainer note: None of the Artificial Analysis, RUNTA/Baseten, or CursorBench claims has a reference entry in the post, so there is no source page for them.

## Tensions and open questions

- The harness layer overlaps with the permission and sandbox controls described elsewhere; this post lists permissions as a harness function without detail ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).

> Maintainer note: The sandbox posts describe the "execution environment" layer for one harness, Codex ([[posts/how-codex-sandboxes-local-commands]]). Linking the two is my synthesis.

## Related

- [[concepts/cost-per-accepted-task]]
- [[concepts/process-sandbox]]
- [[concepts/permission-profile]]
- [[tools/codex]]
- [[tools/claude-code]]
- [[tools/cursor]]
- [[tools/opencode]]
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]
