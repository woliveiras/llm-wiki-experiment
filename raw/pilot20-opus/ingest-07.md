# pilot20-opus ingest-07

- Model: `claude-opus-5-5`
- Started (UTC): 2026-12-10T10:00:20.357Z
- Last message (UTC): 2026-12-10T10:03:46.392Z

## Prompt

````text
You are the maintainer of an LLM wiki at <RUNS>/pilot20-opus/llm-wiki. Read <RUNS>/pilot20-opus/llm-wiki/AGENTS.md first and follow it exactly. You have no memory of previous sessions; the wiki itself is your memory.

Operation: ingest ONE source, the blog post <RUNS>/pilot20-opus/src/content/blog/why-git-worktrees-matter-coding-agents.mdx. Use today's date 2026-12-10 in the log.

Rules: write only inside llm-wiki/. Do not run git. Do not fetch the web. Do not modify the post.

When finished, reply with: pages created (paths), pages updated (paths), anything you found ambiguous or hard to decide, and any schema change you would propose. Keep the report under 250 words.
````

## Final report

````text
I ingested the worktrees post. There are no broken links, and the index lists all 181 pages. Everything I wrote is inside `llm-wiki/`.

**Created** (paths relative to `llm-wiki/wiki/`):
- `posts/why-git-worktrees-matter-coding-agents.md`
- `concepts/isolation-boundaries.md`, `concepts/parallel-agents.md`
- `tools/git.md`, `tools/cursor.md`
- 19 source pages, one per reference: git-2-5-release-notes, git-2-23-release-notes, git-worktree-docs, git-clone-docs, git-glossary, git-repository-layout-docs, git-rev-news-edition-5, haggerty-git-2-5-worktrees, openai-codex-git-worktrees, openai-codex-cloud-environments, claude-code-cli-reference, claude-code-run-agents-in-parallel, claude-code-desktop, cursor-3-changelog, cursor-background-agents, github-copilot-app-agent-sessions, github-copilot-cloud-agent, yang-swe-agent, geng-asynchronous-swe-agents

**Updated:**
- concepts: worktree-isolation, process-sandbox, agent-harness, least-privilege-credentials, virtual-environment, repository-navigation
- tools: codex, claude-code, github-copilot
- Related posts sections of the four earlier agent posts
- `index.md` and `log.md`

**Ambiguous or hard to decide:**
- The post's pubDate is 2026-08-14, but it says the tool docs were checked "on August 16, 2026."
- It conflicts with the hype check. The hype check calls worktrees a "safety boundary" and treats a branch and a worktree as alternatives. This post separates the two and says a worktree is "not a security sandbox." I kept both views and added a maintainer note.
- Two references (Claude Code desktop, Git repository layout) appear only in the References list, so I inferred what they support.
- I made one `tools/git` page instead of a separate git-worktree page.
- I gave no page to SWE-agent as a tool or to the agent-computer interface idea.

**Proposed schema changes:**
- Add a `## Related` section to source pages. Pages currently put a "Related wiki pages" list inside "Used to support".
- Define a convention for product-doc claims tied to a "checked on" date.
- Consider a "not-ingested linked posts" tracker. code-review-in-the-ai-era-we-need-to-change is now linked by four posts.
````
