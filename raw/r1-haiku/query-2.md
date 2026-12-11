# r1-haiku query-2

- Model: `claude-haiku-5-5`
- Started (UTC): 2026-12-10T09:20:33.336Z
- Last message (UTC): 2026-12-10T09:21:02.911Z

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

The wiki has no post on test suites, CI, or unattended coding runs. The order below is my synthesis from the sandboxing and autonomy posts, not a recommendation any post makes. I read only wiki pages and did not check any raw post.

1. **Write a delegation contract first.** Set the scope (this repo, this test command), allowed actions (run tests, no writes outside the workspace), and stop conditions (time and tool-call budgets, stopping with a stated reason). ([[posts/how-much-autonomy-should-an-ai-agent-have]], [[concepts/delegation-contract]])
2. **Run tests inside a process boundary.** A sandbox attaches to the launched command and its descendants where the backend keeps the policy. The wiki's example is `pnpm test`, whose child processes normally inherit the restrictions. Behavior varies by backend, and a profile does not limit reads. ([[posts/how-codex-sandboxes-local-commands]], [[concepts/execution-boundary-scope]]). The Codex mechanics are product-specific and time-sensitive.
3. **Limit what the run can reach.** Give it a copy of the project in a fresh directory or disposable VM, with no shared home directory, no personal accounts, and no unneeded network route. Read-only mounts stop writes, not reads. ([[posts/running-a-bot-without-access-to-personal-files]], [[concepts/resource-exposure]])
4. **Remove ambient credentials.** Use a read-scoped token or none, no write-scoped tokens, and no signed-in browser profile. Unattended recurring work needs run limits and spending caps. ([[concepts/ambient-account-access]])
5. **Guard against carried-over effects.** A sandboxed install script can change `node_modules`, and a later unsandboxed step can read that change. Ignored files can hide it from `git diff`. ([[concepts/execution-boundary-scope]])
6. **Treat repo and test output as untrusted input.** Content an agent reads can change its next action. Control outbound routes if the run can both read data and send it. ([[concepts/indirect-prompt-injection]])
7. **Grade results against the system of record.** Use the runner's exit status and report, not the agent's summary, and count runs it stopped. ([[concepts/verified-outcome-measurement]])
8. **Decide escalation last.** The wiki's only comparison (Chen et al., as summarized in the wiki) shows the same 64.6% uncorrected-failure rate for approval on every action and for risk-based escalation. No evidence favors one, so stop conditions carry most of the unattended control. ([[concepts/risk-based-escalation]])

> Maintainer note: Steps 1 to 8 are my ordering. The blog never connects these ideas to test suites.

> Maintainer note: The 64.6% figure comes from the wiki pages, not from the Chen source, which I did not open.

**(2) Files opened, in order**

1. `llm-wiki/AGENTS.md` (schema)
2. `llm-wiki/index.md` (wiki)
3. `llm-wiki/wiki/posts/how-much-autonomy-should-an-ai-agent-have.md` (wiki)
4. `llm-wiki/wiki/posts/how-codex-sandboxes-local-commands.md` (wiki)
5. `llm-wiki/wiki/posts/running-a-bot-without-access-to-personal-files.md` (wiki)
6. `llm-wiki/wiki/concepts/delegation-contract.md` (wiki)
7. `llm-wiki/wiki/concepts/execution-boundary-scope.md` (wiki)
8. `llm-wiki/wiki/concepts/ambient-account-access.md` (wiki)
9. `llm-wiki/wiki/concepts/verified-outcome-measurement.md` (wiki)
10. `llm-wiki/wiki/concepts/indirect-prompt-injection.md` (wiki)
11. `llm-wiki/wiki/concepts/resource-exposure.md` (wiki)
12. `llm-wiki/wiki/concepts/risk-based-escalation.md` (wiki)

Raw posts opened: none. Ten earlier read attempts used paths without the `wiki/` prefix and failed; nothing was opened from them.

**(3) log.md entry (to append)**

```text
## [2026-12-10] query | Setting up an unattended agent run for a project's test suite
- created: none
- updated: none
- notes: The wiki has no post on test suites, CI, or unattended coding runs. The eight-step setup order in the answer is my synthesis from the sandboxing and autonomy pages, not a source recommendation. The Codex sandbox claims are product-specific and time-sensitive (Codex CLI 0.171.0 context). The 64.6% figure is taken from the wiki pages, not verified against the Chen et al. source. Possible new page, not filed: concepts/unattended-run-setup, if you want the synthesis kept.
```
````
