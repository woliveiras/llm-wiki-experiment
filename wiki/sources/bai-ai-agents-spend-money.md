Bai et al.'s 2026 arXiv preprint (version 2) on token consumption in agentic coding tasks.

## Reference

- Author or organization: Bai, L., Huang, Z., Wang, X., Sun, J., Mihalcea, R., Brynjolfsson, E., Pentland, A., & Pei, J. (first author Bai et al.)
- Title: How Do AI Agents Spend Your Money? Analyzing and Predicting Token Consumption in Agentic Coding Tasks
- Venue or identifier as listed: arXiv preprint, version 2, arXiv:2604.22750
- Date as listed by the post: 2026
- URL as listed: <https://arxiv.org/abs/2604.22750>

## Cited by

- [[posts/how-to-build-a-reliable-coding-agent-harness]] — linked in the body next to the claims it supports and listed under References. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- [[posts/writing-code-coding-agents-can-navigate]] — linked in the body next to the claims it supports and listed under References. ([[posts/writing-code-coding-agents-can-navigate]])

## Used to support

- Eight frontier models through OpenHands on SWE-bench Verified, four runs per problem. Agentic coding used roughly 1,000x the tokens of code reasoning and chat (abstract), or about 3,500x and 1,200x against two baselines (body); same-task runs differed up to 30x. (Section 2, Section 3) ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Accuracy peaked at intermediate cost and then saturated; the best self-prediction correlation was 0.39, with systematic underestimation. (Figure 3, Figures 10 and 11) ([[posts/how-to-build-a-reliable-coding-agent-harness]])

- The companion post cites only the roughly 1,000x figure, the 30x same-task variation, and accuracy peaking at intermediate cost, to argue avoidable navigation is worth removing. ([[posts/writing-code-coding-agents-can-navigate]])

> Maintainer note: the post points out that the abstract and body give different multipliers; it reports both rather than choosing one.

Related wiki pages:

- [[concepts/harness-evaluation]]
- [[tools/swe-bench-verified]]
- [[posts/writing-code-coding-agents-can-navigate]]

> Maintainer note: [[posts/writing-code-coding-agents-can-navigate]] lists this reference as an arXiv preprint without "version 2," while the harness post lists version 2. The arXiv ID is the same.
