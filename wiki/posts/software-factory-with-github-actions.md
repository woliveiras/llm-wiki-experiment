A tutorial (2026-11-30) that builds a small agentic software factory from GitHub Issues, Actions, a GitHub App, and Codex, and runs one Go API change from labeled issue to maintainer merge.

## Claim

A software factory is a controlled system around a coding agent: a traceable work item enters, the agent gets bounded repository context, the output is applied and verified in a separate job, and a human decides which evidence is enough to merge or escalate. It is neither "an agent" nor "a CI pipeline with an agent attached." The boundaries "do not make the system autonomous"; they make human judgment explicit and the result reproducible. ([[posts/software-factory-with-github-actions]])

## Key points

- Framed as a cheap stand-in until Weft, the author's open-source, vendor-neutral agentic software factory, exists. See [[tools/weft]]. ([[posts/software-factory-with-github-actions]])
- Definition: a repeatable path from a work request to a verified change, where the workflow defines the trigger, who authorizes, where it runs, which checks must pass, and what evidence reaches a maintainer. See [[concepts/software-factory]]. ([[posts/software-factory-with-github-actions]])
- CI answers whether a change passes repository checks; a factory adds triage, proposal, review, targeted repair, documentation, and incident escalation around that answer. ([[posts/software-factory-with-github-actions]])
- Seven roles, each with its own prompt and narrower contract: Issue to Code, CI, Code Review, QA, Repair PR, Documentation, and Incident Response. Prompts live in `factory/prompts/` in the template repository. ([[posts/software-factory-with-github-actions]])
- GitHub is the control plane: Issues hold acceptance criteria, labels authorize work and opt into repair, Actions starts roles and publishes evidence, branches isolate proposals, pull requests collect the merge decision, and a GitHub App supplies a write identity distinct from the maintainer. See [[concepts/control-and-execution-planes]]. ([[posts/software-factory-with-github-actions]])
- Issue to Code starts when `FACTORY_ENABLED` is `true` and a user with write access applies `agent-ready`; a reusable `agent.yml` selects the role prompt. ([[posts/software-factory-with-github-actions]])
- The Codex GitHub Action runs `codex exec` with `sandbox: read-only`, a prompt file, and an output schema, and writes structured file contents as an artifact. The agent does not write to the repository directly. See [[tools/codex]]. ([[posts/software-factory-with-github-actions]])
- A separate `verify` job validates returned paths and tests application changes in a network-disabled container; only the publish job obtains the App token. See [[concepts/least-privilege-credentials]]. ([[posts/software-factory-with-github-actions]])
- PRs opened with the built-in `GITHUB_TOKEN` can leave PR-triggered workflows waiting for approval, so the App's installation token is used to open and update factory PRs. The App gets Contents and Pull requests read/write and Issues read-only, with its webhook disabled. See [[tools/github-actions]]. ([[posts/software-factory-with-github-actions]])
- Review and QA run independently on the draft and comment against the same commit; QA can attach a `qa-patch` artifact with a proposed extra test. Review and QA are skipped unless the PR author matches `FACTORY_BOT_LOGIN` and the branch is in the same repository. ([[posts/software-factory-with-github-actions]])
- In the recorded completion-filter run, candidate Go checks passed but full PR CI caught a duplicate import in a factory fixture, which is why the tutorial waits for both. ([[posts/software-factory-with-github-actions]])
- The worked example adds `limit` (1 to 100, JSON `400` otherwise) to `GET /todos`, with the completion filter applied before the limit, which gives QA a case where order of operations matters. ([[posts/software-factory-with-github-actions]])
- Documentation starts only after application files merge to the default branch and opens a separate draft for `docs/api.md`. ([[posts/software-factory-with-github-actions]])
- Repair is opt-in through `agent-repair`, triggers only on a failed Go check or an actionable review finding on a commit whose CI passed, requires the evidence to match the current commit, and is limited to one automatic attempt per PR. Repair can edit Go implementation files but not tests or workflows, so it cannot rewrite "the evidence that triggered it." See [[concepts/independent-test-oracle]] and [[concepts/loop-stop-conditions]]. ([[posts/software-factory-with-github-actions]])
- In the recorded repair tests, `TestLifecycle` failed on HTTP `201` in the CI case and Code Review flagged the wrong JSON value in the review case; both repairs touched only the health handler and CI passed on both new commits. Review findings depend on the model, and a missed finding falls back to the maintainer. ([[posts/software-factory-with-github-actions]])
- A manually dispatched "Laboratory smoke" workflow with failure injection returns a simulated `503`; Incident Response opens one issue per failed smoke run, and a rerun reuses it rather than duplicating it. A real incident needs acceptance criteria before it goes to Issue to Code. ([[posts/software-factory-with-github-actions]])
- Adoption advice: start with one bounded workflow (clear trigger, observable definition of done, scoped permissions, enough verification to reject an invalid change), measure whether it reduces human rework rather than how fast the model produces code, and expand one adjacent stage at a time. See [[concepts/progressive-rollout]] and [[concepts/loop-metrics]]. ([[posts/software-factory-with-github-actions]])
- The maintainer remains accountable for the merge; GitHub records issue, branch, commits, checks, and PR as one auditable chain. See [[concepts/execution-authority-accountability]]. ([[posts/software-factory-with-github-actions]])

