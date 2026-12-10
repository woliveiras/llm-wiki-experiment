Blog post (2026-11-28) that argues a bot should reach only the files, accounts, credentials, network routes, and model providers its task needs, and walks through a Lima VM setup for a CSV reconciliation to check those boundaries before the agent runs.

## Claim

An agent's access is set by what it can reach, not by what the task description says. For a single spreadsheet task, the post proposes a copy of the file in a disposable guest, with no shared Mac directories, no personal accounts, and no unneeded network route, and says each boundary should be verified before the agent receives the task ([[posts/running-a-bot-without-access-to-personal-files]]).

## Key points

- Read access can expose documents to model context, logs, or later output even when nothing changes them. Read-only mounts stop modification, not reading ([[posts/running-a-bot-without-access-to-personal-files]]).
- The bot should receive one copy of the CSV in a fresh directory, not the `Downloads` folder that holds the originals ([[posts/running-a-bot-without-access-to-personal-files]]). See [[concepts/least-privilege-boundary]].
- A signed-in browser profile carries the user's permissions, and a password manager does not remove the existing session ([[posts/running-a-bot-without-access-to-personal-files]]). See [[concepts/ambient-account-access]].
- Content an agent reads can contain instructions that change what it does next ([[posts/running-a-bot-without-access-to-personal-files]]). See [[concepts/indirect-prompt-injection]].
- A correct answer does not show that the input stayed private. Rows and tool output may reach the configured model provider ([[posts/running-a-bot-without-access-to-personal-files]]). See [[concepts/provider-data-disclosure]].
- A guest can reach host services through a route such as `host.lima.internal`, even when the host service binds to `127.0.0.1` ([[posts/running-a-bot-without-access-to-personal-files]]). See [[concepts/resource-exposure]].
- The Lima setup disables four guest-to-host routes with `--set`, starts the VM with `--plain`, and then checks with a loopback marker file and an SSH agent check ([[posts/running-a-bot-without-access-to-personal-files]]). See [[tools/lima]].
- The worked example expects 20.00 for transport, 8.00 for food, and 28.00 in total from a three-row fixture ([[posts/running-a-bot-without-access-to-personal-files]]).
- Deleting the VM removes the guest disk but not actions that already left it, such as data sent to a model provider or an email already delivered ([[posts/running-a-bot-without-access-to-personal-files]]).
- Sending an expense report would need its own decision. The approval should show the recipient and the attachment ([[posts/running-a-bot-without-access-to-personal-files]]). See [[concepts/approval-evidence]].

## Concepts and tools

- [[concepts/ambient-account-access]]
- [[concepts/approval-evidence]]
- [[concepts/indirect-prompt-injection]]
- [[concepts/least-privilege-boundary]]
- [[concepts/microvm-isolation]]
- [[concepts/provider-data-disclosure]]
- [[concepts/resource-exposure]]
- [[tools/lima]]
- [[tools/openbot]]

## External sources cited

- [[sources/lima-plain-mode-and-user-network]]
- [[sources/lima-v2-3-0-release-and-config]]
- [[sources/openbot-advisory-ghsa-x95w-7q8q-gwx5]]
- [[sources/openbot-project-docs-v0-81-0]]
- [[sources/owasp-llm01-prompt-injection]]
- [[sources/owasp-llm06-excessive-agency]]

## Related posts

- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]. The earlier post follows a file read through several isolation layers. This post applies the same resource-by-resource check to one assistant and one task. (Maintainer note: my synthesis. The post links to the earlier one, but the two do not share a reference list.)
- [[posts/how-codex-sandboxes-local-commands]]. Both posts separate what a process is allowed to do from what the surrounding setup exposes. This post covers accounts and model providers, which the Codex post does not discuss. (Maintainer note: my synthesis.)
- [[posts/human-approval-agent-workflows-evidence]]. Both posts ask what a human approval shows. This post's example is an approval to send mail, which the approval post does not cover. (Maintainer note: my synthesis.)
- [[posts/how-much-autonomy-should-an-ai-agent-have]]. Both posts tie an agent's reach to the accounts and credentials it holds, and route outbound actions through approval. (Maintainer note: my synthesis.)

> Maintainer note: The body has no inline external links. The OWASP, OpenBot, and Lima references are listed at the end. Mapping each to a claim is my inference from topic, and the source pages say so. I did not fetch any of them, because web access was not permitted in this operation.

> Maintainer note: The post's stated concern covers more than OpenBot: "OpenClaw, Claude Code, Codex, Cursor" and other coding agents are named as examples of tools with similar reach. The wiki does not have OpenClaw. The post gives no version or capability claims for the other tools, so the wiki does not make any.

> Maintainer note: The setup step says the login command "asks you to enter it in your own mail client" and then says to avoid "opening your personal mailbox inside the guest." The post does not say which mailbox receives the one-time code. The dedicated test account is the presumed recipient, but the text leaves that open. A setup step that needs email access also needs an account decision.

> Maintainer note: The post calls the Lima guest a "dedicated VM or microVM" in its table. The guest is a Lima instance on Apple's `vz` backend. The post does not compare it with Firecracker. See [[concepts/microvm-isolation]].

> Maintainer note: The post says OpenBot "keeps conversation history on the host and sends selected context to its configured provider," with no inline citation. The post does not say which provider the "Free" model in its walkthrough belongs to, or what that provider does with the data.
