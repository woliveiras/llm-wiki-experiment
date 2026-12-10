A tutorial (2026-11-28) that isolates a local AI agent (OpenBot) in a Lima VM on a Mac, giving it one fake CSV and checking which routes back to the host, accounts, and model provider remain.

## Claim

A VM or container "does not make an agent safe by itself"; isolation works only when the file system, network routes, browser sessions, credentials, and model provider match the task. For a one-file CSV task, the smallest useful boundary is a copy of the file in a disposable guest with no shared host directories, no personal account, and no unnecessary network route, and that boundary should be verified before the agent receives the task. ([[posts/running-a-bot-without-access-to-personal-files]])

## Key points

- Framing question for any agent: "what can the agent reach when it makes a mistake?" The concern is not specific to OpenBot; OpenClaw, Claude Code, Codex, Cursor, and other coding agents can read files, run commands, use browsers, or call APIs depending on setup. ([[posts/running-a-bot-without-access-to-personal-files]])
- OpenBot's documented full-access mode lets an agent read and change local files, run commands, reach the network, and control its embedded browser without asking per action. See [[tools/openbot]]. ([[posts/running-a-bot-without-access-to-personal-files]])
- Files: read access can expose documents to model context, logs, or output; write access adds overwrite and delete risk. Read-only mounts stop modification but not choice of which readable file to open; a backup cannot undo a document already sent elsewhere. Give the bot one copy of the CSV in a fresh directory. ([[posts/running-a-bot-without-access-to-personal-files]])
- Browser sessions: a profile signed into email can read messages, change settings, or send requests as the user; a password manager does not remove an existing session. Use a test account with narrow permissions if a task needs email. See [[concepts/least-privilege-credentials]]. ([[posts/running-a-bot-without-access-to-personal-files]])
- Use one-shot execution for one-off tasks; recurring work needs run limits and spending caps so a mistake does not repeat unattended. ([[posts/running-a-bot-without-access-to-personal-files]])
- API tokens carry the same risk: a token scoped to read one repository supports a review; a write token gives a mistaken command remote side effects. Account permissions apply even inside a VM. ([[posts/running-a-bot-without-access-to-personal-files]])
- Indirect prompt injection: a page or document can contain instructions the model treats as work. It is most serious when data access and transmission access coexist; removing an email connector closes one route, but a shell or open network can provide another. See [[concepts/prompt-injection]]. ([[posts/running-a-bot-without-access-to-personal-files]])
- If sending mail is needed, the approval should show recipient and attachment, not a vague task summary. See [[concepts/approval-policy]]. ([[posts/running-a-bot-without-access-to-personal-files]])
- A correct answer can still disclose the input: a cloud model may receive rows, tool output, or conversation excerpts. Check which provider receives context before using real data; the tutorial uses made-up expenses. See [[concepts/model-provider-data-flow]]. ([[posts/running-a-bot-without-access-to-personal-files]])
- Binding a host service to `127.0.0.1` keeps other Wi-Fi machines out, but a virtualization or container network can still route the guest to it; Lima's default user-mode network exposes host services via `host.lima.internal`. See [[concepts/boundary-collapse]]. ([[posts/running-a-bot-without-access-to-personal-files]])
- Comparison table for this task: separate OS user, process sandbox, container, dedicated VM or microVM, each with what it buys and what still needs a look (shared directories, child commands and network, home mounts and SSH agents and engine sockets, shared folders and accounts). See [[concepts/isolation-boundaries]]. ([[posts/running-a-bot-without-access-to-personal-files]])
- Setup: headless Ubuntu 24.04 VM via Lima 2.3+ with the `vz` backend and `--plain`, plus `--set` disabling host loopback, SSH agent forwarding, copying SSH public keys, and proxy-variable propagation. See [[tools/lima]]. ([[posts/running-a-bot-without-access-to-personal-files]])
- Boundary check before install: serve a marker file on Mac loopback with Python's HTTP server from a fresh temp directory, then from the guest confirm no virtiofs/9p/sshfs mounts, `SSH_AUTH_SOCK` unset, marker request fails, and an external HTTPS request succeeds. If both marker requests fail, the test proves nothing. It covers only loopback, not a service on the Mac's LAN address. ([[posts/running-a-bot-without-access-to-personal-files]])
- OpenBot is installed inside the guest as a self-hosted server via a downloaded, read-first installer pinned to v0.81.0; it runs as a `openbot` service user whose home is `/var/lib/openbot` by default, and the fixture CSV is written there. The server is registered under a dedicated test account. ([[posts/running-a-bot-without-access-to-personal-files]])
- The Mac uses a fresh browser profile at the OpenBot web app; provider is OpenCode with a model marked Free, or dedicated test credentials, never a personal provider account. Expected answer: 20.00 transport, 8.00 food, 28.00 total; check output against the fixture. See [[tools/opencode]]. ([[posts/running-a-bot-without-access-to-personal-files]])
- "Local-first" does not mean offline: the web interface, sign-in, and model provider may use external services; the boundary is the VM and its guest data. ([[posts/running-a-bot-without-access-to-personal-files]])
- Two browsers: the Mac browser is the control interface; the agent's embedded browser, if used, runs inside the VM. ([[posts/running-a-bot-without-access-to-personal-files]])
- Cleanup: `openbot logout`, sign out of the web app, revoke any provider grant or API key, then delete the Lima instance. Deleting the VM does not undo data sent to a provider or an email already delivered. ([[posts/running-a-bot-without-access-to-personal-files]])
- Isolation is "a continuing access decision": smallest permission set, shortest run time, review what can cross the boundary before it does. ([[posts/running-a-bot-without-access-to-personal-files]])

