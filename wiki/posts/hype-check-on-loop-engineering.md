A hype check arguing that loop engineering is a real but narrower practice than its coverage suggests: designing the control system around a coding agent, not building an autonomous engineer.

## Claim

Loop engineering names a real shift: engineers design the system around a coding agent (trigger, context, verifier, state, and stop condition) instead of prompting it turn by turn. The post argues this practice grew out of agentic loops, ReAct, Reflexion, hooks, skills, worktrees, and goal mode, and that it fits only work with objective feedback and a bounded blast radius. ([[posts/hype-check-on-loop-engineering]])

## Key points

- Working definition: loop engineering is designing the system that decides when an agent works, with what context and checks, and when it stops. ([[posts/hype-check-on-loop-engineering]])
- The control flow changes from a human-driven prompt cycle to trigger, agent action, environment response, verifier, state update, and continue-or-stop. ([[posts/hype-check-on-loop-engineering]])
- Subagents are one optional component. A useful loop can be one agent that repeats a fix-and-test cycle. ([[posts/hype-check-on-loop-engineering]])
- Maker, checker, and verifier roles stop a loop from grading its own work. Deterministic checks run first, judgment checks second. ([[posts/hype-check-on-loop-engineering]])
- Closed loops (constrained path, known budget, defined checks) are the default for production work. Open loops produce options and evidence, not mergeable code. ([[posts/hype-check-on-loop-engineering]])
- Stop conditions must be checkable and cover success, failure, budget exhaustion, and ambiguous progress. ([[posts/hype-check-on-loop-engineering]])
- Safe execution means isolated worktrees, filesystem and network sandboxing, scoped credentials, and permissions matched to the task. ([[posts/hype-check-on-loop-engineering]])
- Three example loops (failing test repair, dependency upgrade, PR review) are described as synthesized from the patterns, not copied from a vendor workflow. ([[posts/hype-check-on-loop-engineering]])
- The post proposes six metrics: completion rate, halt quality, cost per completed task, review burden, comprehension debt, and failure concentration. It reports no measured values. ([[posts/hype-check-on-loop-engineering]])
- Listed failure modes: goal drift, verification theater, scope creep by iteration, self-confirming review, cost blindness, and permission mismatch. ([[posts/hype-check-on-loop-engineering]])
- Use loops where the goal, verifier, budget, and stop condition can be written down. Keep architecture, auth, migrations, billing, and broad-credential work interactive. ([[posts/hype-check-on-loop-engineering]])

> Maintainer note: The example stop thresholds (for example, 5 iterations, 30 minutes, 5 changed files) are illustrative. The post gives no basis for them and reports no measured results, so do not cite them as findings.

> Maintainer note: The body names ReAct and Reflexion but links no source near a claim. Their references are listed only in the post's References section. The post also points to a chapter of the author's book and to a code-review post; neither is an external source for this wiki.

## Concepts and tools

- [[concepts/loop-engineering]]
- [[concepts/agentic-loop]]
- [[concepts/harness-engineering]]
- [[concepts/subagents]]
- [[concepts/maker-checker-verifier]]
- [[concepts/stop-conditions]]
- [[concepts/closed-and-open-loops]]
- [[concepts/safe-execution]]
- [[concepts/loop-failure-modes]]
- [[concepts/comprehension-debt]] (named as one of the six proposed metrics)
- [[tools/geremmyas]] (repository the post names for its example loops)

## External sources cited

- [[sources/addy-osmani-loop-engineering]]
- [[sources/anthropic-claude-code-goal]]
- [[sources/anthropic-claude-code-hooks]]
- [[sources/anthropic-claude-code-sandboxing]]
- [[sources/firecrawl-loop-engineering]]
- [[sources/kilo-what-is-loop-engineering]]
- [[sources/mindstudio-what-is-loop-engineering]]
- [[sources/openai-codex-follow-goals]]
- [[sources/openai-codex-hooks]]
- [[sources/openai-codex-prompting]]
- [[sources/openai-codex-sandboxing]]
- [[sources/openai-codex-skills]]
- [[sources/owasp-top-10-agentic-applications-2026]]
- [[sources/owasp-top-10-llm-applications]]
- [[sources/shinn-reflexion-2023]]
- [[sources/simon-willison-designing-agentic-loops]]
- [[sources/yao-react-2022]]
- [[sources/zhou-lats-2023]]

## Related posts

- [[posts/your-code-looks-professional-can-you-explain-it]]. Shares the comprehension-debt concern. The hype check lists it as a loop metric; this post treats it as an individual diagnostic.
- The post links to `/posts/code-review-in-the-ai-era-we-need-to-change/`, which is not in the wiki and was not ingested.
- [[posts/how-to-build-a-reliable-coding-agent-harness]]. Both treat the environment around the agent as the control system, and both give verification a central role. This post's evidence is about navigation, tests, and oracles; it does not discuss the six loop metrics.
- [[posts/why-git-worktrees-matter-coding-agents]]. Covers worktrees as a source-state boundary. This page lists isolated worktrees as a safe-execution control. The worktree post says a worktree isolates files and the index, not processes or the services an agent can reach.
- [[posts/coding-agent-execution-boundaries]]. Narrows the "isolated worktrees" control: a worktree isolates source, and the later post lists the layers that cover processes, services, and credentials.
