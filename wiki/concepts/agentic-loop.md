An agentic loop is a repeated cycle in which an agent acts, observes the result, and decides the next step toward a goal.

## Definition

The repeated act, observe, and decide cycle that drives an agent through a task until a condition ends it. The post names ReAct and Reflexion as the lineage of this pattern. ([[posts/hype-check-on-loop-engineering]])

## What the blog says

- Loop engineering is described as maturing through agentic loops, ReAct, and Reflexion. ([[posts/hype-check-on-loop-engineering]])
- A single coding agent can read a failing test, make a small fix, run the test, inspect the result, and repeat until the test passes or an attempt limit is reached, with no subagents. ([[posts/hype-check-on-loop-engineering]])
- A loop needs an input source, a goal, a way to act, an observation channel, a verifier, state, limits, and a stop condition. ([[posts/hype-check-on-loop-engineering]])
- The runtime checks limits before each model call, applies policy to each tool proposal, and keeps a pending approval outside the active run. An approved proposal goes back through the policy check before execution. ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## Tensions and open questions

> Maintainer note: The post names ReAct and Reflexion but does not explain their methods. Mapping those papers onto coding loops is this wiki's inference, not the post's claim.

- The post does not say where "agentic loop" ends and "loop engineering" begins beyond the control-system design. See [[concepts/loop-engineering]].

## Related

- [[concepts/loop-engineering]]
- [[concepts/subagents]]
- [[concepts/stop-conditions]]
- [[sources/yao-react-2022]]
- [[sources/shinn-reflexion-2023]]
- [[posts/hype-check-on-loop-engineering]]
- [[concepts/agent-autonomy]]
- [[concepts/fixed-workflow-baseline]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
