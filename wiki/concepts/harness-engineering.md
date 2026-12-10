A harness is the operating environment that makes a coding agent useful inside a specific project.

## Definition

The environment around an agent inside a real project: repository instructions, coding conventions, test commands, permissions, skills, MCP servers, hooks, and review rules. ([[posts/hype-check-on-loop-engineering]])

## What the blog says

- A harness reduces repeated explanation and makes good behavior more likely across sessions. ([[posts/hype-check-on-loop-engineering]])
- A harness teaches an agent how to work inside a repository. A loop decides when and why to invoke that harness. ([[posts/hype-check-on-loop-engineering]])
- The author says he already works in terms of a harness: project instructions, AGENTS.md, skills, hooks, custom agents, commands, review checklists, and verification steps. ([[posts/hype-check-on-loop-engineering]])
- The post lists "the next layer after harness engineering" as a reasonable reading of loop engineering. ([[posts/hype-check-on-loop-engineering]])
- When a loop fails repeatedly in the same way, the post says the fix is usually a better harness, a smaller task boundary, a stronger verifier, or a clearer stop condition, not a better model. ([[posts/hype-check-on-loop-engineering]])
- A coding-agent harness is the execution and verification system around the model. It prepares the repository, builds context, provides navigation, manages permissions and workflow, runs checks, collects evidence, and decides completion. Prompts, instruction files, and test runners are parts of it, but none is the whole harness. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- The harness determines what the model can see and do, and which evidence it must produce. The model is one component. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Harness reliability depends on navigation (the agent finds the full change surface), executable controls (mandatory steps are enforced, not requested), independent oracles, and observable trajectories. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- A worktree is one environment step in a task's lifecycle: choose the base revision, create a branch or worktree, provision dependencies, run the agent with scoped permissions, verify, review the diff, integrate or discard, and remove. ([[posts/why-git-worktrees-matter-coding-agents]])
- Internal platforms described by the post share one set of layers around the model: client, identity, gateway, routing, inference, tools, sandbox, observability, and configuration. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- The execution-boundary post treats the container, VM, or sandbox as one part of the harness. It says "run the agent in Docker" is the wrong level of recommendation, because the harness still defines task, authority, service, verification, and cleanup policy. ([[posts/coding-agent-execution-boundaries]])
- The agent-autonomy post calls the runtime, or harness, the application code around the model. It assembles state, invokes the model, enforces budgets, executes permitted actions, and records the result. ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## Tensions and open questions

> Maintainer note: The post uses "harness engineering" as an existing term without a definition or source. This wiki's definition is taken from the post's own description.

> Maintainer note: The two posts define a harness at different scopes. The hype check describes the project-level environment (instructions, skills, hooks, checklists). The reliable-harness post describes the execution and verification system around the model, including navigation tools, gates, and evidence. Both views are kept; they are not contradictory, but the second is broader.

## Related

- [[concepts/loop-engineering]]
- [[concepts/maker-checker-verifier]]
- [[concepts/loop-failure-modes]]
- [[concepts/agent-navigation]]
- [[concepts/executable-controls]]
- [[concepts/independent-oracle]]
- [[concepts/trajectory-telemetry]]
- [[posts/hype-check-on-loop-engineering]]
- [[posts/how-to-build-a-reliable-coding-agent-harness]]
- [[concepts/control-plane-replacement]]
- [[concepts/isolation-boundaries]]
- [[posts/why-git-worktrees-matter-coding-agents]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
- [[posts/coding-agent-execution-boundaries]]
- [[concepts/agent-skills]]
- [[posts/ai-agent-3d-printing-creality-k2]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
