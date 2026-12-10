Trajectory telemetry is the recorded sequence of an agent run's actions, such as files read, tools invoked, gates passed, and permissions requested, kept as evidence beyond the final diff.

## Definition

The post's observability requirement: record the normalized task, the versions in use, and the actions taken during a run, then build an evidence manifest from them. The recorded actions should make it possible to tell apart specification, navigation, adoption, implementation, oracle, environment, policy, and evaluation failures. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

## What the blog says

- The final diff does not show why the agent chose its files, which tools it ignored, which tests it ran, or what came before the successful attempt. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- When technically and legally appropriate, record the normalized task; model, harness, repository, tool, and policy versions; files discovered, read, revisited, and edited; queries; tools available and invoked; completed or skipped steps; commands; test, gate, coverage, and mutation results; tokens and calls; retries and context resets; permission escalations; and evaluator decisions. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Do not store or expose hidden chain-of-thought. Observable actions, artifacts, decisions, commands, and outcomes are enough to diagnose most failures. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Without this record, the harness cannot tell a weak graph from one never called, a weak oracle from one that missed the changed path, or a failed gate from a bypassed one. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- The evidence manifest should state what changed, what ran, what passed or failed, what did not apply, remaining uncertainty, approvals, and artifact and tool versions. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- The platform case in the post records cost, latency, route selection, tool failures, sandbox violations, developer acceptance, retries, and fallback rate, and says the metrics must match the workload. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- The agent-autonomy post says traces should show the decisions, tool calls, approvals, and handoffs that led to an outcome, so the path can be checked as well as the result. ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## Tensions and open questions

> Maintainer note: The post gives no schema, storage format, or retention rule for these records. Not verified.

> Maintainer note: The post says recording is subject to what is "technically and legally appropriate" but does not discuss the privacy or access implications of storing run data.

## Related

- [[concepts/agent-navigation]]
- [[concepts/executable-controls]]
- [[concepts/run-variance]]
- [[concepts/harness-engineering]]
- [[posts/how-to-build-a-reliable-coding-agent-harness]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
