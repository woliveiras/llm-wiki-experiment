Maker, checker, and verifier are three roles in an agent loop that keep the agent from grading its own work.

## Definition

The maker changes the system. The checker reviews the output against the spec and conventions. The verifier runs objective checks (tests, type checks, linters, scanners, benchmarks, screenshot or contract tests). These are roles, not agents: they can be subagents, steps of one agent, deterministic commands, or humans. ([[posts/hype-check-on-loop-engineering]])

## What the blog says

- The maker should be optimized for productive implementation, not final judgment. ([[posts/hype-check-on-loop-engineering]])
- The checker looks for missed acceptance criteria, scope expansion, risky patterns, and solutions more complex than the problem. ([[posts/hype-check-on-loop-engineering]])
- Strong loops run deterministic checks first and judgment checks second. ([[posts/hype-check-on-loop-engineering]])
- Independent checking matters because agents produce plausible explanations for incomplete work. Overconfidence stops loops too early, while misplaced optimism keeps them spending tokens. ([[posts/hype-check-on-loop-engineering]])
- Without separate roles, a loop risks self-confirming review (see [[concepts/loop-failure-modes]]). ([[posts/hype-check-on-loop-engineering]])
- When the same agent writes the implementation and its tests, it can reproduce the same wrong assumptions in both. ([[posts/your-code-looks-professional-can-you-explain-it]])
- Implementation should be separated from its oracle: the test suite must contain information that did not originate from the implementation it judges. See [[concepts/independent-test-oracle]]. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- The reference architecture adds an independent evaluator after deterministic gates; because another agent may share the implementation model's biases, "independence is relative." ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Deterministic gates each produce an explicit, reproducible result, and human review follows risk. See [[concepts/proportional-verification]]. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- A focused navigability review pass (vocabulary, hidden dependencies, extraction value, scattering, wiring comments) runs separately from correctness review and must report exact files and symbols or say no issue exists. ([[posts/writing-code-coding-agents-can-navigate]])
- In the hypothetical double-charge example, an agent fix that passes CI and gets another agent's approval still does not show the fix is safe; the evidence (does the test reproduce concurrent requests?) is the question. ([[posts/human-approval-agent-workflows-evidence]])
- The software factory splits roles across separate jobs: Issue to Code proposes, a separate `verify` job and CI test the proposal, and Code Review and QA comment independently on the same commit; each role has its own prompt. ([[posts/software-factory-with-github-actions]])

## Tensions and open questions

> Maintainer note: the post calls an AI reviewer that checks a diff against a spec a "judgment-based" verifier, but it also names that job as the checker role. The line between a judgment verifier and a checker is blurry in the post.

> Maintainer note: [[posts/your-code-looks-professional-can-you-explain-it]] makes a related point about tests sharing the implementation's blind spots, but it addresses a human reviewer's understanding, not loop roles.

> Maintainer note: [[posts/how-to-build-a-reliable-coding-agent-harness]] supplies the strongest evidence in the wiki for separating roles (tests written after seeing faulty code catch fewer faults), but it does not use the maker/checker/verifier vocabulary. Its "independent evaluator" roughly matches the checker role, and its deterministic gates match the verifier.

> Maintainer note: the factory post does not use maker/checker/verifier vocabulary. Its Issue to Code, Code Review/QA, and CI roles map onto them by my reading; Code Review and QA both run Codex, so the [[posts/how-to-build-a-reliable-coding-agent-harness]] caveat that "independence is relative" applies.

## Related

- [[concepts/subagent]]
- [[concepts/loop-engineering]]
- [[concepts/loop-failure-modes]]
- [[concepts/illusion-of-sophistication]]
- [[concepts/independent-test-oracle]]
- [[concepts/proportional-verification]]
- [[posts/how-to-build-a-reliable-coding-agent-harness]]
- [[concepts/smallest-coherent-change]]
- [[posts/writing-code-coding-agents-can-navigate]]
- [[posts/human-approval-agent-workflows-evidence]]
- [[concepts/software-factory]]
- [[posts/software-factory-with-github-actions]]