> Maintainer note: the template "already supports filtering by completion," and the recorded "Implement issue #1" PR is described as the completion-filter run, so that feature appears to have been produced by the factory itself. The post does not say so explicitly.

> Maintainer note: "factory" is used for a single-repository setup here; the cited Warp, SonarSource, and Osmani articles may use the term more broadly. Their content is not summarized in the post, so the wiki cannot compare definitions.

## Concepts and tools

- [[concepts/software-factory]]
- [[concepts/control-and-execution-planes]]
- [[concepts/agentic-workflow]]
- [[concepts/maker-checker-verifier]]
- [[concepts/independent-test-oracle]]
- [[concepts/least-privilege-credentials]]
- [[concepts/approval-policy]]
- [[concepts/executable-controls]]
- [[concepts/loop-stop-conditions]]
- [[concepts/loop-metrics]]
- [[concepts/progressive-rollout]]
- [[concepts/execution-authority-accountability]]
- [[tools/github-actions]]
- [[tools/codex]]
- [[tools/weft]]

## External sources cited

- [[sources/github-software-factory-repository]]
- [[sources/github-software-factory-recorded-runs]]
- [[sources/openai-codex-github-action]]
- [[sources/warp-coding-agents-to-software-factory]]
- [[sources/kapur-agentic-software-factory]]
- [[sources/osmani-factory-model]]
- [[sources/osmani-software-factories-light-and-dark]]
- [[sources/lloyd-cloud-software-factory-code-review]]

> Maintainer note: the template repository and the six role prompts are linked inline; every other reference appears only under `## References`. The recorded PRs and runs back the "recorded run" paragraphs by topic; the four external articles map to no specific claim.

## Related posts

- [[posts/how-to-build-a-reliable-coding-agent-harness]] — linked as the article that goes deeper into the execution and verification layer. ([[posts/software-factory-with-github-actions]])
- [[posts/human-approval-agent-workflows-evidence]] — linked as the article on deciding what to inspect before approving an agent's change. ([[posts/software-factory-with-github-actions]])
- [[posts/automating-weekly-sentry-triage-github-actions-copilot]] — an earlier GitHub Actions design with label-based authorization, a draft PR, and the same `GITHUB_TOKEN` trigger caveat; there the agent handoff stays a manual assignment, here the label starts the agent directly. (maintainer link; neither post links the other)
- [[posts/hype-check-on-loop-engineering]] — maker, checker, and verifier roles and stop conditions map onto this post's Issue to Code, Review/QA, CI, and one-attempt repair. (maintainer link; neither post links the other)
- [[posts/coding-agent-execution-boundaries]] — treats credentials as authority separate from isolation, as this post does by giving only the publish job the App token. (maintainer link; neither post links the other)
- [[posts/how-much-autonomy-should-an-ai-agent-have]] — a later guide on bounding agent decisions inside enforced authority. (maintainer link; neither post links the other)
