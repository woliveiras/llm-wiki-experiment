The host resources a setup makes available to a workload, such as directories, ports, network routes, and credentials, and what remains shared as a result.

## Definition

- The post's central check: for each resource a workload needs, decide whether it is allowed directly, mounted, copied, or denied, and then ask what stays shared, including writes and network connections ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## What the blog says

- A writable mount lets a write reach the host directory. A copy or read-only mount changes what a write can affect ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- A forwarded port can expose a host service ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- A mounted credential can let the workload authenticate beyond the boundary it runs in ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- A writable host share in a VM can carry changes back to the host ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- A VM can start from a fresh filesystem with no host mounts, which removes these shared paths unless the setup adds them back ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- In Codex, the `:workspace` profile allows writes in the workspace and system temporary directories and keeps network access off by default. It does not limit reads: host files the account can read, such as an SDK or shell configuration, stay readable unless a rule denies them ([[posts/how-codex-sandboxes-local-commands]]).
- Network access is a separate decision from file access. A process can be isolated from one directory and still reach a database, or be blocked from the network while keeping the file access it needs ([[posts/how-codex-sandboxes-local-commands]]).
- A read-only mount protects files from modification but does not restrict which files the agent can read. A backup can restore an overwritten original, but not a document already sent elsewhere ([[posts/running-a-bot-without-access-to-personal-files]]).
- A guest can reach a host service through the default user-mode network's host route, even when the service binds to `127.0.0.1`. The post disables that route and checks it with a marker file ([[posts/running-a-bot-without-access-to-personal-files]]). See [[tools/lima]].
- Forwarding the Mac's SSH agent socket, or copying its SSH public keys, gives the guest a route to credentials. The Lima setup turns both off ([[posts/running-a-bot-without-access-to-personal-files]]).
- Proxy variables from the launching process can enter the VM unless disabled ([[posts/running-a-bot-without-access-to-personal-files]]).
- A mounted container engine socket grants the container additional capabilities. On macOS, the paths the container runtime shares with its Linux VM also need checking ([[posts/running-a-bot-without-access-to-personal-files]]).
- Outbound access from a VM can still reach LAN or VPN services when those networks allow it ([[posts/running-a-bot-without-access-to-personal-files]]). See [[tools/lima]].

## Tensions and open questions

- The post's list of resources (directories, ports, credentials, and network routes) is illustrative and not exhaustive ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- The loopback check in the bot-access post covers only the loopback route. The post says a service on the Mac's LAN address may still be reachable from the guest ([[posts/running-a-bot-without-access-to-personal-files]]).

> Maintainer note: This page is my synthesis. The post presents the check as a conclusion, and I have grouped its examples under one question so that each setup can be compared on the same terms.

## Related

- [[concepts/process-sandbox]]
- [[concepts/linux-container-isolation]]
- [[concepts/microvm-isolation]]
- [[concepts/least-privilege-boundary]]
- [[concepts/permission-profile]]
- [[concepts/ambient-account-access]]
- [[tools/lima]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
- [[posts/how-codex-sandboxes-local-commands]]
- [[posts/running-a-bot-without-access-to-personal-files]]
