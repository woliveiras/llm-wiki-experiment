Post (2026-11-28) that isolates an agent for one CSV task in a Lima VM on Apple silicon, checks the routes back to the host, and runs OpenBot inside it.

## Claim

A VM or container does not make an agent safe by itself; isolation works only when the file system, network routes, browser sessions, credentials, and model provider all match the task. For one CSV reconciliation, the smallest useful boundary is a copy of the file in a disposable guest with no shared host directories, no personal account, and no unnecessary network route ([[posts/running-a-bot-without-access-to-personal-files]]).

## Key points

- Metadata: title "Running a Bot on Your Computer Without Giving It Access to Personal Files", published 2026-11-28, tags ai-agents, security, privacy, self-hosting ([[posts/running-a-bot-without-access-to-personal-files]]).
- Running example: summarize `expenses.csv`, which sits in `Downloads` next to a bank statement and a tax return ([[posts/running-a-bot-without-access-to-personal-files]]).
- Guiding question: what can the agent reach when it makes a mistake? The post says this applies beyond OpenBot, naming OpenClaw, Claude Code, Codex, and Cursor ([[posts/running-a-bot-without-access-to-personal-files]]).
- Threats are organized by the boundary crossed: files, browser sessions, model context, and network access ([[posts/running-a-bot-without-access-to-personal-files]]).
- Read-only mounts prevent modification but not reading the wrong file; give the bot one copy in a fresh directory ([[posts/running-a-bot-without-access-to-personal-files]]).
- A signed-in browser profile or a broad API token lets a mistaken action act as the user; account permissions still apply inside a VM ([[posts/running-a-bot-without-access-to-personal-files]]).
- Indirect prompt injection is more serious when data access and transmission access coexist ([[posts/running-a-bot-without-access-to-personal-files]]).
- A correct answer can still disclose input to a cloud model provider; the experiment uses made-up expenses ([[posts/running-a-bot-without-access-to-personal-files]]).
- A guest with an empty disk can still reach host loopback services through the virtualization network ([[posts/running-a-bot-without-access-to-personal-files]]).
- Compares separate OS user, process sandbox, container, and VM or microVM for this task in a table ([[posts/running-a-bot-without-access-to-personal-files]]).
- Tutorial: Lima with `vz`, `--plain`, and four `--set` options; a loopback probe from the guest; OpenBot installed as a service user; a fixture CSV; a dedicated test account; a free model through OpenCode ([[posts/running-a-bot-without-access-to-personal-files]]).
- Expected answer: 20.00 transport, 8.00 food, 28.00 overall; check output against the fixture before trusting it ([[posts/running-a-bot-without-access-to-personal-files]]).
- Cleanup covers sign-out and revoking provider grants or keys, not just deleting the VM; deletion cannot undo data already sent out ([[posts/running-a-bot-without-access-to-personal-files]]).
- If sending mail is needed, the approval should show the recipient and attachment, not a vague task summary ([[posts/running-a-bot-without-access-to-personal-files]]).
- Conclusion: give the smallest permission set, for the shortest time, and review what can cross the boundary first ([[posts/running-a-bot-without-access-to-personal-files]]).

> Maintainer note: The post says the `--set` option "disables four routes from the guest to the host", but two of them act in the host-to-guest direction (copying SSH public keys in, propagating proxy variables in). The wording is the post's; the direction is my reading.

> Maintainer note: The e-commerce prompt injection example is presented as a hypothetical scenario, not as an observed incident.

## Concepts and tools

- [[concepts/task-scoped-access]]
- [[concepts/authenticated-session]]
- [[concepts/prompt-injection]]
- [[concepts/model-provider-data-exposure]]
- [[concepts/shared-host-resources]]
- [[concepts/virtual-machine-isolation]]
- [[concepts/process-sandbox]]
- [[concepts/linux-container]]
- [[concepts/per-action-approval]]
- [[tools/openbot]]
- [[tools/lima]]
- [[tools/opencode]]
- [[tools/claude-code]]
- [[tools/codex]]
- [[tools/cursor]]

## External sources cited

- [[sources/owasp-2025-llm06-excessive-agency]]
- [[sources/owasp-2025-llm01-prompt-injection]]
- [[sources/nightly-labs-openbot-policies-v0-81-0]]
- [[sources/openbot-advisory-ghsa-x95w-7q8q-gwx5]]
- [[sources/lima-v2-3-0-docs]]
- [[sources/nightly-labs-openbot-deployment-docs-v0-81-0]]

> Maintainer note: As in earlier posts, references appear only under `## References`, not inline near claims. "Used to support" mappings on source pages are inferred by topic.

## Related posts

- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]] — linked in the body; the post reuses its file read and network connection to choose an isolation option ([[posts/running-a-bot-without-access-to-personal-files]]).

> Maintainer note: The post does not link [[posts/how-codex-sandboxes-local-commands]] or [[posts/human-approval-agent-workflows-evidence]], though its process-sandbox row and its recipient-and-attachment approval advice touch both. Connections are synthesis.

> Maintainer note: [[posts/how-much-autonomy-should-an-ai-agent-have]] also cites OWASP LLM06 and scopes access per task (one order for one customer). Neither post links the other; synthesis.
