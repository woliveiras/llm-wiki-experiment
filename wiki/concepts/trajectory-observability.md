Trajectory observability means recording what an agent did during a run, so failures can be attributed to navigation, tools, oracles, policy, or evaluation.

## Definition

The final diff does not show why the agent chose its files, which tools it ignored, which tests it ran, or what preceded the successful attempt. Trajectory data turns those unknowns into evidence. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

## What the blog says

- When technically and legally appropriate, record the normalized task; model, harness, repository, tool, and policy versions; files discovered, read, revisited, and edited; queries; available and invoked tools; skipped steps; commands; test, gate, coverage, and mutation results; tokens, calls, retries, and context resets; permission escalations; evaluator decisions and approvals. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Do not store or expose hidden chain-of-thought. Observable actions, artifacts, decisions, commands, and outcomes are enough. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Without this data, a harness cannot tell a weak graph from one never called, a weak oracle from one that missed the changed path, or a failed gate from a bypassed one. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- The reference architecture ends with an evidence manifest: what changed, what ran, what passed or failed, what was not applicable, remaining uncertainty, approvals, and artifact and tool versions. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

## Tensions and open questions

> Maintainer note: [[posts/hype-check-on-loop-engineering]] recommends an attempt log in the loop's state (see [[concepts/context-engineering]]), aimed at later iterations and reviewers. This post's telemetry is aimed at diagnosing and measuring the harness. The two overlap but serve different readers.

## Related

- [[concepts/agent-harness]]
- [[concepts/harness-evaluation]]
- [[concepts/executable-controls]]
- [[concepts/context-engineering]]
