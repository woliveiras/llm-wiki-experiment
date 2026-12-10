SWE-bench Verified is a 500-task software engineering benchmark that three studies cited by the blog use to evaluate coding agents.

## What it is

The post does not describe the benchmark itself. It reports that the agent-generated-tests study ran all 500 SWE-bench Verified tasks, the STING study mutated all 500 reference patches, and the token-consumption study ran eight models on it through OpenHands. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

## What the blog says

- With mini-SWE-agent, six models showed test-writing rates unrelated to resolution within each model. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- At least one semantic variant of the reference patch survived the original regression suite in 77.0% of instances; augmenting the suites lowered ten agents' resolved rates by 4.2 to 9.0 points and changed leaderboard order. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Token use on the same task varied up to 30 times across runs (OpenHands, four runs per problem). ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- The navigable-code post cites the token study's SWE-bench Verified setup (eight frontier models, four runs per problem) for the 30x same-task variation. ([[posts/writing-code-coding-agents-can-navigate]])

## Version-specific claims

- Model results (Claude Opus 4.5 resolving 74.4%, GPT-5.2 71.8%) come from a 2026 preprint, version 2, with mini-SWE-agent and one trajectory per model-task pair. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- The leaderboard-order change is tied to STING's augmented suites as of its 2026 preprint. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

> Maintainer note: the STING result suggests leaderboard numbers on this benchmark overstate correctness to some degree; the post itself warns that a surviving variant is not necessarily a severe defect.

## Related

- [[concepts/independent-test-oracle]]
- [[concepts/harness-evaluation]]
- [[sources/chen-agent-generated-tests]]
- [[sources/li-sting-mutation-regression-suites]]
- [[sources/bai-ai-agents-spend-money]]
- [[posts/writing-code-coding-agents-can-navigate]]
