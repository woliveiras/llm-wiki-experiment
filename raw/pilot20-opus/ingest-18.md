# pilot20-opus ingest-18

- Model: `claude-opus-5-5`
- Started (UTC): 2026-12-10T10:48:13.057Z
- Last message (UTC): 2026-12-10T10:51:53.037Z

## Prompt

````text
You are the maintainer of an LLM wiki at <RUNS>/pilot20-opus/llm-wiki. Read <RUNS>/pilot20-opus/llm-wiki/AGENTS.md first and follow it exactly. You have no memory of previous sessions; the wiki itself is your memory.

Operation: ingest ONE source, the blog post <RUNS>/pilot20-opus/src/content/blog/running-a-bot-without-access-to-personal-files.mdx. Use today's date 2026-12-10 in the log.

Rules: write only inside llm-wiki/. Do not run git. Do not fetch the web. Do not modify the post.

When finished, reply with: pages created (paths), pages updated (paths), anything you found ambiguous or hard to decide, and any schema change you would propose. Keep the report under 250 words.
````

## Final report

````text
I ingested the post into the wiki. All work stayed inside llm-wiki/. I added a `## [2026-12-10] ingest` entry to log.md and placed the new entries in index.md, sorted. A check found no broken wiki links, and index.md lists all 407 pages.

**Created (wiki/):**
- posts/running-a-bot-without-access-to-personal-files
- concepts/model-provider-data-flow
- tools/openbot, tools/lima
- sources/owasp-llm06-excessive-agency, owasp-llm01-prompt-injection, openbot-project-policies-readme, openbot-advisory-ghsa-x95w-7q8q-gwx5, lima-v2-3-docs, openbot-deployment-docs

**Updated (wiki/):**
- concepts/virtual-machine-boundary, boundary-collapse, least-privilege-credentials, prompt-injection, approval-policy, isolation-boundaries, container-boundary, process-sandbox
- tools/opencode, claude-code, codex, cursor
- sources/owasp-top-10-llm (related links only)
- posts/how-process-sandboxes-containers-and-microvms-isolate-code (the post links to it in the body, so the back-link is real), plus coding-agent-execution-boundaries, how-codex-sandboxes-local-commands, hype-check-on-loop-engineering (links I added myself)

**Ambiguous or hard to decide:**
- All six references appear only under References, and several list 3–4 URLs on one line. I made one source page per line, so which claim each source supports is my inference. An earlier ingest split sources one page per URL.
- The body says "OpenBot published an advisory," but the reference credits the user Sniezka1927.
- The installer is pinned to v0.81.0 but downloads the current release, so the expected status output may go out of date.
- I folded indirect prompt injection and browser-session authority into existing pages rather than creating new ones. OpenClaw, Nightly Labs, and Ubuntu got no pages.
- I chose the name for concepts/model-provider-data-flow; the post doesn't use that term.

**Schema proposals:**
- Settle whether a reference line that bundles several URLs gets one source page or one page per URL.
- Add an organization/vendor page type.
````
