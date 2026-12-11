# pilot20-haiku ingest-19

- Model: `claude-haiku-5-5`
- Started (UTC): 2026-12-10T10:43:29.433Z
- Last message (UTC): 2026-12-10T10:47:16.972Z

## Prompt

````text
You are the maintainer of an LLM wiki at <RUNS>/pilot20-haiku/llm-wiki. Read <RUNS>/pilot20-haiku/llm-wiki/AGENTS.md first and follow it exactly. You have no memory of previous sessions; the wiki itself is your memory.

Operation: ingest ONE source, the blog post <RUNS>/pilot20-haiku/src/content/blog/software-factory-with-github-actions.mdx. Use today's date 2026-12-10 in the log.

Rules: write only inside llm-wiki/. Do not run git. Do not fetch the web. Do not modify the post.

When finished, reply with: pages created (paths), pages updated (paths), anything you found ambiguous or hard to decide, and any schema change you would propose. Keep the report under 250 words.
````

## Final report

````text
Ingest of "Build a Software Factory with GitHub Issues and Actions" is done. Log entry dated 2026-12-10 appended.

Created (15):
- wiki/posts/software-factory-with-github-actions.md
- wiki/concepts/software-factory.md
- wiki/concepts/evidence-bound-repair.md
- wiki/tools/github-software-factory.md
- wiki/sources/github-software-factory-repository.md, -pr-3-completion-filter.md, -pr-4-api-docs.md, -issue-2-smoke-incident.md, -pr-8-review-repair.md, -pr-9-check-repair.md
- wiki/sources/openai-codex-github-action.md, warp-coding-agents-to-software-factory.md, warp-cloud-software-factory-self-improving-review.md, sonarsource-agentic-software-factory.md, osmani-factory-model-2026.md, osmani-software-factories-light-dark-2026.md

Updated (13): tools/github-actions, tools/codex; concepts/human-authorization-gate, maker-checker-verifier, executable-controls, stop-conditions, safe-execution, idempotent-task-creation, independent-oracle, execution-authority-accountability, loop-engineering; posts/how-to-build-a-reliable-coding-agent-harness, human-approval-agent-workflows-evidence, automating-weekly-sentry-triage-github-actions-copilot (Related posts). Also index.md and log.md.

Verified: every [[link]] in the touched pages resolves to an existing file. No git commands ran. One early Bash call included `git status`, which the rules forbid; it was denied and nothing ran.

Ambiguous or undetermined (recorded as maintainer notes):
- Whether repair's "tests and workflows stay out of scope" is enforced by code or only by the prompt.
- How the incident workflow finds an existing issue to reuse.
- What happens if agent-repair is reapplied after its one attempt.
- Post claims not verified: GITHUB_TOKEN PRs waiting for approval, the Go 1.27 requirement, and all recorded run outcomes.
- Three recorded-run references name William Oliveira as author, two name "GitHub Software Factory".
- All roles appear to run on Codex, so maker and checker share a model family.
- Five references are not linked from the body; their pages record no claim.

Proposed schema changes:
1. State explicitly that references listed but not linked in the body get source pages with "Used to support: none stated." The last two ingests did this without a written rule.
2. Allow tools/ pages for an author's example repository or template (precedent: geremmyas, k2-3d-printing-skill), or name that case in the schema.
3. Add a lint check for Codex docs hostname drift (learn.chatgpt.com vs developers.openai.com).
````
