Context engineering is choosing what information an agent receives on each step.

## Definition

The post does not define the term separately. It describes context as AGENTS.md, repository instructions, design docs, issue bodies, code references, logs, release notes, and prior attempts. ([[posts/hype-check-on-loop-engineering]])

## What the blog says

- Without context, the agent improvises. With too much, it drowns. ([[posts/hype-check-on-loop-engineering]])
- Context engineering becomes part of loop engineering because every iteration has a cost. ([[posts/hype-check-on-loop-engineering]])
- An attempt log in the loop's state helps later iterations avoid repeating failed paths and helps reviewers follow the reasoning. ([[posts/hype-check-on-loop-engineering]])
- "More context is not the same as a better map": the harness should give the agent semantic and structural navigation, not only more material. See [[concepts/repository-navigation]]. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- "Put the whole repository in the context window" is incomplete: capacity and discovery are different problems. ([[posts/writing-code-coding-agents-can-navigate]])
- An Agent Skill can act as a router that loads only the references a task needs instead of the full library in every conversation; memory and a knowledge base serve different purposes. See [[concepts/agent-skill]]. ([[posts/ai-agent-3d-printing-creality-k2]])

## Tensions and open questions

> Maintainer note: overlaps with [[concepts/agent-harness]]. See the note there.

## Related

- [[concepts/agent-harness]]
- [[concepts/loop-engineering]]
- [[concepts/repository-navigation]]
- [[concepts/trajectory-observability]]
- [[posts/writing-code-coding-agents-can-navigate]]
- [[concepts/agent-skill]]
- [[posts/ai-agent-3d-printing-creality-k2]]
