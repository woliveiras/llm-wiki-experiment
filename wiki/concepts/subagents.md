A subagent is a specialized agent given a narrower role inside a larger task, and the post treats it as an optional component of a loop.

## Definition

A specialized agent for a role such as planning, implementation, review, testing, research, or security analysis. ([[posts/hype-check-on-loop-engineering]])

## What the blog says

- A subagent is one possible component inside a loop. A loop is the control system around the work and is not defined by subagents. ([[posts/hype-check-on-loop-engineering]])
- A loop can decide to call one agent, several subagents, a deterministic command, a hook, or a human reviewer. ([[posts/hype-check-on-loop-engineering]])
- Subagents help when you want stronger separation of responsibilities, for example one agent making a change and another reviewing it. ([[posts/hype-check-on-loop-engineering]])
- The maker, checker, and verifier roles can each be implemented by a subagent, by one agent following separate steps, by deterministic commands, or by humans. ([[posts/hype-check-on-loop-engineering]])
- A second agent does not widen the scope of the first. The post says its assignment is scoped, the service checks its identity and authorization, and the task stays bound to the original customer and order. ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## Tensions and open questions

- The post does not give criteria for when a subagent is worth its cost compared with a separate step in one agent. Not verified.

## Related

- [[concepts/loop-engineering]]
- [[concepts/agentic-loop]]
- [[concepts/maker-checker-verifier]]
- [[posts/hype-check-on-loop-engineering]]
- [[concepts/delegation-contract]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
