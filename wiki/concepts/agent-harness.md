An agent harness is the layer around a model that adds context, tools, permissions, retries, checkpoints, and recording, and that can change results even when the model is the same.

## Definition

- The post separates three things: the model, which generates and interprets text; the harness, which adds context, tools, permissions, retries, checkpoints, and recording; and the subscription, which is the entitlement that grants access ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- The post also names an execution environment, which supplies the runtime. It separates that from the harness ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).

## What the blog says

- The same model name can behave differently in two tools. The post cites an Artificial Analysis comparison of coding-agent harnesses that estimated US$ 0.11 to US$ 0.62 per attempt for one model, depending on the harness ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- The post cites RUNTA and Baseten, who measured 27,280 runs and found interactions between model, harness, and task ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- Cursor's CursorBench published scores and cost ranges for model and effort combinations, but does not include review time or maintenance ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- Spotify reported a 90% reduction in bulk-context token reads with a Claude Code worker, but the worker also consumed inference and could miss concurrency problems ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- Context files and generic retrieval can increase inference cost. A short, verified specification can be cheaper to reason about than a large set of maps ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- A benchmark can show that a model and harness perform well on its tests, but it cannot show the cost of an accepted task in a particular repository ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- The autonomy post defines the harness as the application code around the model. It assembles state, invokes the model, enforces budgets, executes permitted actions, and records results. It also keeps pending approvals outside the active run ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

## Tensions and open questions

- The cited harness comparisons and CursorBench are not listed in the post's references, so the figures could not be checked ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).

> Maintainer note: The post's harness includes permissions, which the Codex sandbox post treats as separate layers: a permission profile, an approval policy, and an OS backend. The two posts do not use the same boundaries. Compare them with [[concepts/permission-profile]] and [[concepts/approval-policy]] before treating the terms as equivalent.

## Related

- [[concepts/cost-per-accepted-task]]
- [[concepts/permission-profile]]
- [[concepts/approval-policy]]
- [[tools/codex]]
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
- [[concepts/idempotent-retry]]
