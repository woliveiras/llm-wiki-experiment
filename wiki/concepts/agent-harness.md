An agent harness is the operating context that makes a coding agent useful inside a specific repository.

## Definition

The environment around an agent in a real project: repo instructions, coding conventions, test commands, permissions, skills, MCP servers, hooks, and review rules. It cuts repeated explanation and makes good behavior more likely across sessions. ([[posts/hype-check-on-loop-engineering]])

[[posts/how-to-build-a-reliable-coding-agent-harness]] defines a coding-agent harness as the execution and verification system surrounding the model: it prepares the repository, builds context, provides navigation tools, manages permissions and workflow, runs checks, collects evidence, retries failures, and decides what counts as complete. A system prompt, framework, test runner, MCP server, or instruction file may be part of it, but none is the whole harness. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

## What the blog says

- The author's own harness includes project instructions, AGENTS.md, skills, hooks, custom agents, commands, review checklists, and verification steps. ([[posts/hype-check-on-loop-engineering]])
- A harness teaches an agent how to work in a repository. A loop decides when and why to invoke that harness. ([[posts/hype-check-on-loop-engineering]])
- When a loop fails the same way repeatedly, the fix is usually a better harness, a smaller task boundary, a stronger verifier, or a clearer stop condition, not a better model. ([[posts/hype-check-on-loop-engineering]])

- The model is one component; the harness determines what it can see and do and which evidence it must produce. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- A reliable harness must optimize the repository for agent navigation and move most verification from natural-language instructions into executable, independent, and measurable mechanisms. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Five responsibilities: maps, controls, oracles, evidence, and evolution. See [[concepts/repository-navigation]], [[concepts/executable-controls]], [[concepts/independent-test-oracle]], [[concepts/trajectory-observability]], [[concepts/structural-erosion]]. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- The proposed reference architecture runs from task normalization and risk classification through semantic localization, structural impact mapping, independent oracle construction, implementation, deterministic gates, independent evaluation, human review, an evidence manifest, and longitudinal evaluation. The post says no study evaluated it as a whole. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- The harness itself should be measured with ablations; see [[concepts/harness-evaluation]]. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- A companion post covers the code side of the harness: rules in AGENTS.md for naming, boundaries, and wiring, plus a navigability review pass. It says harness-level impact analysis and code-level searchable wiring are both needed. ([[posts/writing-code-coding-agents-can-navigate]])
- The platform post says its ten recurring layers (client, identity, gateway, router, inference, fallback, tools, sandbox, observability, versioned configuration) together form the coding-agent harness, with its diagram focused on who operates each layer. See [[concepts/internal-coding-agent-platform]]. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- The worktree post uses harness for the operational system around the model (instructions, task decomposition, tools, permissions, environment setup, verification, stopping conditions) and places a worktree inside it as an environment primitive. The harness must still choose the base commit, provision ignored files, scope commands, define checks, and control integration. ([[posts/why-git-worktrees-matter-coding-agents]])
- The execution-boundaries post adds isolation to the harness: instructions, repository context, source boundary, execution environment, permissions, task-specific services, verification, evidence, and cleanup policy. Docker may implement part of the execution boundary; the harness defines task, authority, service, verification, and lifecycle policy. ([[posts/coding-agent-execution-boundaries]])
- "Run the agent in Docker" is the wrong level of recommendation, because a container does not decide task specification, approvals, evidence, migration compatibility, or merging. ([[posts/coding-agent-execution-boundaries]])
- A harness can preserve control-plane separation by provisioning the container before the agent starts and withholding daemon access. ([[posts/coding-agent-execution-boundaries]])
- A skill can also package domain knowledge outside coding: the K2 skill is a portable method for 3D printing questions, separate from project memory. See [[concepts/agent-skill]]. ([[posts/ai-agent-3d-printing-creality-k2]])
- The buying guide separates four choices: the model generates and interprets text; the harness adds context, tools, permissions, retries, checkpoints, and recording; the execution environment supplies the runtime; the subscription is only the entitlement to a route. The same model name can therefore behave and cost differently across tools. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- It cites an Artificial Analysis estimate of US$ 0.11 to 0.62 per attempt for one model depending on harness, and RUNTA/Baseten's 27,280 runs showing model–harness–task interactions (neither in its References). ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- The autonomy post calls the runtime "sometimes called the agent harness": application code that assembles state, invokes the model, enforces budgets, executes permitted actions, and records results, with approval and completion as inspectable states. ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## Tensions and open questions

> Maintainer note: the post puts context (AGENTS.md, docs, logs, prior attempts) under "the harness" in its loop anatomy, which overlaps with [[concepts/context-engineering]]. It does not separate the two.

> Maintainer note: the two posts frame the harness differently. [[posts/hype-check-on-loop-engineering]] treats it as operating context (instructions, skills, hooks) that a loop invokes, and lists verification steps as one ingredient. [[posts/how-to-build-a-reliable-coding-agent-harness]] makes verification, workflow control, and completion decisions central, which covers ground the hype check assigns to the loop (verifiers, stop decisions). The definitions overlap but are not identical, and neither post references the other.

> Maintainer note: the platform post adds a third framing: the harness as company-operated infrastructure (identity, gateways, routing, inference). It links the harness post for verification and does not engage the hype check's definition.

> Maintainer note: the worktree post's harness list combines the hype check's operating context with the harness post's verification and stopping responsibilities, and links the harness post for detail. It is closest to [[posts/how-to-build-a-reliable-coding-agent-harness]].

> Maintainer note: the execution-boundaries post gives a fifth harness list. It links the harness post and is closest to it and to the worktree post, adding services, evidence, and cleanup policy as named components.

> Maintainer note: the buying guide gives a sixth, shorter harness list (context, tools, permissions, retries, checkpoints, recording) and is the first post to treat the harness as a purchasing variable separate from the model and the plan.

## Related

- [[concepts/agentic-workflow]]
- [[concepts/loop-engineering]]
- [[concepts/context-engineering]]
- [[tools/codex]]
- [[tools/claude-code]]
- [[sources/openai-codex-agent-skills]]
- [[sources/openai-codex-hooks]]
- [[sources/claude-code-hooks-guide]]
- [[posts/how-to-build-a-reliable-coding-agent-harness]]
- [[concepts/repository-navigation]]
- [[concepts/executable-controls]]
- [[concepts/independent-test-oracle]]
- [[concepts/trajectory-observability]]
- [[concepts/structural-erosion]]
- [[concepts/harness-evaluation]]
- [[concepts/proportional-verification]]
- [[posts/writing-code-coding-agents-can-navigate]]
- [[concepts/internal-coding-agent-platform]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
- [[concepts/worktree-isolation]]
- [[posts/why-git-worktrees-matter-coding-agents]]
- [[concepts/task-environment-lifecycle]]
- [[posts/coding-agent-execution-boundaries]]
- [[concepts/agent-skill]]
- [[posts/ai-agent-3d-printing-creality-k2]]
- [[tools/model-context-protocol]]
- [[concepts/cost-per-accepted-task]]
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]
- [[concepts/durable-run-state]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
