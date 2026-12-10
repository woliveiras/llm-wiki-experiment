Structural erosion is complexity accumulating in already-complex code across successive agent patches, making later changes harder.

## Definition

SlopCodeBench, as the post describes it, defines structural erosion as complexity accumulating in already-complex functions, measured alongside verbosity (redundant or unnecessary code). The post's "evolution" question: did the patch preserve the system's ability to absorb later changes? ([[posts/how-to-build-a-reliable-coding-agent-harness]])

## What the blog says

- One-shot benchmarks miss whether a passing patch makes the next change harder. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Across 15 agents, 36 problems, and 196 sequential checkpoints, no agent completed a whole problem; the best strict pass rate was 14.8%. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Structural erosion increased in 77% of trajectories and verbosity in 75.5%. Agent checkpoints averaged 2.0 times the erosion and 2.3 times the verbosity of 473 open-source Python repositories. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Quality guidance lowered initial erosion by up to 62.3% but did not stop degradation, raised cost per checkpoint 12.1%, and reduced strict correctness 2.3 points in aggregate. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- A harness needs sequential benchmarks, regression retention, complexity and duplication trajectories, repeated-hotspot tracking, architectural-boundary checks, and tests for earlier requirements. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- "Evaluate a patch by what it fixes and what it makes easier or harder next." ([[posts/how-to-build-a-reliable-coding-agent-harness]])

## Tensions and open questions

- Verbosity and concentrated complexity cover only two dimensions of maintainability. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- The cleanliness study links structure to per-task navigation cost, and SlopCodeBench shows degradation over repeated changes; no study shows how the two compound. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

> Maintainer note: this is a code-level counterpart to [[concepts/comprehension-debt]] (the human-understanding side) and to "scope creep by iteration" in [[concepts/loop-failure-modes]]. The posts do not connect them.

## Related

- [[concepts/repository-navigation]]
- [[concepts/harness-evaluation]]
- [[concepts/comprehension-debt]]
- [[concepts/loop-failure-modes]]
- [[sources/orlanski-slopcodebench]]
- [[sources/trivedi-code-cleanliness]]
