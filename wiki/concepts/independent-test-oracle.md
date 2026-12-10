An independent test oracle is a check whose information did not originate from the implementation it judges, so it can reject a plausible wrong patch.

## Definition

The post's oracle requirement: "the test suite must contain information that did not originate from the implementation it is judging." The question is whether tests and evaluators can disagree with the implementation. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

## What the blog says

- "The agent wrote tests" says nothing about whether those tests can reject a plausible incorrect implementation. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- On SWE-bench Verified with mini-SWE-agent, test-writing rate did not track resolution: Claude Opus 4.5 wrote tests in 83.0% of tasks and resolved 74.4%; GPT-5.2 wrote tests in 0.6% and resolved 71.8%. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Agent-written tests often acted as probes: prints outnumbered assertions across all five models in the content analysis. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Encouraging GPT-5.2 to write tests left its resolved rate unchanged while raising tokens; discouraging Kimi from writing tests cut input tokens 49.0% and lowered resolution 2.6 points. The post says this does not show tests are useless. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Specification-only tests detected about 25% of selected faulty implementations vs about 14% for tests written after seeing the faulty code. Line coverage of 95% to 99% coexisted with very different fault detection. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Generating tests in a fresh interaction before code improved fault detection 7.9% to 17.7% over the agentic workflow; Chain-of-Thought and similar techniques did not remove the gap. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- STING found at least one surviving semantic variant of the reference patch in 77.0% of SWE-bench Verified instances. The post stresses this does not mean 77% of accepted patches were wrong. Augmented suites lowered ten repair agents' resolved rates by 4.2 to 9.0 points. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Practical consequences: define acceptance criteria before implementation, build part of the oracle in a fresh context, keep held-out scenarios, and protect independent tests from the implementation agent. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- The implementation agent can see public criteria and tests but "should not control everything that judges it." ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- An independent evaluator agent may share the implementation model's biases, so independence is relative. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- A navigability reviewer agent may share the implementation agent's blind spots, so it is not an independent oracle by default; it is useful because it asks a different question and demands concrete locations. ([[posts/writing-code-coding-agents-can-navigate]])
- In a deduplication setting, the clone-review post wrote the expected behavior as a test before choosing which copy became canonical; it failed against the package that looked like the owner, which had fallen behind the web version. Its process calls this a discriminating test. ([[posts/turning-unknown-duplication-into-solid-architecture]])

- Outside coding, the intention essay generalizes the point: the acceptance criterion must exist outside the model's confidence, such as reproduction and triage for Firefox bugs, an automated evaluator for FunSearch, a control group for a clinical trial, and human selection in creative work. ([[posts/intention-is-all-you-need]])
- The buying guide's pilot defines acceptance outside the implementation environment, with hidden tests in a separate checkout or runner. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- In the software factory, Repair PR can edit Go implementation files but not the existing tests or workflows, so a repair cannot rewrite the evidence that triggered it. ([[posts/software-factory-with-github-actions]])
- Outside coding, the autonomy post verifies agent results against the system of record, not the agent's report, and grades the authorization path as well as the outcome (τ-bench). See [[tools/tau-bench]]. ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## Tensions and open questions

- The code-before-test study used controlled Python benchmarks with researcher-selected faults; the post says its effect sizes should not be generalized. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Mutation score is a diagnostic signal, not proof of production correctness; a surviving variant may not be a severe defect. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

> Maintainer note: this extends a point in [[posts/your-code-looks-professional-can-you-explain-it]] (the same agent writing code and tests can repeat wrong assumptions) and the "verification theater" failure mode in [[concepts/loop-failure-modes]]. This post is the first in the wiki to back the point with cited measurements.

> Maintainer note: [[posts/intention-is-all-you-need]] never says "oracle"; linking its "acceptance criterion outside the model's confidence" here is my synthesis. Its version is broader (creative work has "less mechanical criteria" decided by a person), so it is not an independence requirement in the harness post's strict sense.

## Related

- [[concepts/maker-checker-verifier]]
- [[concepts/diff-coverage]]
- [[concepts/proportional-verification]]
- [[concepts/loop-failure-modes]]
- [[tools/swe-bench-verified]]
- [[sources/chen-agent-generated-tests]]
- [[sources/konstantinou-coding-before-testing]]
- [[sources/li-sting-mutation-regression-suites]]
- [[posts/writing-code-coding-agents-can-navigate]]
- [[concepts/canonical-owner]]
- [[posts/turning-unknown-duplication-into-solid-architecture]]
- [[concepts/intention-in-ai-work]]
- [[tools/funsearch]]
- [[posts/intention-is-all-you-need]]
- [[concepts/cost-per-accepted-task]]
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]
- [[concepts/software-factory]]
- [[posts/software-factory-with-github-actions]]
- [[tools/tau-bench]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
