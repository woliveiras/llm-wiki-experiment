A software factory is a repeatable, controlled path from a work request to a verified change, with coding agents doing the judgment steps inside boundaries a workflow enforces.

## Definition

"A repeatable path from a work request to a verified change." The workflow defines what starts the work, who can authorize it, where it runs, which checks must pass, and what evidence reaches a maintainer; coding agents handle the parts that need judgment about a specific issue or diff. ([[posts/software-factory-with-github-actions]])

## What the blog says

- A factory is not an agent: a prompt that edits a repository becomes a factory only when the surrounding system defines inputs, permissions, verification, and human control. ([[posts/software-factory-with-github-actions]])
- A factory is not CI with an agent attached: CI answers whether a change passes repository checks, while a factory adds triage, proposal, review, targeted repair, documentation, and incident escalation. ([[posts/software-factory-with-github-actions]])
- Trust comes from the split of authority: the agent inspects and proposes, the workflow decides what it may see, read, write, and publish, GitHub records the chain, and the maintainer owns the merge. See [[concepts/control-and-execution-planes]]. ([[posts/software-factory-with-github-actions]])
- Roles do not share one generic prompt; each gets a purpose-built prompt and a narrower contract (Issue to Code, CI, Code Review, QA, Repair PR, Documentation, Incident Response). See [[concepts/maker-checker-verifier]]. ([[posts/software-factory-with-github-actions]])
- A repair role that cannot edit tests or workflows keeps a repair attempt from rewriting the evidence that triggered it. See [[concepts/independent-test-oracle]]. ([[posts/software-factory-with-github-actions]])
- The unit of adoption is one bounded workflow, not a complete software-development lifecycle; expand one adjacent stage at a time, and only after the factory shows which decisions it automates, which failures it detects, and which evidence needs a maintainer. See [[concepts/progressive-rollout]]. ([[posts/software-factory-with-github-actions]])
- Measure whether a proposed change needs less human rework, "not simply whether the model produces code quickly." See [[concepts/loop-metrics]]. ([[posts/software-factory-with-github-actions]])

## Tensions and open questions

> Maintainer note: the post's factory is close to the hype check's [[concepts/agentic-workflow]] (a mostly known path with agent steps) plus one bounded feedback loop (single-attempt repair). The post does not use "workflow" or "loop" in that technical sense; the mapping is mine.

> Maintainer note: the post cites four external articles on software factories (Warp, SonarSource, two by Addy Osmani) but does not summarize how their definitions compare with its own. The wiki records only the post's definition.

> Maintainer note: the post calls the system auditable and reproducible, but Code Review findings "depend on the model," so the review step itself is not reproducible run to run. The post acknowledges this for repair; it is not framed as a tension.

## Related

- [[concepts/control-and-execution-planes]]
- [[concepts/agentic-workflow]]
- [[concepts/maker-checker-verifier]]
- [[concepts/independent-test-oracle]]
- [[concepts/least-privilege-credentials]]
- [[concepts/progressive-rollout]]
- [[concepts/loop-stop-conditions]]
- [[concepts/agent-harness]]
- [[tools/github-actions]]
- [[tools/codex]]
- [[tools/weft]]
- [[sources/warp-coding-agents-to-software-factory]]
- [[sources/kapur-agentic-software-factory]]
- [[sources/osmani-factory-model]]
- [[sources/osmani-software-factories-light-and-dark]]
- [[sources/lloyd-cloud-software-factory-code-review]]
- [[posts/software-factory-with-github-actions]]
