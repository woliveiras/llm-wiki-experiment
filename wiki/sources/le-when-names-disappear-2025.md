arXiv preprint by Le et al. (2025) that tests how semantics-preserving identifier obfuscation affects LLM code summarization and execution prediction.

## Reference

- Authors: Le, C. C., Pham, M. V. T., Van, C. D., Phan, H. N., Phan, H. N., & Nguyen, T. N.
- Title: _When Names Disappear: Revealing What LLMs Actually Understand About Code_
- Venue and status: arXiv preprint, as the post lists it. No version or peer-review status listed.
- Identifier: arXiv:2510.03178, https://arxiv.org/abs/2510.03178
- Date: 2025 (as listed by the post). Exact submission date not listed.
- Verified against the arXiv record: no. The operation did not fetch the web.

## Cited by

- [[posts/how-to-build-a-reliable-coding-agent-harness]] (body and References)
- [[posts/writing-code-coding-agents-can-navigate]] (body and References)

## Used to support

- On ClassEval class-level summarization, GPT-4o's rubric score fell from 87.3% to 58.7% after obfuscation, with effects that varied by model, task, and benchmark. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Identifiers carry intent used by at least some models, and they serve as useful targets for symbols and grep. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- The navigable-code post gives the ClassEval scores as bare numbers, 87.3 and 58.7, with no unit. The companion post gives them as percentages. ([[posts/writing-code-coding-agents-can-navigate]])
- The navigable-code post infers that intent-bearing names help grep and symbol search. The study measured summarization and execution prediction, not repository search. ([[posts/writing-code-coding-agents-can-navigate]])

> Maintainer note: The earlier bullet saying identifiers serve as targets for symbols and grep is the companion post's inference, not a result of this study. The navigable-code post's version of that inference is the third bullet above.