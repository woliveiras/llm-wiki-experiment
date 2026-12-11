# pilot20-opus ingest-15

- Model: `claude-opus-5-5`
- Started (UTC): 2026-12-10T10:33:13.545Z
- Last message (UTC): 2026-12-10T10:36:23.564Z

## Prompt

````text
You are the maintainer of an LLM wiki at <RUNS>/pilot20-opus/llm-wiki. Read <RUNS>/pilot20-opus/llm-wiki/AGENTS.md first and follow it exactly. You have no memory of previous sessions; the wiki itself is your memory.

Operation: ingest ONE source, the blog post <RUNS>/pilot20-opus/src/content/blog/how-codex-sandboxes-local-commands.mdx. Use today's date 2026-12-10 in the log.

Rules: write only inside llm-wiki/. Do not run git. Do not fetch the web. Do not modify the post.

When finished, reply with: pages created (paths), pages updated (paths), anything you found ambiguous or hard to decide, and any schema change you would propose. Keep the report under 250 words.
````

## Final report

````text
I ingested the post "How Codex Sandboxes Local Commands." All links resolve, I ran no git commands, and I wrote nothing outside llm-wiki/.

**Pages created (all under llm-wiki/wiki/):**
- posts/how-codex-sandboxes-local-commands.md
- concepts/permission-profile.md, concepts/process-boundary-inheritance.md
- tools/bubblewrap.md, seatbelt.md, microsoft-execution-container.md, gvisor.md, model-context-protocol.md
- sources/bolin-inside-the-codex-sandbox.md, openai-codex-permissions.md, codex-cli-release-0-171-0.md

**Pages updated (under llm-wiki/wiki/ unless noted):**
- concepts/process-sandbox, approval-policy, container-boundary, isolation-boundaries, boundary-collapse, least-privilege-credentials, agent-harness
- tools/codex, pnpm, git, sentry
- sources/openai-agent-approvals-security
- posts/coding-agent-execution-boundaries, hype-check-on-loop-engineering, human-approval-agent-workflows-evidence
- llm-wiki/index.md and llm-wiki/log.md

**Hard to decide:**
- The post links no reference next to a claim; all four appear only under References. Every source mapping is my guess, and the 0.171.0 release notes match no claim I could find.
- The post says approval "does not weaken or strengthen the OS sandbox," but also that it "can broaden the available action for a session." I flagged this for a human look.
- The post's only links go to how-process-sandboxes-containers-and-microvms-isolate-code (five times), which is not ingested. So every related-post link is mine.
- MCP shows up across several posts but had no page. I made it a tool page holding only this post's claims. gVisor is a single passing mention and arguably not worth a page. Its "Sentry" component is unrelated to tools/sentry.
- I chose the name process-boundary-inheritance; "permission profile" is Codex's own term.

**Proposed schema change:**
- Add a "protocol or standard" page type for things like MCP and OCI that are neither tools nor concepts.
- Require a "Linked inline? yes/no" field on source pages.
````
