A post arguing that a reliable coding-agent harness must make the repository easier for agents to navigate and move verification out of prompts into executable, independent, and measurable checks.

## Claim

A coding agent can find the right files, pass the build, and still leave a wrong or hard-to-extend patch, so reliability depends on the system around the model. The post argues that a reliable harness must optimize the repository for agent navigation and move most verification from natural-language instructions into executable, independent, and measurable mechanisms. It presents the resulting reference architecture as an engineering synthesis that no cited study tested as a whole. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

## Key points

- A coding-agent harness is the execution and verification system around the model. It prepares the repository, builds context, provides navigation, manages permissions and workflow, runs checks, collects evidence, retries failures, and decides completion. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Three ideas carry the argument: maps (what the agent discovers), oracles (whether something can contradict its result), and erosion (whether successive patches make the system harder to extend). ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Cleaner code changed the route more than the outcome. Pass rate moved from 92.1% on messier code to 91.3% on cleaner code, while file revisitations fell 33.8%. ([[concepts/agent-navigation]], [[sources/trivedi-code-cleanliness-2026]])
- Instructions are not controls. CodeCompass agents invoked the graph tool in 37 of 88 graph-enabled trials, and a prompt cannot prove a workflow step happened. ([[concepts/executable-controls]], [[sources/paipuru-codecompass-2026]])
- Test-writing volume is not a correctness signal. Claude Opus 4.5 wrote tests in 83.0% of SWE-bench Verified tasks and resolved 74.4%; GPT-5.2 wrote tests in 0.6% and resolved 71.8%. ([[concepts/independent-oracle]], [[sources/chen-agent-generated-tests-2026]])
- Tests written after seeing the implementation can inherit its mistake. Specification-only tests caught about 25% of selected faulty implementations, versus about 14% for tests written after the faulty code. ([[concepts/independent-oracle]], [[sources/konstantinou-coding-before-testing-2026]])
- Coverage shows what was not exercised, not whether the expectations are right. Of 1,664 instrumented Python PRs, 64.8% executed none of the changed lines. ([[concepts/independent-oracle]], [[sources/dipongkor-agentic-pr-coverage-2026]])
- A green suite can accept semantic mistakes. At least one semantic variant survived in 385 of 500 SWE-bench Verified instances (77.0%). ([[concepts/mutation-testing]], [[sources/li-regression-suite-mutation-2026]])
- Verification depth should follow risk. A documentation fix, an auth change, a schema migration, and a public API change do not need the same gates. ([[concepts/proportional-verification]])
- A patch must be judged by what it makes easier or harder next. In SlopCodeBench, the best strict pass rate was 14.8% of 196 sequential checkpoints, and structural erosion rose in 77% of trajectories. ([[concepts/longitudinal-erosion]], [[sources/orlanski-slopcodebench-2026]])
- A single run misrepresents cost. Runs on the same task differed by up to 30 times in the token study, and more tokens did not reliably improve accuracy. ([[concepts/run-variance]], [[sources/bai-token-consumption-agentic-coding-2026]])
- The trajectory needs to be observable. The final diff does not show which files were read, which tools were skipped, or which gates were bypassed. ([[concepts/trajectory-telemetry]])
- Each harness layer should earn its cost through ablation, starting from a baseline model with standard repository tools and adding one control at a time. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

## Concepts and tools

- [[concepts/harness-engineering]]
- [[concepts/agent-navigation]]
- [[concepts/executable-controls]]
- [[concepts/independent-oracle]]
- [[concepts/mutation-testing]]
- [[concepts/proportional-verification]]
- [[concepts/trajectory-telemetry]]
- [[concepts/longitudinal-erosion]]
- [[concepts/run-variance]]
- [[concepts/maker-checker-verifier]] (the post's oracle independence extends the checker role)
- [[concepts/loop-failure-modes]] (verification theater and the instruction-versus-control gap)
- [[tools/claude-code]] (named as the environment for two cited studies)
- [[tools/openhands]] (named for the token-consumption study)
- [[tools/mini-swe-agent]] (named for the agent-generated-tests study)
- [[tools/sonarqube]] (named as the source of clean-code proxies)

## External sources cited

- [[sources/bai-token-consumption-agentic-coding-2026]]
- [[sources/chen-agent-generated-tests-2026]]
- [[sources/dipongkor-agentic-pr-coverage-2026]]
- [[sources/konstantinou-coding-before-testing-2026]]
- [[sources/le-when-names-disappear-2025]]
- [[sources/li-regression-suite-mutation-2026]]
- [[sources/orlanski-slopcodebench-2026]]
- [[sources/paipuru-codecompass-2026]]
- [[sources/trivedi-code-cleanliness-2026]]

## Related posts

- [[posts/hype-check-on-loop-engineering]]. Both treat the environment around the agent as the control system. The hype check focuses on loop design and six loop metrics; this post focuses on navigation and verification evidence.
- [[posts/writing-code-coding-agents-can-navigate]]. The companion article on writing navigable code. This post covers the harness around the model; that one covers the code the agent navigates. Both cite the same cleanliness, identifier, CodeCompass, and SlopCodeBench evidence.
- [[posts/your-code-looks-professional-can-you-explain-it]]. This post links to it for the gap between polished code and real understanding.
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]. The platform view: who operates each harness layer, and why the control plane often comes first. This post covers the verification evidence inside that harness.
- The post links to `/posts/code-review-in-the-ai-era-we-need-to-change/`, which is not in the wiki and was not ingested.
- [[posts/turning-unknown-duplication-into-solid-architecture]]. A maintainer-side account of a duplication report, with per-group decisions and the tests that decided which copy was correct. It is not a harness study, and it does not measure agent behavior.
- [[posts/coding-agent-execution-boundaries]]. Expands the harness's execution layer: which boundary a task needs, and when the agent should stop rather than run on a weaker one.

> Maintainer note: The reference architecture, the routine, significant, and critical tiers, and the proposed evaluation metrics are the post's own synthesis. The post says no cited study evaluated them.

> Maintainer note: The body calls arXiv:2604.01518 "the STING preprint." The reference list gives the title as _Are Benchmark Tests Strong Enough? Mutation-Guided Diagnosis and Augmentation of Regression Suites_ by Li et al. This wiki uses the reference title and records STING as the post's name for the method.

> Maintainer note: The token-consumption study is described two ways. The abstract summary is "roughly 1,000 times" more tokens than code reasoning and chat; the body reports about 3,500 times for a single-round reasoning task and 1,200 times for a multi-round coding chat. Both are recorded as the post states them.

> Maintainer note: The post names Codex, Claude, Pi, and OpenCode in one sentence and makes no claim about them. No tool pages were created for Codex, Pi, or OpenCode.

> Maintainer note: The post's own caveats are kept. Most cited studies are arXiv preprints, the cleanliness study used one model in one harness, and CodeCompass used one small FastAPI application.

> Maintainer note: The figures in this wiki are the post's figures as stated. They were not checked against the arXiv records, because the operation did not fetch the web.
- [[posts/why-git-worktrees-matter-coding-agents]]. Places the worktree inside the harness as one environment step in a task's lifecycle. This post's evidence is about navigation and verification; the worktree post adds the source-state layer.
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]. Also asks for cost reported alongside correctness, applied in a buyer's pilot. It does not cite the harness studies.
- [[posts/software-factory-with-github-actions]]. Applies the harness's executable-controls and independent-verification ideas to a GitHub Issues and Actions workflow.

