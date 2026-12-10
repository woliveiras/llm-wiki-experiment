A tutorial that builds a GitHub Issues and Actions software factory around a Go todo API, then exercises issue-to-draft, review, repair, documentation, and incident triage.

## Claim

A software factory is the workflow around a coding agent, not the agent itself. The workflow defines what starts the work, who authorizes it, which checks run, what evidence reaches a maintainer, and the maintainer keeps the merge decision. The post argues that GitHub Issues, Actions, branches, and pull requests can carry this chain in a small, observable example. ([[posts/software-factory-with-github-actions]])

## Key points

- A factory is defined by its inputs, permissions, verification, and human control. A prompt that edits a repository does not become a factory until those are defined. ([[posts/software-factory-with-github-actions]])
- CI answers whether a change passes the repository checks. The factory adds triage, proposal, review, repair, documentation, and incident escalation around that answer. ([[posts/software-factory-with-github-actions]])
- The example names seven roles: Issue to Code, CI, Code Review, QA, Repair PR, Documentation, and Incident Response. Each has its own prompt and a narrower contract. ([[posts/software-factory-with-github-actions]])
- Issue to Code returns structured file contents. A separate verify job checks the returned paths and runs the tests in a network-disabled container before anything is published. ([[posts/software-factory-with-github-actions]])
- Repair may edit Go implementation files, but tests and workflows stay outside its scope, so a repair does not rewrite the evidence that triggered it. ([[posts/software-factory-with-github-actions]])
- A maintainer with write access starts Issue to Code by applying `agent-ready` to an issue. Applying `agent-repair` to a factory PR opts that PR into one repair attempt. ([[posts/software-factory-with-github-actions]])
- Repair runs only on evidence tied to the current commit: a failed Go check, or a review finding on a commit whose CI has passed. ([[posts/software-factory-with-github-actions]])
- Documentation starts only after application files reach the default branch. Its output is a draft that a maintainer reviews before merging. ([[posts/software-factory-with-github-actions]])
- A failed laboratory smoke test opens an incident issue. After a rerun, the post expects the same issue to remain the only one for that failed run. ([[posts/software-factory-with-github-actions]])
- The post says PRs opened with the built-in `GITHUB_TOKEN` can leave their runs waiting for approval, so it uses a GitHub App identity for factory writes. The post does not verify this here. ([[posts/software-factory-with-github-actions]])
- In the recorded completion-filter run, the candidate Go checks passed, and the full CI caught a duplicate import in a factory fixture. The post uses this to justify waiting for both checks. ([[posts/software-factory-with-github-actions]])
- The post calls the example "intentionally small." It does not claim that the system builds arbitrary products without supervision. ([[posts/software-factory-with-github-actions]])

## Concepts and tools

- [[concepts/software-factory]]
- [[concepts/human-authorization-gate]]
- [[concepts/maker-checker-verifier]]
- [[concepts/executable-controls]]
- [[concepts/evidence-bound-repair]]
- [[concepts/independent-oracle]]
- [[concepts/stop-conditions]]
- [[concepts/safe-execution]]
- [[concepts/idempotent-task-creation]]
- [[concepts/execution-authority-accountability]]
- [[tools/github-actions]]
- [[tools/codex]]
- [[tools/github-software-factory]]

## External sources cited

Example repository and recorded runs:
- [[sources/github-software-factory-repository]]
- [[sources/github-software-factory-pr-3-completion-filter]]
- [[sources/github-software-factory-pr-4-api-docs]]
- [[sources/github-software-factory-issue-2-smoke-incident]]
- [[sources/github-software-factory-pr-8-review-repair]]
- [[sources/github-software-factory-pr-9-check-repair]]

Tool documentation:
- [[sources/openai-codex-github-action]]

Listed in References only. The body does not link them:
- [[sources/warp-coding-agents-to-software-factory]]
- [[sources/sonarsource-agentic-software-factory]]
- [[sources/osmani-factory-model-2026]]
- [[sources/osmani-software-factories-light-dark-2026]]
- [[sources/warp-cloud-software-factory-self-improving-review]]

## Related posts

- [[posts/how-to-build-a-reliable-coding-agent-harness]]. The body links it for the execution and verification layer. The harness post's case for executable controls and independent checks applies directly to the factory's verify job.
- [[posts/human-approval-agent-workflows-evidence]]. The body links it for deciding what to inspect before approving. It also separates a start gate from a per-action gate, a distinction this factory relies on.
- [[posts/automating-weekly-sentry-triage-github-actions-copilot]]. Also uses GitHub Actions with a label-based human gate before an agent starts. The Sentry post puts the gate on the start of work; this post also puts a gate on repair and on merge.
- [[posts/coding-agent-execution-boundaries]]. Explains why a sandbox and an approval prompt are different controls, which bears on the read-only agent step and the network-disabled verify job.

> Maintainer note: The factory's start gate (`agent-ready`), repair opt-in (`agent-repair`), and merge are this wiki's mapping onto three gates. The post does not describe them that way.

> Maintainer note: Role names map onto maker, checker, and verifier roles as this wiki's synthesis. The post itself does not use those terms.

> Maintainer note: The post says the workflow checks write access for whoever applies `agent-ready`. It does not discuss required-reviewer environments, which the Sentry post recommends for the same kind of gate. Not verified in the workflow code, since the code is not in the source.

> Maintainer note: All roles appear to run on Codex, per "Codex runs the role prompts." The maker and checker roles therefore share one model family. The harness post says shared biases weaken independence. The factory post does not address this.

> Maintainer note: The repair exercise seeds one regression per draft by hand. It shows the path works once. It does not measure how often repair succeeds on unseeded failures.

> Maintainer note: The post says repairs cannot change tests or workflows. It does not say whether a workflow path check enforces this or whether only the prompt asks for it. Not determined.

> Maintainer note: The post does not say what happens when `agent-repair` is applied again after its one attempt is used. Not determined.

> Maintainer note: The post names both "create or reuse" for incident issues and "only one issue" for a failed smoke run. It does not describe how the workflow finds an existing issue. Not determined.

> Maintainer note: The post's references credit the recorded runs inconsistently. Three entries name William Oliveira as author, and the entries for issues #6 and #7 name "GitHub Software Factory." The wiki records each as listed.

> Maintainer note: The post names no measured outcome for rework, cost, or time saved. Its conclusion proposes measuring rework, and it reports none.

> Maintainer note: The body links the Codex and developer docs at different hostnames across the wiki (learn.chatgpt.com here, developers.openai.com elsewhere). The wiki does not know whether they are the same document.

> Maintainer note: Frontmatter pubDate is 2026-11-30, published true. Not changed.
