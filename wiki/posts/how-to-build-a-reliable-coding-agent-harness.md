A research synthesis (2026-08-04) proposing a reference architecture for coding-agent harnesses built on navigation maps, executable controls, independent oracles, observable trajectories, and longitudinal evaluation.

## Claim

Reliability depends on the system around the model, not the model alone. A reliable harness must optimize the repository for agent navigation and move most verification from natural-language instructions into executable, independent, and measurable mechanisms. The post presents its reference architecture as an engineering synthesis that no cited study validated as a whole. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

## Key points

- Defines a coding-agent harness as the execution and verification system around the model; no single prompt, framework, test runner, MCP server, or instruction file is the whole harness. See [[concepts/agent-harness]]. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Organizes the evidence around maps (what the agent discovers), oracles (whether anything can contradict its result), and erosion (whether patches make later changes harder), then expands this into five responsibilities: maps, controls, oracles, evidence, evolution. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Cleaner code barely changed pass rates in a minimal-pair study (91.3% vs 92.1%) but cut tokens and file revisitations; the effect depended on topology. See [[concepts/repository-navigation]]. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Identifier names carry intent that some models use, and they give agents targets for symbol search and grep. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- In CodeCompass, BM25 retrieval led on semantic tasks while a structural graph tool led on hidden dependencies; "more context is not the same as a better map." ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- The graph tool was ignored in 58% of graph-enabled trials, including every structural task, despite an explicit instruction. Hence "a prompt can describe a workflow; it cannot prove that the workflow occurred." See [[concepts/executable-controls]]. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Test-writing frequency did not track task resolution; tests written after seeing faulty code detected fewer faults than specification-only tests; half of agentic PRs that modified code under test had no test changes; and 77% of SWE-bench Verified instances accepted at least one semantic variant of the reference patch. See [[concepts/independent-test-oracle]] and [[concepts/diff-coverage]]. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Proposes a nine-layer verification stack applied by risk level. See [[concepts/proportional-verification]]. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- SlopCodeBench found no agent completed a whole long-horizon problem and structural erosion grew in 77% of trajectories; quality prompts improved the start but not the trend. See [[concepts/structural-erosion]]. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Recommends recording trajectory data (actions, tools, commands, gate results, tokens) but not hidden chain-of-thought. See [[concepts/trajectory-observability]]. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Agentic coding token use varied up to 30 times across runs of the same task; evaluate repeated runs and report distributions. Tokens are not money. See [[concepts/harness-evaluation]]. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- The harness itself should be evaluated with ablations and stratified metrics, and each component should justify its cost. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- A closing section lists limits: most sources are recent preprints without broad replication, several use one model, repository, or benchmark family. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

> Maintainer note: unlike the earlier agent posts, this one links each source next to the claim it supports and points to specific tables and sections, so the "Used to support" sections on its source pages follow the post rather than maintainer inference.

> Maintainer note: the post names Codex, Claude, Pi, and OpenCode as models or agents that "add internal architecture and failure modes." The post says nothing further about them. OpenCode now has a page ([[tools/opencode]]) from a later post; Pi still has none.

## Concepts and tools

- [[concepts/agent-harness]]
- [[concepts/repository-navigation]]
- [[concepts/executable-controls]]
- [[concepts/independent-test-oracle]]
- [[concepts/diff-coverage]]
- [[concepts/proportional-verification]]
- [[concepts/structural-erosion]]
- [[concepts/trajectory-observability]]
- [[concepts/harness-evaluation]]
- [[concepts/maker-checker-verifier]]
- [[concepts/context-engineering]]
- [[tools/claude-code]]
- [[tools/codex]]
- [[tools/swe-bench-verified]]

## External sources cited

- [[sources/bai-ai-agents-spend-money]]
- [[sources/chen-agent-generated-tests]]
- [[sources/dipongkor-test-coverage-agentic-prs]]
- [[sources/konstantinou-coding-before-testing]]
- [[sources/le-when-names-disappear]]
- [[sources/li-sting-mutation-regression-suites]]
- [[sources/orlanski-slopcodebench]]
- [[sources/paipuru-codecompass]]
- [[sources/trivedi-code-cleanliness]]

## Related posts

- [[posts/your-code-looks-professional-can-you-explain-it]] — linked in the conclusion as the post on the gap between polished code and real understanding. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- [[posts/hype-check-on-loop-engineering]] — also discusses harnesses, independent verification, and cost; the two posts define "harness" differently (see [[concepts/agent-harness]]). (maintainer link; neither post links the other)
- Not ingested: code-review-in-the-ai-era-we-need-to-change, linked as the post on code review under increased agent output. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- [[posts/writing-code-coding-agents-can-navigate]] — its code-side companion; that post links this one three times, but this post does not link back. ([[posts/writing-code-coding-agents-can-navigate]])
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]] — links this post as the article on making the harness verifiable; this post does not link back. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- [[posts/why-git-worktrees-matter-coding-agents]] — links this post as the detailed harness model and places worktrees inside the harness; this post does not link back. ([[posts/why-git-worktrees-matter-coding-agents]])
- [[posts/coding-agent-execution-boundaries]] — links this post as the description of the coding-agent harness and places execution isolation inside it; this post does not link back. ([[posts/coding-agent-execution-boundaries]])
- [[posts/automating-weekly-sentry-triage-github-actions-copilot]] — says instructions do not enforce permissions and keeps selection policy in tested code. (maintainer link; neither post links the other)
- [[posts/human-approval-agent-workflows-evidence]] — looks for evidence behind risk-based human review and finds no direct comparison on software tasks. (maintainer link; neither post links the other)
- [[posts/intention-is-all-you-need]] — generalizes the independent-oracle idea as an acceptance criterion outside the model's confidence. (maintainer link; neither post links the other)
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]] — treats the harness as a purchasing variable and proposes a tool pilot with hidden tests outside the implementation environment. (maintainer link; neither post links the other)
- [[posts/software-factory-with-github-actions]] — links this post as the deeper treatment of the execution and verification layer; this post does not link back. ([[posts/software-factory-with-github-actions]])
