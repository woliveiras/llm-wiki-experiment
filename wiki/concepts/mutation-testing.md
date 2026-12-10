Mutation testing alters a program in small, deliberate ways and checks whether the test suite rejects each alteration; a surviving alteration shows a gap in the suite.

## Definition

The post uses mutation testing and semantic variants as a diagnostic for under-constrained test suites. A surviving variant means the suite accepted a plausible semantic alteration. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

## What the blog says

- At least one semantic variant survived in 385 of 500 SWE-bench Verified instances (77.0%). The study generated operator-based and LLM-based variants of the reference patches and ran the original regression suites. ([[posts/how-to-build-a-reliable-coding-agent-harness]], [[sources/li-regression-suite-mutation-2026]])
- The 77.0% is not a rate of wrong accepted agent patches. It shows the suites accepted at least one plausible alteration. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Retained tests had to pass the reference patch, fail a surviving variant, and stay valid under behavior-preserving transformations. Of 1,316 candidate tests, 1,014 were retained across 211 instances. ([[posts/how-to-build-a-reliable-coding-agent-harness]], [[sources/li-regression-suite-mutation-2026]])
- With the augmented suites, the resolved rates of ten repair agents fell by 4.2 to 9.0 points, which changed the leaderboard order. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Mutation score is a diagnostic signal, not proof of production correctness. A surviving variant may not be a severe defect. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

## Tensions and open questions

> Maintainer note: The post's body calls the study "STING," but the reference list gives a different title. This page uses the reference title. See [[sources/li-regression-suite-mutation-2026]].

> Maintainer note: The study's LLM-based components used one model, and it does not make every mutation realistic or severe. The post says both points.

## Related

- [[concepts/independent-oracle]]
- [[concepts/proportional-verification]]
- [[concepts/loop-failure-modes]]
- [[posts/how-to-build-a-reliable-coding-agent-harness]]