## Concepts and tools

- [[concepts/isolation-boundaries]]
- [[concepts/virtual-machine-boundary]]
- [[concepts/boundary-collapse]]
- [[concepts/container-boundary]]
- [[concepts/process-sandbox]]
- [[concepts/least-privilege-credentials]]
- [[concepts/prompt-injection]]
- [[concepts/approval-policy]]
- [[concepts/model-provider-data-flow]]
- [[tools/openbot]]
- [[tools/lima]]
- [[tools/opencode]]
- [[tools/claude-code]]
- [[tools/codex]]
- [[tools/cursor]]

## External sources cited

- [[sources/owasp-llm06-excessive-agency]]
- [[sources/owasp-llm01-prompt-injection]]
- [[sources/openbot-project-policies-readme]]
- [[sources/openbot-advisory-ghsa-x95w-7q8q-gwx5]]
- [[sources/lima-v2-3-docs]]
- [[sources/openbot-deployment-docs]]

> Maintainer note: all six references appear only under References; the body links none of them next to a claim. Mappings on the source pages are my inference. Several reference lines bundle multiple URLs; I kept one source page per reference line.

## Related posts

- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]] — linked in the body; this post reuses its file-read and network-connection lens to choose a laptop setup, and applies its VM warning (shares, forwarded ports, credentials) in a hands-on Lima configuration. ([[posts/running-a-bot-without-access-to-personal-files]])
- [[posts/coding-agent-execution-boundaries]] — lists forwarded SSH agents, host mounts, and credentials as boundary collapses; this post disables those in Lima and adds browser sessions and the model provider. (maintainer link; neither post links the other)
- [[posts/how-codex-sandboxes-local-commands]] — Codex-specific process sandbox; this post mentions Codex only as another agent with the same question. (maintainer link; neither post links the other)
- [[posts/hype-check-on-loop-engineering]] — names prompt injection plus shell access as an exfiltration route; this post makes the same point for a personal-computer agent. (maintainer link; neither post links the other)

> Maintainer note: this is the first post about a non-coding personal agent on a personal laptop, and the first to treat the model provider as a boundary and browser sessions as authority. OpenBot, OpenClaw, Nightly Labs, the advisory, and the version numbers are given as facts by the post; I cannot verify them without the web.
