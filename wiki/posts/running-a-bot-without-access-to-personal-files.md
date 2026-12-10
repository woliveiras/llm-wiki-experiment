A tutorial-style post arguing that a tool-using agent should see only the files, accounts, credentials, and network routes its task needs. It tests that with OpenBot in a Lima VM on Apple silicon.

## Claim

An agent's reach is set by its environment, not by its instructions. A bot that can see a download folder, a signed-in browser, a forwarded SSH agent, or a loopback service can reach those things when it makes a mistake. The post tests one CSV task inside a Lima VM, checks the routes back to the Mac, and treats isolation as a continuing access decision rather than a property a VM gives by default. ([[posts/running-a-bot-without-access-to-personal-files]])

## Key points

- The example task is summarizing `expenses.csv` in a `Downloads` folder that also holds a bank statement and a tax return. A bot with access to the folder can choose the wrong file. ([[posts/running-a-bot-without-access-to-personal-files]])
- A read-only mount prevents changes but not reading. The post gives the bot a copy of the CSV in a fresh directory instead of access to the original folder. ([[posts/running-a-bot-without-access-to-personal-files]], [[concepts/ambient-authority]])
- A signed-in browser profile carries the user's session. A password manager protects the credential, not the session that already exists. ([[posts/running-a-bot-without-access-to-personal-files]], [[concepts/ambient-authority]])
- An API token scoped to one repository supports a review, while a write-scoped token gives a mistaken command a remote side effect. Running the command in a VM does not change the account's permissions. ([[posts/running-a-bot-without-access-to-personal-files]], [[concepts/ambient-authority]])
- Content an agent reads can carry instructions. Removing an email connector does not remove an unrestricted shell or outbound network route. ([[posts/running-a-bot-without-access-to-personal-files]], [[concepts/indirect-prompt-injection]])
- A correct answer can still disclose input to a model provider. For sensitive data, the post suggests controlling outbound destinations or running a local model offline. ([[posts/running-a-bot-without-access-to-personal-files]], [[concepts/private-inference]])
- The post compares a separate OS user, a process sandbox, a container, and a dedicated VM. Each buys a different boundary and leaves a different set of routes to review. ([[posts/running-a-bot-without-access-to-personal-files]], [[concepts/isolation-boundaries]])
- The Lima command disables host loopback, SSH agent forwarding, public key loading, and proxy propagation, and uses plain mode so no host directories are mounted. ([[posts/running-a-bot-without-access-to-personal-files]], [[tools/lima]])
- The boundary check serves a marker file from a fresh directory on the Mac's loopback interface. The guest should fail to fetch it and still reach GitHub. ([[posts/running-a-bot-without-access-to-personal-files]])
- OpenBot is the main example because its documented full-access mode lets an agent read and change files, run commands, reach the network, and control a browser without per-action prompts. ([[posts/running-a-bot-without-access-to-personal-files]], [[tools/openbot]])
- Approval for an outbound action should show the recipient and the attachment, not only the task name such as "finish reconciling expenses." ([[posts/running-a-bot-without-access-to-personal-files]], [[concepts/human-authorization-gate]])
- Deleting the VM removes the guest disk, but not data already sent to a model provider or email already delivered. ([[posts/running-a-bot-without-access-to-personal-files]])

## Concepts and tools

- [[concepts/indirect-prompt-injection]]
- [[concepts/ambient-authority]]
- [[concepts/isolation-boundaries]]
- [[concepts/private-inference]]
- [[concepts/human-authorization-gate]]
- [[concepts/microvm]]
- [[tools/lima]]
- [[tools/openbot]]
- [[tools/opencode]]
- [[tools/claude-code]]
- [[tools/codex]]
- [[tools/cursor]]

## External sources cited

OWASP (listed in References only):
- [[sources/owasp-llm01-prompt-injection]]
- [[sources/owasp-llm06-excessive-agency]]

OpenBot:
- [[sources/openbot-security-advisory-ghsa-x95w-7q8q-gwx5]]
- [[sources/openbot-readme-v0-81-0]]
- [[sources/openbot-security-policy-v0-81-0]]
- [[sources/openbot-privacy-policy-v0-81-0]]
- [[sources/openbot-self-hosted-server-docs]]
- [[sources/openbot-hosted-servers-docs]]
- [[sources/openbot-web-client-docs]]
- [[sources/openbot-install-server-script-v0-81-0]]

Lima:
- [[sources/lima-v2-3-0-release-notes]]
- [[sources/lima-default-template-v2-3-0]]
- [[sources/lima-plain-mode-docs]]
- [[sources/lima-user-mode-network-docs]]

## Related posts

- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]. The post this one links for the sandbox comparison. It follows one file read through each runtime, which the table here summarizes.
- [[posts/coding-agent-execution-boundaries]]. Gives the layered model for coding-agent execution. This post applies the same loopback, mount, and credential checks to one concrete VM.
- [[posts/how-codex-sandboxes-local-commands]]. Covers a process-scoped sandbox. This post's VM is a different boundary, and the post says it does not change the account's permissions.
- [[posts/human-approval-agent-workflows-evidence]]. Reviews evidence on approval. This post's point about showing recipient and attachment is a design recommendation, not a tested result.

> Maintainer note: The OWASP entries (LLM01 and LLM06) appear only in the post's References. The body does not link them to a claim, so the wiki records them as listed only.

> Maintainer note: The post's rules for one-shot execution, run limits, and spending caps on recurring work carry no citation. The wiki records them as the post's advice and does not treat them as sourced.

> Maintainer note: The post's verification covers loopback and the `host.lima.internal` name. It says a service on the Mac's LAN address may still be reachable, and that Lima's loopback setting keeps LAN and VPN routes open if the network allows them. The post does not test these routes.

> Maintainer note: The post's wording on `hostLoopback=false` is unclear. It says the setting blocks guest access to host services through loopback. Later it says that if the marker request fails, the host route is still available. Not determined from the post. The post's expected results are the only check it gives.

> Maintainer note: The post's expected totals (20.00 for transport, 8.00 for food, 28.00 overall) match the three fixture rows when summed. The arithmetic was checked here; the OpenBot agent output was not run.

> Maintainer note: The advisory title the post gives for GHSA-x95w-7q8q-gwx5 contains the literal text "(none)". The wiki keeps the title as the post lists it.

> Maintainer note: The post's guest is a general-purpose Ubuntu VM run through Lima with Apple's `vz` backend. The post does not call it a microVM. [[concepts/microvm]] records the difference in what the page means.

> Maintainer note: The post names OpenClaw as a similar agent. It has no page in the wiki and the post gives no detail on it, so no page was created.

> Maintainer note: The post says OpenBot keeps conversation history on the host and sends selected context to its configured provider. The wiki did not verify this against the project's privacy policy, which was not fetched.

> Maintainer note: The post's version claims (Lima 2.3 or later, OpenBot 0.81.0, the 0.74.0 fix, the 0.81.0 status output) were not checked. They may change with new releases.

> Maintainer note: The post's frontmatter pubDate is 2026-11-28 and `published: true`. Recorded as stated and not changed.
