Orlanski et al.'s 2026 arXiv preprint (version 2) introducing SlopCodeBench, a long-horizon benchmark of agent code degradation.

## Reference

- Author or organization: Orlanski, G., Roy, D., Yun, A., Shin, C., Gu, A., Ge, A., Adila, D., Roberts, N., Sala, F., & Albarghouthi, A. (first author Orlanski et al.)
- Title: SlopCodeBench: Benchmarking How Coding Agents Degrade Over Long-Horizon Iterative Tasks
- Venue or identifier as listed: arXiv preprint, version 2, arXiv:2603.24755
- Date as listed by the post: 2026
- URL as listed: <https://arxiv.org/abs/2603.24755>

## Cited by

- [[posts/how-to-build-a-reliable-coding-agent-harness]] — linked in the body next to the claims it supports and listed under References. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- [[posts/writing-code-coding-agents-can-navigate]] — linked in the body next to the claims it supports and listed under References. ([[posts/writing-code-coding-agents-can-navigate]])

## Used to support

- 15 agents, 36 problems, 196 checkpoints: no agent completed a problem; best strict pass rate 14.8%; erosion rose in 77% of trajectories and verbosity in 75.5%. (Sections 2 and 3, Table 1) ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Quality prompts improved starting quality but not the degradation trend, and raised cost. (RQ4, Table 3) ([[posts/how-to-build-a-reliable-coding-agent-harness]])

- The companion post repeats the headline results and adds that quality prompts cut initial verbosity by up to 34.8%, average quality velocity degraded about 1.3 points per checkpoint, cost per checkpoint rose 12.1%, and correctness fell 2.3 points. It uses this to argue navigability guidance must recur. ([[posts/writing-code-coding-agents-can-navigate]])

Related wiki pages:

- [[concepts/structural-erosion]]
- [[posts/writing-code-coding-agents-can-navigate]]
- [[concepts/ai-slop]] — different, broader sense of "slop" (maintainer link)
