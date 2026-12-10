Parallel agents are several coding agents working on the same repository at the same time, each needing its own mutable state.

## Definition

A topology shift from "one developer, one mutable checkout, several tasks over time" to "one developer plus several agents, several tasks at the same time." ([[posts/why-git-worktrees-matter-coding-agents]])

## What the blog says

- Coding agents differ from code completion because they act on the filesystem: they search, edit across modules, install dependencies, run tests, retry, and commit. ([[posts/why-git-worktrees-matter-coding-agents]])
- Branch switching serializes one directory across tasks; parallel workers need all states at once. In one checkout, one agent can format a file another is reading, or replace a dependency while a third runs tests. ([[posts/why-git-worktrees-matter-coding-agents]])
- "Parallelism only helps when the work can be decomposed." Constrain the task, inspect the output, and keep human judgment in the loop. ([[posts/why-git-worktrees-matter-coding-agents]])
- Integration is the limit: a human or coordinator decides order, resolves conflicts, runs combined checks, and reviews final behavior. ([[posts/why-git-worktrees-matter-coding-agents]])
- Reduce parallelism when tasks overlap heavily; three agents changing the same interfaces only postpone the collision to integration. ([[posts/why-git-worktrees-matter-coding-agents]])
- More isolated streams produce more output to understand and combine, which moves pressure onto review. ([[posts/why-git-worktrees-matter-coding-agents]])
- A 2026 preprint (CAID) combining dependency-aware delegation, isolated workspaces, branches, merges, and executable tests reports gains over single-agent baselines on two long-horizon benchmarks; the post says this supports one orchestration design, not that every task needs multiple agents or that worktrees caused the gains. ([[posts/why-git-worktrees-matter-coding-agents]])
- Parallel agent work without isolated workspaces leads to merge conflicts, hidden state, and hard-to-debug behavior. ([[posts/hype-check-on-loop-engineering]])
- Two tasks can have separate worktrees, containers, ports, databases, passing tests, and clean diffs and still be incompatible: the same API contract changed twice, migrations that fail in sequence, duplicated abstractions, or combined resource use over a real limit. ([[posts/coding-agent-execution-boundaries]])
- "A collection of individually green environments is evidence about the tasks, not proof about the combined system." ([[posts/coding-agent-execution-boundaries]])
- For several trusted agents in a large monorepo, the post suggests worktrees, warm images, unique ports, and carefully shared immutable caches. ([[posts/coding-agent-execution-boundaries]])
- Concurrent agents turn local runtime state from an informal convention into an architectural coordination concern; the post labels this an engineering interpretation. ([[posts/coding-agent-execution-boundaries]])
- For buyers who delegate many tasks in parallel, the buying guide suggests premium or multiple surfaces with independent execution and measuring queue time, review capacity, transfer, retries, and coordination. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])

## Tensions and open questions

> Maintainer note: the review pressure from parallel output connects to [[concepts/comprehension-debt]] and [[concepts/automation-bias]], but the worktree post defers that discussion to the not-yet-ingested code-review-in-the-ai-era-we-need-to-change post.

> Maintainer note: [[concepts/subagent]] covers specialized agents inside one task; this page covers concurrent agents on separate tasks. The posts do not compare the two.

## Related

- [[concepts/worktree-isolation]]
- [[concepts/isolation-boundaries]]
- [[concepts/subagent]]
- [[concepts/agent-harness]]
- [[sources/geng-asynchronous-swe-agents]]
- [[posts/why-git-worktrees-matter-coding-agents]]
- [[concepts/task-specific-service-resources]]
- [[concepts/coordination-vs-containment]]
- [[posts/coding-agent-execution-boundaries]]
- [[concepts/cost-per-accepted-task]]
- [[sources/willison-parallel-coding-agents]]
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]
