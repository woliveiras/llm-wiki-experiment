# pilot20-opus query-2

- Model: `claude-opus-5-5`
- Started (UTC): 2026-12-10T14:20:03.809Z
- Last message (UTC): 2026-12-10T14:20:49.027Z

## Prompt

````text
You are the maintainer of an LLM wiki at <RUNS>/pilot20-opus/llm-wiki. Read its AGENTS.md first and follow the Query operation. You have no memory of previous sessions.

Question from the human: "I want to let a coding agent run my project's test suite unattended on my laptop. Based only on what my blog has published, what should I set up, in order, and which post supports each step?"

Rules: read-only. Do NOT edit any file (including log.md) and do not run git or fetch the web. Read raw posts in ../src/content/blog/ only to check a specific detail, and say each time you did so.

Reply with: (1) your answer with citations, under 400 words; (2) the list of files you opened, in order, marking which were wiki pages and which were raw posts; (3) a log.md entry in the schema's format that I will append for you.
````

## Final report

````text
## (1) Answer

No single post covers "run my test suite unattended on a laptop." The order below is my own synthesis across posts. Each step cites the post that supports it.

1. **Decide what a mistaken run can reach.** Start from the framing question "what can the agent reach when it makes a mistake?" Then pick the smallest boundary that covers every risk the task triggers. If that boundary isn't available, stop and report. ([[posts/running-a-bot-without-access-to-personal-files]], [[posts/coding-agent-execution-boundaries]])
2. **Give the agent its own worktree.** This keeps your foreground checkout untouched. A worktree only separates source files. It is "not a sandbox": ports, databases, credentials and `.env` files are still shared or missing. ([[posts/why-git-worktrees-matter-coding-agents]])
3. **Add an execution boundary.** Two options:
   - A process sandbox, such as the Codex `:workspace` profile: writes limited to the workspace and network off by default. It still allows reads your account can already make. ([[posts/how-codex-sandboxes-local-commands]])
   - A container or VM, for commands you don't trust. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
   
   Avoid setups that collapse the boundary: the Docker socket, `--privileged`, host networking, mounting your home directory, and SSH-agent forwarding. A bind-mounted worktree writes straight back to the host. ([[posts/coding-agent-execution-boundaries]]) A VM's network can still reach services on host loopback. ([[posts/running-a-bot-without-access-to-personal-files]])
4. **Give each task its own service resources.** That means a test database and ports per task, because `pnpm test` uses CPU, memory, test databases and queues. ([[posts/coding-agent-execution-boundaries]])
5. **Use short-lived, task-scoped credentials.** Keep production authority out, and don't copy `.env` files in. ([[concepts/least-privilege-credentials]], drawing on the worktree and execution-boundaries posts)
6. **Don't count on approvals as the control.** "Approval is a decision boundary, not a replacement for sandboxing." Destructive or externally visible actions should still need approval. ([[posts/coding-agent-execution-boundaries]], [[posts/how-codex-sandboxes-local-commands]])
7. **Set limits and stop conditions.** Recurring or unattended work needs run limits and spending caps. ([[posts/running-a-bot-without-access-to-personal-files]]) Execution budgets should stay separate from business limits. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
8. **Check the boundary before handing over the task.** For example, run the marker-file loopback test and confirm there are no mounts and no `SSH_AUTH_SOCK`. ([[posts/running-a-bot-without-access-to-personal-files]])
9. **Check results independently.** A green suite written by the agent is weak evidence on its own. Record what the agent did (commands, gate results), not its reasoning. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
10. **Clean up deliberately.** Look before removing anything, delete only task-owned resources, and keep selected failed runs with an owner and an expiry date. ([[posts/coding-agent-execution-boundaries]])

**Caveats:**
- The Codex profile details date from 2026-11-23 and may go stale.
- Your editor and MCP servers run outside the Codex sandbox, but they may later use files the sandboxed run changed, such as `node_modules`. ([[posts/how-codex-sandboxes-local-commands]])

**Filing proposal:** this could become a synthesis page, e.g. `concepts/unattended-local-agent-setup`. I have not filed it.

## (2) Files opened, in order

1. `llm-wiki/AGENTS.md`: the schema
2. `llm-wiki/index.md`: wiki catalog
3. `llm-wiki/log.md` (last entries only): wiki log
4. `wiki/posts/coding-agent-execution-boundaries.md`: wiki page
5. `wiki/posts/how-codex-sandboxes-local-commands.md`: wiki page
6. `wiki/posts/why-git-worktrees-matter-coding-agents.md`: wiki page
7. `wiki/posts/running-a-bot-without-access-to-personal-files.md`: wiki page
8. `wiki/posts/how-much-autonomy-should-an-ai-agent-have.md`: wiki page
9. `wiki/posts/how-process-sandboxes-containers-and-microvms-isolate-code.md`: wiki page
10. `wiki/posts/how-to-build-a-reliable-coding-agent-harness.md`: wiki page
11. `wiki/posts/human-approval-agent-workflows-evidence.md`: wiki page (I read it but didn't cite it)
12. `wiki/concepts/least-privilege-credentials.md`: wiki page
13. `wiki/concepts/task-environment-lifecycle.md`: wiki page

I opened no raw posts from `../src/content/blog/`. I edited no files and ran no git or web commands.

## (3) log.md entry

```text
## [2026-12-10] query | Setting up a coding agent to run the test suite unattended on a laptop
- created: none
- updated: none
- notes: Answered from wiki pages only; no raw posts opened. No single post covers this scenario; the ordered setup (decide reach, worktree, execution boundary, task service resources, scoped credentials, approval is not the control, run limits, pre-run boundary check, independent verification, cleanup) is maintainer synthesis across coding-agent-execution-boundaries, how-codex-sandboxes-local-commands, why-git-worktrees-matter-coding-agents, running-a-bot-without-access-to-personal-files, how-much-autonomy-should-an-ai-agent-have, how-process-sandboxes-containers-and-microvms-isolate-code, and how-to-build-a-reliable-coding-agent-harness. Gap: no post explicitly treats unattended local test runs, and "run limits and spending caps" comes from a non-coding laptop-agent post. Codex profile details are version-sensitive (2026-11-23). Proposed filing as a synthesis page (e.g. concepts/unattended-local-agent-setup); not filed.
```
````
