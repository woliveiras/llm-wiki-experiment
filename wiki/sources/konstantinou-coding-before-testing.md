Konstantinou et al.'s 2026 arXiv preprint on how seeing code first weakens LLM-generated tests.

## Reference

- Author or organization: Konstantinou, M., Tambon, F., & Papadakis, M.
- Title: On the Risk of Coding Before Testing: An Empirical Study on LLM-Based Test Generation Workflow
- Venue or identifier as listed: arXiv preprint, arXiv:2607.05139
- Date as listed by the post: 2026
- URL as listed: <https://arxiv.org/abs/2607.05139>

## Cited by

- [[posts/how-to-build-a-reliable-coding-agent-harness]] — linked in the body next to the claims it supports and listed under References. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

## Used to support

- Specification-only tests detected about 25% of selected faulty implementations vs about 14% for tests written after the faulty code; giving both task and code cut detection 13.2% on average. (Abstract, Figure 2, Finding 1) ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Fresh-context test generation before code improved detection 7.9% to 17.7%; summarization, Chain-of-Thought, and Chain-of-Verification did not close the gap. (Findings 2 and 3, Table IV) ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Test count and line coverage did not explain the difference. (Tables V and VI) ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Used HumanEval+, MBPP, and BigCodeBench with researcher-selected faulty Python implementations; the post warns against generalizing effect sizes. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

> Maintainer note: no arXiv version or review status is listed.

Related wiki pages:

- [[concepts/independent-test-oracle]]
- [[concepts/diff-coverage]]
