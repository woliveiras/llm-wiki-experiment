OpenBot is a desktop workspace for AI agents by Nightly Labs that can also run as a self-hosted server; the blog uses it as the main example of an agent with broad local access.

## What it is

A desktop workspace for AI agents that can run tools and gain broad access when configured that way; it supports a split where the agent runs on a self-hosted server and the user connects through a web interface. ([[posts/running-a-bot-without-access-to-personal-files]])

## What the blog says

- Its documented full-access mode lets an agent read and change local files, run commands, reach the network, and control its embedded browser without asking about each action. ([[posts/running-a-bot-without-access-to-personal-files]])
- It keeps conversation history on the host and sends selected context to its configured provider. See [[concepts/model-provider-data-flow]]. ([[posts/running-a-bot-without-access-to-personal-files]])
- The server installer (`install-server.sh`) needs `sudo`, installs packages and a system service, creates a `openbot` service user (home `/var/lib/openbot` by default), downloads the current release, and checks its SHA-512 against the project's release manifest. ([[posts/running-a-bot-without-access-to-personal-files]])
- `openbot status` must run with `sudo` or as the `openbot` user; `openbot login --name <server>` prints a one-time code entered in the user's own mail client; `openbot logout` disconnects the server. ([[posts/running-a-bot-without-access-to-personal-files]])
- The web interface at `openbot.run/app` is served externally, not by the VM; the user selects the server there and can set up a provider (the tutorial picks OpenCode). See [[tools/opencode]]. ([[posts/running-a-bot-without-access-to-personal-files]])
- The agent's embedded browser runs on the OpenBot host (inside the VM in this setup), separate from the browser showing the control interface. ([[posts/running-a-bot-without-access-to-personal-files]])
- "Local-first" here means the agent runs and keeps files on a server you control; the web interface, sign-in, and model provider may still use external services. ([[posts/running-a-bot-without-access-to-personal-files]])

## Version-specific claims

- In November 2026 OpenBot published an advisory: in releases before 0.74.0, a team member denied access to an agent could still view its authenticated browser tabs; fixed in 0.74.0. See [[sources/openbot-advisory-ghsa-x95w-7q8q-gwx5]]. ([[posts/running-a-bot-without-access-to-personal-files]])
- The tutorial pins the installer script to v0.81.0 (released November 27, 2026 per the references); on Ubuntu 24.04.5 ARM64, OpenBot 0.81.0 reports a signed-out, unconfigured server before sign-in. The installer itself fetches the current release, so the installed version can differ. ([[posts/running-a-bot-without-access-to-personal-files]])

## Related

- [[tools/lima]]
- [[tools/opencode]]
- [[concepts/model-provider-data-flow]]
- [[concepts/least-privilege-credentials]]
- [[concepts/prompt-injection]]
- [[sources/openbot-project-policies-readme]]
- [[sources/openbot-advisory-ghsa-x95w-7q8q-gwx5]]
- [[sources/openbot-deployment-docs]]
- [[posts/running-a-bot-without-access-to-personal-files]]

> Maintainer note: the post does not name a vendor in the body; "Nightly Labs" comes from its References and the GitHub URLs. The post also names OpenClaw as a similar tool without describing it; no page created.
