# pilot20-opus ingest-19

- Model: `claude-opus-5-5`
- Started (UTC): 2026-12-10T10:52:13.098Z
- Last message (UTC): 2026-12-10T10:55:21.038Z

## Prompt

````text
You are the maintainer of an LLM wiki at <RUNS>/pilot20-opus/llm-wiki. Read <RUNS>/pilot20-opus/llm-wiki/AGENTS.md first and follow it exactly. You have no memory of previous sessions; the wiki itself is your memory.

Operation: ingest ONE source, the blog post <RUNS>/pilot20-opus/src/content/blog/software-factory-with-github-actions.mdx. Use today's date 2026-12-10 in the log.

Rules: write only inside llm-wiki/. Do not run git. Do not fetch the web. Do not modify the post.

When finished, reply with: pages created (paths), pages updated (paths), anything you found ambiguous or hard to decide, and any schema change you would propose. Keep the report under 250 words.
````

## Final report

````text
I ingested software-factory-with-github-actions.mdx. All links resolve and every page is in index.md. I only touched files inside llm-wiki/ and did not use git or the web.

**Created** (all under llm-wiki/wiki/):
- posts/software-factory-with-github-actions.md
- concepts/software-factory.md
- tools/weft.md
- sources/: github-software-factory-repository, github-software-factory-recorded-runs, openai-codex-github-action, warp-coding-agents-to-software-factory, kapur-agentic-software-factory, osmani-factory-model, osmani-software-factories-light-and-dark, lloyd-cloud-software-factory-code-review (all .md)

**Updated:**
- tools/github-actions, tools/codex
- concepts/: control-and-execution-planes, agentic-workflow, maker-checker-verifier, independent-test-oracle, least-privilege-credentials, loop-stop-conditions, approval-policy, executable-controls, progressive-rollout, loop-metrics, execution-authority-accountability
- sources/osmani-loop-engineering
- posts/: how-to-build-a-reliable-coding-agent-harness and human-approval-agent-workflows-evidence (real back-links); automating-weekly-sentry-triage-github-actions-copilot, hype-check-on-loop-engineering, coding-agent-execution-boundaries (links I added)
- index.md, log.md

**Ambiguous / hard to decide:**
- I merged five recorded PR/issue references into one source page because they come from the same repo on the same day. Earlier ingests sometimes split one page per URL.
- The four outside "software factory" articles (Warp, SonarSource, two by Osmani) back no claim in the body. The wiki can't compare their definitions with the post's.
- I inferred that the template's completion filter was built by the factory itself. The post doesn't say so.
- The Weft tool page has almost no content.
- This post and the Sentry post resolve the `GITHUB_TOKEN` trigger caveat differently (a GitHub App versus a manual handoff). This post also doesn't mention pinning actions to commit SHAs. I flagged both on tools/github-actions.

**Schema proposals:**
- Write a rule for grouping several reference lines from one repo or vendor into one source page versus one page per URL. Ingests currently differ.
- Add a "first-party artifact" marker for sources owned by the post's author, which aren't independent evidence.
````
