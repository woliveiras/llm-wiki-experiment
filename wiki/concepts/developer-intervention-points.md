The workflow stages (before implementation, during work, before integration, before release, after release) where a developer can examine evidence or make a decision about an agent's work.

## Definition

The post groups possible developer decisions by stage ([[posts/human-approval-agent-workflows-evidence]]):

- **Before implementation:** the problem, the success criteria, and the limits of autonomy ([[posts/human-approval-agent-workflows-evidence]]).
- **During the work:** the plan, the architecture, changes in scope, and decisions that are hard to reverse ([[posts/human-approval-agent-workflows-evidence]]).
- **Before integration:** the code, the tests, the evidence that it is correct, and the remaining risks ([[posts/human-approval-agent-workflows-evidence]]).
- **Before release:** release conditions, the scope of a gradual rollout, rollback, and the ability to detect failures ([[posts/human-approval-agent-workflows-evidence]]).
- **After release:** actual behavior, incidents, and whether the agent's autonomy should be adjusted ([[posts/human-approval-agent-workflows-evidence]]).

## What the blog says

- Park et al. describe the work around delegation to coding agents: planning, monitoring, reviewing, manually correcting code, and updating agent resources ([[sources/park-2026-the-work-behind-delegation]], [[posts/human-approval-agent-workflows-evidence]]).
- In the duplicate-charge example, a conversation before implementation could clarify behavior for simultaneous requests. Before release, someone could decide how far to expose the change and how to detect new duplicate charges ([[posts/human-approval-agent-workflows-evidence]]).
- Re-opening the whole discussion for every agent run adds work without necessarily adding oversight. The harder question is whether earlier decisions still hold: has the task changed, has the agent gained access, or has a new risk appeared? ([[posts/human-approval-agent-workflows-evidence]])
- Tests, permissions, or team practices may already cover some decisions ([[posts/human-approval-agent-workflows-evidence]]).

## Tensions and open questions

- Whether the stage model is sufficient for other teams. The post presents it as a way to organize decisions, not as a validated framework ([[posts/human-approval-agent-workflows-evidence]]).

> Maintainer note: The stage table is the author's mapping. Park et al. are cited for the activities, not for the five stages or the decisions attached to them.

## Related

- [[concepts/execution-authority-accountability]]
- [[concepts/approval-evidence]]
- [[concepts/cost-per-accepted-task]]. Maintainer note: my synthesis. The cost post counts the same review and rework time, per accepted task, as part of a tool's cost.
- [[sources/park-2026-the-work-behind-delegation]]
