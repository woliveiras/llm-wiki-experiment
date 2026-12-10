Trajectory observability means recording what an agent did during a run, so failures can be attributed to navigation, tools, oracles, policy, or evaluation.

## Definition

The final diff does not show why the agent chose its files, which tools it ignored, which tests it ran, or what preceded the successful attempt. Trajectory data turns those unknowns into evidence. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

## What the blog says

- When technically and legally appropriate, record the normalized task; model, harness, repository, tool, and policy versions; files discovered, read, revisited, and edited; queries; available and invoked tools; skipped steps; commands; test, gate, coverage, and mutation results; tokens, calls, retries, and context resets; permission escalations; evaluator decisions and approvals. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Do not store or expose hidden chain-of-thought. Observable actions, artifacts, decisions, commands, and outcomes are enough. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Without this data, a harness cannot tell a weak graph from one never called, a weak oracle from one that missed the changed path, or a failed gate from a bypassed one. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- The reference architecture ends with an evidence manifest: what changed, what ran, what passed or failed, what was not applicable, remaining uncertainty, approvals, and artifact and tool versions. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Navigation signals to watch as trends over many changes: files revisited, distinct files read, time or tokens before the first relevant edit, repeated hotspot growth, unrelated files changed. Each has a caveat (legitimate verification, cross-cutting tasks, model and harness changes, metric limits, real hidden dependencies). ([[posts/writing-code-coding-agents-can-navigate]])
- Do not turn these signals into universal thresholds without calibration; compare similar tasks, repeat runs, and inspect outliers. Token count alone does not prove architecture quality. ([[posts/writing-code-coding-agents-can-navigate]])
- File revisitation is observable behavior, not a direct measure of confidence or confusion, but a useful proxy for an uncertain route. ([[posts/writing-code-coding-agents-can-navigate]])
- Zup's CodeGen keeps a durable timeline of model responses, tool calls, and transitions for debugging and compliance. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Inspect autonomous trajectories when measuring outcomes: passing after unsafe commands, excessive retries, or accidental network access is not a clean success. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- The autonomy post uses traces (decisions, tool calls, approvals, handoffs) to explain how a result was reached, then verifies the result independently against the system of record. ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## Tensions and open questions

> Maintainer note: [[posts/hype-check-on-loop-engineering]] recommends an attempt log in the loop's state (see [[concepts/context-engineering]]), aimed at later iterations and reviewers. This post's telemetry is aimed at diagnosing and measuring the harness. The two overlap but serve different readers.

## Related

- [[concepts/agent-harness]]
- [[concepts/harness-evaluation]]
- [[concepts/executable-controls]]
- [[concepts/context-engineering]]
- [[concepts/structural-erosion]]
- [[posts/writing-code-coding-agents-can-navigate]]
- [[tools/zup-codegen]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
- [[sources/anthropic-demystifying-evals]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
