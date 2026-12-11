# pilot20-opus ingest-08

- Model: `claude-opus-5-5`
- Started (UTC): 2026-12-10T10:05:28.320Z
- Last message (UTC): 2026-12-10T10:11:42.297Z

## Prompt

````text
You are the maintainer of an LLM wiki at <RUNS>/pilot20-opus/llm-wiki. Read <RUNS>/pilot20-opus/llm-wiki/AGENTS.md first and follow it exactly. You have no memory of previous sessions; the wiki itself is your memory.

Operation: ingest ONE source, the blog post <RUNS>/pilot20-opus/src/content/blog/coding-agent-execution-boundaries.mdx. Use today's date 2026-12-10 in the log.

Rules: write only inside llm-wiki/. Do not run git. Do not fetch the web. Do not modify the post.

When finished, reply with: pages created (paths), pages updated (paths), anything you found ambiguous or hard to decide, and any schema change you would propose. Keep the report under 250 words.
````

## Final report

````text
I ingested "Designing Execution Boundaries for Coding Agents". All files are under <RUNS>/pilot20-opus/llm-wiki/. A link check found no broken links, and index.md now lists all 246 pages.

**Created** (paths under wiki/):
- posts/coding-agent-execution-boundaries
- concepts/: approval-policy, boundary-collapse, container-boundary, coordination-vs-containment, task-environment-lifecycle, task-specific-service-resources
- tools/: docker, docker-compose, dev-containers, firecracker, pnpm
- sources/: 53 new pages, one per new reference

**Updated:**
- concepts/: isolation-boundaries, worktree-isolation, process-sandbox, least-privilege-credentials, parallel-agents, agent-harness, executable-controls
- tools/: codex, claude-code, cursor, github-copilot, git
- sources/: git-worktree-docs, git-glossary, github-copilot-cloud-agent, openai-codex-sandbox, openai-codex-cloud-environments
- posts/: the four related posts (cross-links, plus a date note on the worktree post)
- index.md and log.md

**Ambiguous or hard to decide:**
- **Unlinked references:** the post has 58 references but links only 15 of them next to a claim. The other 43 source mappings are my guesses from the topic headings, and each page says so.
- **Codex doc URLs:** the post links two Codex docs on learn.chatgpt.com. Earlier posts linked developers.openai.com. I merged them into the existing source pages without confirming they are the same document.
- **Dates:** this post checked the docs on August 15, 2026, but the earlier worktree post says it checked on August 16. That makes the worktree post's date look like a typo.
- **Cursor cloud agent:** the worktree post says it runs in a "remote Ubuntu machine"; this post says a "Firecracker microVM".
- **Page names:** I chose the concept names myself, and grouping 53 source pages by hand was costly.

**Proposed schema changes:**
- Allow a grouped source page (for example "Docker docs") when a post cites many pages from the same vendor's docs.
- Add a `## Related` section to source pages, replacing the informal "Related wiki pages" list.
- Allow a short "Status" line on post pages, recording things like a sequel relationship or a documentation check date.
````
