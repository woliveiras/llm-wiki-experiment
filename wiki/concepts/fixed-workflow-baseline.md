A fixed workflow is a path chosen in code rather than by the model, and the post treats it as the baseline an agent must beat on the same cases before it receives more discretion.

## Definition

The post's distinction: the same model and tools can run as a workflow, where code selects the path, or as an agent, where the model selects the next step from observations. ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## What the blog says

- In a fixed workflow, code can always retrieve the order and then look up its tracking number. In a model-directed agent, the model chooses whether to check tracking history, ask about a conflict, or finish. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- The two can be combined. An agent can gather information before a refund proposal enters a fixed workflow, and a scheduled job can issue refunds under an established policy entirely in code. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- When the sequence and decision rules are stable, a fixed workflow is the better baseline because it has fewer moving parts and gives a clear comparison. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- Build the baseline first and test where it fails. The post's examples are a cancelled label that makes the latest internal event misleading, and a split shipment that requires identifying the parcel with the customer's item. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- Compare the agent and the workflow on the same cases. Keep the extra discretion only if it improves verified outcomes. If both reach the same result and the agent makes more service calls, keep the fixed path. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- The comparison set should include routine cases, ambiguity, policy boundaries, dependency failures, and cases where a human judgment is the right outcome. ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## Tensions and open questions

> Maintainer note: The post gives no cost or accuracy data for a workflow against an agent. The advice to keep the simpler path is a stated decision rule, not a measured result.

> Maintainer note: The workflow case here is an in-process code path. The post does not discuss workflow engines or how a scheduled job is supervised.

## Related

- [[concepts/agent-autonomy]]
- [[concepts/agentic-loop]]
- [[concepts/delegation-contract]]
- [[concepts/cost-per-accepted-task]]
- [[concepts/hard-gates-before-scoring]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
