The resources a setup leaves reachable from an isolated workload (mounts, ports, credentials, registries), which decide what isolation actually achieves.

## Definition

For each resource a workload needs, the question is whether it is allowed directly, mounted, copied, or denied, and what remains shared, including writes and network connections ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## What the blog says

- Examples of resources to decide on: an SDK, checkout, fixture, package registry, or credential ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- Mounting the checkout gives a test direct access to the host-backed file; a copy or read-only mount changes what a write can affect ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- A writable host share, a forwarded port, or a mounted credential can let a workload reach beyond a VM ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- To find where a path or connection leads in Docker Desktop, check which machine runs the runtime and what Docker exposes to it ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

- In Codex, \`:workspace\` does not deny reads of SDKs, shell configuration, or project credentials the host account can read unless a rule says so ([[posts/how-codex-sandboxes-local-commands]]).
- A test suite that writes reports, reads a shared SDK cache, and connects to a local database has three separate requirements; broad host access would grant all three to every command using that profile ([[posts/how-codex-sandboxes-local-commands]]).
- The writable workspace itself is shared across time: a sandboxed process can modify \`node_modules\` that an unsandboxed formatter later loads ([[posts/how-codex-sandboxes-local-commands]]).
- A development server started outside the sandbox can expose a service the sandbox policy never controlled ([[posts/how-codex-sandboxes-local-commands]]).
- Binding a host service to `127.0.0.1` keeps other Wi-Fi machines out but not a VM or container guest whose network routes to host loopback ([[posts/running-a-bot-without-access-to-personal-files]]).
- A separate OS user shares directories and reachable services with the main user; signing into the same accounts brings their permissions back ([[posts/running-a-bot-without-access-to-personal-files]]).
- Lima's loopback setting leaves outbound access on, including routes to LAN or VPN services; a service on the host's LAN address may still be reachable ([[posts/running-a-bot-without-access-to-personal-files]]).

> Maintainer note: This page names the post's central practical lesson; the post itself does not use the phrase "shared host resources".

## Tensions and open questions

- None stated in the post.

## Related

- [[concepts/process-sandbox]]
- [[concepts/permission-profile]]
- [[concepts/execution-boundary]]
- [[concepts/linux-container]]
- [[concepts/virtual-machine-isolation]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
- [[posts/how-codex-sandboxes-local-commands]]
- [[concepts/authenticated-session]]
- [[concepts/task-scoped-access]]
- [[tools/lima]]
