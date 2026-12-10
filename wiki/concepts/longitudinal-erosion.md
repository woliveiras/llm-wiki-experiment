Longitudinal erosion is the gradual loss of code structure across a sequence of agent changes, measured as rising complexity, duplication, and verbosity over successive checkpoints.

## Definition

The post's argument that a one-shot benchmark misses whether a passing patch makes the next change harder. The evaluation asks what a patch fixes and what it makes easier or harder to change next. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

## What the blog says

- SlopCodeBench version 2 evaluated 15 coding agents on 36 problems with 196 sequential checkpoints. Each checkpoint extended the agent's previous implementation under an evolving specification. ([[posts/how-to-build-a-reliable-coding-agent-harness]], [[sources/orlanski-slopcodebench-2026]])
- No agent completed a whole problem. The best strict pass rate was 14.8% of the 196 checkpoints. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Structural erosion increased in 77% of trajectories, and verbosity in 75.5%. Compared with 473 open-source Python repositories, agent checkpoints averaged 2.0 times more structural erosion and 2.3 times more verbosity. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Quality guidance helped the starting point but did not stop degradation. Initial erosion fell by up to 62.3% depending on prompt and model, yet average quality velocity stayed at 1.3 percentage points per checkpoint. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- A harness needs sequential benchmarks, regression retention, complexity and duplication trends, repeated-hotspot tracking, architectural-boundary checks, and tests for earlier requirements. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

## Tensions and open questions

> Maintainer note: SlopCodeBench measures two maintainability dimensions, verbosity and concentrated complexity. The post notes that no cited study shows how these effects compound with navigation cost in the same repositories.

> Maintainer note: "Quality velocity" is the source's term. This wiki uses it as the post reports it and does not define it further.

## Related

- [[concepts/agent-navigation]]
- [[concepts/run-variance]]
- [[concepts/harness-engineering]]
- [[posts/how-to-build-a-reliable-coding-agent-harness]]
