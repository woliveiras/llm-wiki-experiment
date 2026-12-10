Maker, checker, and verifier are three roles in an agent loop: one changes the system, one judges it against the spec, and one runs objective checks.

## Definition

- Maker: changes the system by writing code, docs, configuration, or a migration.
- Checker: reviews the maker's output against the spec, conventions, and scope.
- Verifier: runs objective checks such as tests, type checks, linters, scanners, or benchmarks.

All three are defined as roles, not as specific agents. ([[posts/hype-check-on-loop-engineering]])

## What the blog says

- The maker should be optimized for productive implementation, not final judgment. ([[posts/hype-check-on-loop-engineering]])
- The checker looks for missed acceptance criteria, scope expansion, risky patterns, and unnecessary complexity. ([[posts/hype-check-on-loop-engineering]])
- The verifier is where ambiguity should turn into evidence. ([[posts/hype-check-on-loop-engineering]])
- Strong loops run deterministic checks first and judgment checks second. ([[posts/hype-check-on-loop-engineering]])
- The maker should not grade its own work. Self-review before handoff is allowed, but the loop should not rely only on the same agent's confidence. ([[posts/hype-check-on-loop-engineering]])
- Agents are good at producing plausible explanations for incomplete work, so independent checking matters. ([[posts/hype-check-on-loop-engineering]])
- In the failing-test example, the verifier runs the targeted test, then the related file, then the wider package tests. The checker compares the diff to the original failure. ([[posts/hype-check-on-loop-engineering]])
- The verifier's evidence should not come only from the implementation's own context. The implementation agent can see public criteria and tests, but should not control everything that judges it. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- The weekly Sentry pipeline has Copilot as the maker, CI as a verifier, and human review before merge. The post says CI and human review keep the same authority they had before the pipeline. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- The software-factory tutorial separates Issue to Code (maker), CI (verifier), Code Review and QA (checkers that report on the same commit), and a repair step (a second maker limited by its evidence). The maintainer merges. ([[posts/software-factory-with-github-actions]])

## Tensions and open questions

> Maintainer note: The post says a checker may be "another agent with a different prompt" and also a human. It does not say when independent checking is required versus optional.

> Maintainer note: The reliable-harness post says independence is relative. Another agent may share the implementation model's biases, which weakens the checker role when both are the same model family. Its evidence is about tests, not reviewers. See [[concepts/independent-oracle]].
> Maintainer note: The Sentry post places a human approval before the maker runs. That approval is a selection gate, not a checker of finished work. Mapping it onto this three-role model is this wiki's synthesis, not the post's claim. See [[concepts/human-authorization-gate]].

> Maintainer note: The factory post's role mapping is this wiki's synthesis. The post names the roles by task, not by maker, checker, or verifier. All of its roles appear to run on one model family, which the harness post's independence caveat applies to. The factory post does not discuss that. See [[posts/software-factory-with-github-actions]].

## Related

- [[concepts/subagents]]
- [[concepts/loop-failure-modes]]
- [[concepts/loop-engineering]]
- [[concepts/independent-oracle]]
- [[concepts/proportional-verification]]
- [[posts/hype-check-on-loop-engineering]]
- [[posts/how-to-build-a-reliable-coding-agent-harness]]
- [[posts/automating-weekly-sentry-triage-github-actions-copilot]]
- [[concepts/execution-authority-accountability]]
- [[posts/human-approval-agent-workflows-evidence]]
- [[posts/software-factory-with-github-actions]]
- [[concepts/software-factory]]
