A code-selected path built first, against which an agent's added discretion is compared on the same cases.

## Definition

A workflow uses the same model and tools as an agent but with the path selected in code; a model-directed agent chooses its next step ([[posts/how-much-autonomy-should-an-ai-agent-have]]). The post recommends building the fixed workflow first as the baseline ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

## What the blog says

- When the sequence and decision rules are stable, a fixed workflow is the better baseline: fewer moving parts and a clear comparison ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- More autonomy helps for context-dependent decisions: choosing which evidence to retrieve, asking for missing information, handing off conflicting results ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Find the specific cases where the baseline falls short (a cancelled label, a split shipment); each names a decision the agent could make differently, not a blanket reason for more autonomy ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Both can be combined: an agent gathers information before passing a refund proposal into a fixed workflow ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- If both reach the same result and the agent calls more services, keep the fixed path ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Rollout: historical or synthetic cases, then shadow mode with proposed actions recorded, then a small defined slice of live traffic ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

> Maintainer note: The workflow/agent distinction likely draws on [[sources/anthropic-2024-building-effective-agents]], which is listed only under References. Inferred.

## Tensions and open questions

> Maintainer note: The staged rollout parallels the pilot in [[concepts/coding-agent-pilot]] ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]), though that pilot compares tools, not an agent against a workflow. Synthesis.

## Related

- [[concepts/agent-autonomy]]
- [[concepts/delegated-work-evaluation]]
- [[concepts/coding-agent-pilot]]
- [[sources/anthropic-2024-building-effective-agents]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
