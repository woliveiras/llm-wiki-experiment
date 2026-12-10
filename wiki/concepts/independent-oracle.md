An independent oracle is a test, property, or evaluator that can contradict an implementation because it carries information that did not come from that implementation.

## Definition

The post's oracle requirement: a test suite needs information that did not originate from the implementation it judges. The implementation agent can see public criteria and tests, but should not control everything that judges it. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

## What the blog says

- Test-writing frequency is not a correctness metric. Claude Opus 4.5 wrote test artifacts in 83.0% of SWE-bench Verified tasks and resolved 74.4%; GPT-5.2 wrote tests in 0.6% and resolved 71.8%. ([[posts/how-to-build-a-reliable-coding-agent-harness]], [[sources/chen-agent-generated-tests-2026]])
- Paired interventions changed cost more than success. Encouraging GPT-5.2 to write tests kept its resolved rate at 71.8% while input tokens rose 9.0%. Discouraging Kimi K2 Thinking from writing tests cut input tokens 49.0% and its resolved rate fell 2.6 points. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Tests written from the task description detect more faults. Specification-only tests detected about 25% of selected faulty implementations, versus about 14% for tests written after exposure to faulty code. Providing both task and code cut fault detection by 13.2% on average. ([[posts/how-to-build-a-reliable-coding-agent-harness]], [[sources/konstantinou-coding-before-testing-2026]])
- Generating tests in a fresh interaction before coding improved fault detection by 7.9% to 17.7%, depending on the model. Summarization, Chain-of-Thought, and Chain-of-Verification did not remove the gap. ([[posts/how-to-build-a-reliable-coding-agent-harness]], [[sources/konstantinou-coding-before-testing-2026]])
- Line coverage did not explain the difference. Several configurations reached about 95% to 99% line coverage with very different fault-detection rates. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- The changed code may not run at all. Of 4,387 agent PRs that modified code under test, 50.4% contained no test changes. Agent-added tests increased diff coverage in 35.9% of the Java cases and 22.5% of the Python cases. ([[posts/how-to-build-a-reliable-coding-agent-harness]], [[sources/dipongkor-agentic-pr-coverage-2026]])
- Coverage shows unexecuted changes, not wrong expectations. The post suggests changed-code and branch coverage, explicit error scenarios, and integration validation where unit tests cannot reach a boundary. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Protect independent tests from the implementation agent. Acceptance criteria should exist before implementation, and held-out scenarios should be preserved. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Before choosing a duplicated copy as the canonical one, a test of the expected behavior was written and run against the package copy. It failed, because that copy had fallen behind the web application. The test decided which copy was the source of truth, not the copy's location. ([[posts/turning-unknown-duplication-into-solid-architecture]], [[concepts/canonical-owner]])
- The 3D printing post treats the physical print as the last check on a slicing hypothesis. A Preview screenshot can support a review, but it cannot show that the print will succeed. ([[posts/ai-agent-3d-printing-creality-k2]], [[tools/creality-print]])
- The acceptance criterion must exist outside the model's confidence. A suspected bug must reproduce and survive triage, a program must pass an evaluator, and an apparent clinical benefit must be compared with a defined control. ([[posts/intention-is-all-you-need]], [[concepts/intention-as-necessary-condition]])
- The software-factory tutorial keeps tests and workflows out of the repair step's write scope, so a repair cannot change the tests that flagged it. The post describes this as scope, and the enforcement is not shown. ([[posts/software-factory-with-github-actions]], [[concepts/evidence-bound-repair]])
- The agent-autonomy post says to verify the result against the owning service's state, not the agent's report. Its τ-bench reference grades the final state and the authorization path together, because a final state can look right after a skipped confirmation. ([[posts/how-much-autonomy-should-an-ai-agent-have]], [[sources/yao-tau-bench-2025]])

## Tensions and open questions

> Maintainer note: The fresh-context result comes from controlled Python benchmarks (HumanEval+, MBPP, BigCodeBench) with researcher-selected faulty implementations. The post says its effect sizes should not be generalized to every repository.

> Maintainer note: The post says independence is relative. Another agent may share the implementation model's biases, and the post does not say when independent checking is required rather than optional. Compare [[concepts/maker-checker-verifier]].

> Maintainer note: The test-writing study measured test volume in a lightweight agent environment, not in a production harness. The post says it does not show that tests are useless.

> Maintainer note: The 3D printing post does not use the term "oracle." Reading a physical print as an independent check on a setting is this wiki's synthesis, not the post's claim.

> Maintainer note: The cost post's pilot ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]) keeps hidden tests in a separate checkout or runner, outside the implementation environment. That is the same independence rule, applied to comparing tools. The post does not cite the oracle studies on this page.

## Related

- [[concepts/mutation-testing]]
- [[concepts/proportional-verification]]
- [[concepts/maker-checker-verifier]]
- [[concepts/executable-controls]]
- [[concepts/loop-failure-modes]]
- [[posts/how-to-build-a-reliable-coding-agent-harness]]
- [[posts/ai-agent-3d-printing-creality-k2]]
- [[concepts/agent-skills]]
- [[concepts/canonical-owner]]
- [[posts/turning-unknown-duplication-into-solid-architecture]]
- [[posts/intention-is-all-you-need]]
- [[concepts/intention-as-necessary-condition]]
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]. Applies the same independence rule to a buyer's pilot of coding tools.
- [[posts/software-factory-with-github-actions]]. Its CI and QA steps run the repository's own tests against a proposal, and its repair scope excludes those tests.
- [[concepts/evidence-bound-repair]]. The repair step that consumes this evidence.
- [[posts/how-much-autonomy-should-an-ai-agent-have]]. Grades delegated work against the system of record and the authorization path, not the agent's report.

