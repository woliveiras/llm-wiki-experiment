OpenBot is a desktop workspace for AI agents by Nightly Labs, which the post uses as its main example because it can run tools and reach files, commands, the network, and a browser when configured that way.

## What it is

- Per the post, OpenBot is "a desktop workspace for AI agents." It can also run as a self-hosted server, which the post uses on an Ubuntu VM ([[posts/running-a-bot-without-access-to-personal-files]]).
- Its documented full-access mode lets an agent read and change local files, run commands, reach the network, and control its embedded browser without asking about each action ([[posts/running-a-bot-without-access-to-personal-files]]).

## What the blog says

- The self-hosted install uses a pinned installer script. The script downloads the current OpenBot release and checks its SHA-512 against the project's release manifest ([[posts/running-a-bot-without-access-to-personal-files]]). See [[sources/openbot-project-docs-v0-81-0]].
- The installer creates a Linux service user named `openbot`, whose home is expected at `/var/lib/openbot` ([[posts/running-a-bot-without-access-to-personal-files]]).
- The web client is served from `openbot.run/app`. It is separate from the server inside the VM, and the post notes that account sign-in and provider access can use external services ([[posts/running-a-bot-without-access-to-personal-files]]).
- Conversation history stays on the host, and selected context goes to the configured provider ([[posts/running-a-bot-without-access-to-personal-files]]). See [[concepts/provider-data-disclosure]].
- The embedded browser, if used, runs on the OpenBot host inside the VM. The post's example does not need it ([[posts/running-a-bot-without-access-to-personal-files]]).

## Version-specific claims

- Release 0.74.0 fixed the advisory GHSA-x95w-7q8q-gwx5, which reports that a team member denied access to an agent could still read its authenticated browser tabs in earlier releases ([[posts/running-a-bot-without-access-to-personal-files]]). See [[sources/openbot-advisory-ghsa-x95w-7q8q-gwx5]] and [[concepts/ambient-account-access]].
- The walkthrough uses 0.81.0 (installer tag `v0.81.0`). It expects `openbot status` to report `Account: signed out` and `Server: unconfigured` before sign-in ([[posts/running-a-bot-without-access-to-personal-files]]).

> Maintainer note: The installer is pinned to a tag, but the script it runs fetches the current release. The pin covers the script, not the binary. The post's SHA-512 check is the control that ties the download to the manifest. The post also says the installer needs `sudo` to install packages and create the service.

> Maintainer note: The post names OpenBot as the main example and says the concern is not specific to it. Other tools such as OpenClaw, Claude Code, Codex, and Cursor are listed as having similar reach. This page covers only what the post says about OpenBot.

## Related

- [[tools/lima]]
- [[concepts/ambient-account-access]]
- [[concepts/indirect-prompt-injection]]
- [[concepts/provider-data-disclosure]]
- [[posts/running-a-bot-without-access-to-personal-files]]
