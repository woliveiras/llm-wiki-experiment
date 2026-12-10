Desktop workspace for AI agents from Nightly Labs that can also run as a self-hosted server; the blog's main example of a bot with broad local access.

## What it is

A desktop workspace for AI agents, which also supports running as a self-hosted server controlled from a web interface ([[posts/running-a-bot-without-access-to-personal-files]]).

## What the blog says

- Its documented full-access mode lets an agent read and change local files, run commands, reach the network, and control its embedded browser without asking about each action ([[posts/running-a-bot-without-access-to-personal-files]]).
- Used as the example because it can run tools and gain broad access when configured that way; the concern is not specific to it ([[posts/running-a-bot-without-access-to-personal-files]]).
- Keeps conversation history on the host and sends selected context to its configured provider ([[posts/running-a-bot-without-access-to-personal-files]]).
- The server installer needs `sudo`, creates a Linux service user `openbot` (home `/var/lib/openbot` by default), and installs a system service ([[posts/running-a-bot-without-access-to-personal-files]]).
- Files the agent reads must be readable by the service user; a file in the Lima login user's home may not be ([[posts/running-a-bot-without-access-to-personal-files]]).
- The web interface at `openbot.run/app` is served externally, not from the VM; a server is registered with `openbot login --name` and a one-time code ([[posts/running-a-bot-without-access-to-personal-files]]).
- The agent's embedded browser runs on the OpenBot host (inside the VM in the tutorial), separate from the browser showing the control interface ([[posts/running-a-bot-without-access-to-personal-files]]).

## Version-specific claims

- Advisory GHSA-x95w-7q8q-gwx5 (published November 2026): in releases before 0.74.0, a team member denied access to an agent could still view its authenticated browser tabs; fixed in 0.74.0 ([[posts/running-a-bot-without-access-to-personal-files]]).
- The installer script is pinned to v0.81.0 but downloads the current release and checks its SHA-512 against the release manifest, so the installed version can differ ([[posts/running-a-bot-without-access-to-personal-files]]).
- On Ubuntu 24.04.5 ARM64, OpenBot 0.81.0 reports "signed out" and "Server: unconfigured" before sign-in (post dated 2026-11-28) ([[posts/running-a-bot-without-access-to-personal-files]]).
- `openbot status` without `sudo` from the Lima login user prints a permission message ([[posts/running-a-bot-without-access-to-personal-files]]).
- Provider setup offered OpenCode with a Download option and models marked Free (2026-11-28) ([[posts/running-a-bot-without-access-to-personal-files]]).

> Maintainer note: The post calls OpenBot a desktop workspace yet installs it headless as a server; the post says OpenBot "supports that split as a self-hosted server". Both modes come from the post.

## Related

- [[tools/lima]]
- [[tools/opencode]]
- [[concepts/authenticated-session]]
- [[concepts/model-provider-data-exposure]]
- [[concepts/task-scoped-access]]
- [[sources/nightly-labs-openbot-policies-v0-81-0]]
- [[sources/nightly-labs-openbot-deployment-docs-v0-81-0]]
- [[sources/openbot-advisory-ghsa-x95w-7q8q-gwx5]]
- [[posts/running-a-bot-without-access-to-personal-files]]
