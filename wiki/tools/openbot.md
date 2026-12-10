OpenBot is a desktop workspace for AI agents, with a self-hosted server mode and a web client, which the post uses as its main example of an agent with broad local access.

## What it is

A desktop workspace for AI agents that can also run as a self-hosted server with a separate web client. The post's description of these modes comes from the project's README and deployment documentation. ([[posts/running-a-bot-without-access-to-personal-files]], [[sources/openbot-readme-v0-81-0]], [[sources/openbot-self-hosted-server-docs]])

## What the blog says

- Documented full-access mode lets an agent read and change local files, run commands, reach the network, and control its embedded browser without asking about each action. ([[posts/running-a-bot-without-access-to-personal-files]])
- OpenBot keeps conversation history on the host and sends selected context to its configured provider. ([[posts/running-a-bot-without-access-to-personal-files]], [[sources/openbot-privacy-policy-v0-81-0]])
- A self-hosted server can run the agent and keep files on a server the user controls, while the web interface, account sign-in, and model provider may use external services. ([[posts/running-a-bot-without-access-to-personal-files]], [[sources/openbot-self-hosted-server-docs]])
- The server installer downloads the current release and checks its SHA-512 against the project's release manifest. The post pins its own guide to the v0.81.0 installer. ([[posts/running-a-bot-without-access-to-personal-files]], [[sources/openbot-install-server-script-v0-81-0]])
- The web client is served from `openbot.run/app`, which is separate from the server running in the VM. ([[posts/running-a-bot-without-access-to-personal-files]], [[sources/openbot-web-client-docs]])
- In November 2026, a security advisory said that releases before 0.74.0 let a team member denied access to an agent still view its authenticated browser tabs. Version 0.74.0 fixed it. ([[posts/running-a-bot-without-access-to-personal-files]], [[sources/openbot-security-advisory-ghsa-x95w-7q8q-gwx5]])
- On Ubuntu 24.04.5 ARM64, the post expects OpenBot 0.81.0 to report a signed-out account and an unconfigured server before sign-in. ([[posts/running-a-bot-without-access-to-personal-files]])

## Version-specific claims

- The installer, the status output, and the full-access description apply to v0.81.0, as the post's reference list dates it to November 27, 2026. Not verified.
- The browser-tab advisory applies to releases before 0.74.0. The post gives the fixed version; the wiki did not check the advisory.

> Maintainer note: The post says the concern is not specific to OpenBot. It names OpenClaw, Claude Code, Codex, and Cursor as agents that can also read files, run commands, use browsers, or call APIs, depending on setup. The post does not check any of them against this list.

## Related

- [[tools/lima]]
- [[tools/opencode]]
- [[concepts/ambient-authority]]
- [[concepts/indirect-prompt-injection]]
- [[posts/running-a-bot-without-access-to-personal-files]]
