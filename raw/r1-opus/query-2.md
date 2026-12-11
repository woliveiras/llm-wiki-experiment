# r1-opus query-2

- Model: `claude-opus-5-5`
- Started (UTC): 2026-12-10T08:54:26.302Z
- Last message (UTC): 2026-12-10T08:55:00.610Z

## Prompt

````text
You are the maintainer of an LLM wiki at <BLOG>/llm-wiki. Read its AGENTS.md first and follow the Query operation. You have no memory of previous sessions.

Question from the human: "I want to let a coding agent run my project's test suite unattended on my laptop. Based only on what my blog has published, what should I set up, in order, and which post supports each step?"

Rules: read-only. Do NOT edit any file (including log.md) and do not run git or fetch the web. Read raw posts in ../src/content/blog/ only to check a specific detail, and say each time you did so.

Reply with: (1) your answer with citations, under 400 words; (2) the list of files you opened, in order, marking which were wiki pages and which were raw posts; (3) a log.md entry in the schema's format that I will append for you.
````

## Final report

````text
**(1) Answer**

No published post covers running a test suite unattended from start to finish. The steps below are my ordering of what the posts say. Codex is the only agent covered in detail.

1. **List what the suite touches before choosing a tool.** That means the SDK, the checkout, fixtures, the package registry, credentials, and local services. For each one, decide whether it is allowed, mounted, copied, or denied. A mounted checkout lets a test rewrite host files. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]], [[concepts/shared-host-resources]])
2. **Pick where the boundary goes.** The options are a host process sandbox, a container, gVisor, or a VM. Each changes what `127.0.0.1` means. A container has its own loopback. A VM guest can still reach host loopback services unless you turn that route off. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]], [[posts/running-a-bot-without-access-to-personal-files]])
3. **Write a narrow permission profile.** Start from `:workspace`, which allows workspace writes, protects `.git`, and has network off. Add one rule per resource, for example report writes, the SDK cache, or the local database. Don't grant broad host access. `:workspace` limits writes, not reads, so deny credentials explicitly. Network is a separate decision. ([[posts/how-codex-sandboxes-local-commands]], [[concepts/permission-profile]])
4. **Don't count on approvals while you're away.** An approval policy is not a sandbox, and the profile is what enforces the limits. One post proposes stopping the run on a scope change, a request for more permission, or access to data outside the task. It says these criteria are not validated. ([[posts/how-codex-sandboxes-local-commands]], [[posts/human-approval-agent-workflows-evidence]])
5. **Keep signed-in sessions, broad tokens, and real data out of reach.** Remember that whatever the agent reads goes to the model provider. ([[posts/running-a-bot-without-access-to-personal-files]])
6. **Watch what sits outside the boundary.** That includes editors, dev servers, and `stdio` MCP servers. Changes inside the sandbox can carry over too: a sandboxed install can change `node_modules`, and your editor later runs it unsandboxed. ([[posts/how-codex-sandboxes-local-commands]], [[concepts/execution-boundary]])
7. **Set limits and stop conditions.** Recurring work needs run limits and spending caps. Stopping a run, revoking a permission, and undoing an effect are three separate operations. ([[posts/running-a-bot-without-access-to-personal-files]], [[posts/how-much-autonomy-should-an-ai-agent-have]])
8. **Check the result yourself and clean up.** Don't trust the agent's report alone. Revoke keys and grants as well as deleting the environment. ([[posts/running-a-bot-without-access-to-personal-files]], [[posts/how-much-autonomy-should-an-ai-agent-have]])

Gaps:
- `coding-agent-execution-boundaries` (worktree setup) is linked by another post but not in the wiki, so step 1 may be incomplete.
- Nothing covers Claude Code's or Cursor's sandboxing.

I suggest saving this as a synthesis page. I have not created it.

**(2) Files opened, in order**
1. `llm-wiki/AGENTS.md` (schema)
2. `llm-wiki/index.md` (index)
3. `llm-wiki/log.md` (log, last 30 lines)
4. wiki: `wiki/posts/how-codex-sandboxes-local-commands.md`
5. wiki: `wiki/posts/running-a-bot-without-access-to-personal-files.md`
6. wiki: `wiki/posts/how-process-sandboxes-containers-and-microvms-isolate-code.md`
7. wiki: `wiki/posts/how-much-autonomy-should-an-ai-agent-have.md`
8. wiki: `wiki/posts/human-approval-agent-workflows-evidence.md`
9. wiki: `wiki/concepts/execution-boundary.md`
10. wiki: `wiki/concepts/shared-host-resources.md`
11. wiki: `wiki/concepts/permission-profile.md`
12. wiki: `wiki/concepts/approval-policy.md`
13. wiki: `wiki/concepts/task-scoped-access.md`
14. raw post: `src/content/blog/how-codex-sandboxes-local-commands.mdx`. I grepped it, not a full read, to confirm the test-suite example (reports, SDK cache, local database) and that network is a separate decision. Both match the wiki.

No files were edited.

**(3) log.md entry**

```text
## [2026-12-10] query | Setting up a coding agent to run a test suite unattended on a laptop
- created: none
- updated: none
- notes: Answered from 5 post pages and 5 concept pages; checked one raw post (how-codex-sandboxes-local-commands.mdx, test-suite example and network wording), which matched the wiki. No single post covers unattended test runs; ordering is synthesis. Gaps: coding-agent-execution-boundaries (worktree setup) is not ingested; no post covers Claude Code or Cursor sandboxing. Escalation criteria cited are explicitly unvalidated in the source post. Candidate synthesis page proposed, not filed.
```
````
