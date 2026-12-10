Tool for running Linux VMs on a Mac; the blog uses it with Apple's `vz` backend to host an agent in a disposable Ubuntu guest.

## What it is

A VM manager installed with Homebrew and driven by `limactl`; the tutorial creates a headless Ubuntu guest with the `vz` virtualization backend on Apple silicon ([[posts/running-a-bot-without-access-to-personal-files]]).

## What the blog says

- `--plain` disables host directory mounts and automatic application port forwarding ([[posts/running-a-bot-without-access-to-personal-files]]).
- `--set` options in the tutorial: `networkOpts.hostLoopback=false` (no host services through loopback), `ssh.forwardAgent=false` (no SSH agent socket), `ssh.loadDotSSHPubKeys=false` (no host SSH public keys copied in), `propagateProxyEnv=false` (no proxy variables passed in) ([[posts/running-a-bot-without-access-to-personal-files]]).
- The default user-mode network exposes host services through `host.lima.internal`, the host's address from inside the guest ([[posts/running-a-bot-without-access-to-personal-files]]).
- A local API that trusts loopback traffic could receive requests from the guest unless that route is disabled ([[posts/running-a-bot-without-access-to-personal-files]]).
- Verification: serve a marker file on host `127.0.0.1`, then from the guest check `findmnt` for shared mounts, `SSH_AUTH_SOCK`, and that the marker request fails while an external request succeeds ([[posts/running-a-bot-without-access-to-personal-files]]).
- If both requests fail, the test proves nothing; the test covers only loopback, and a service on the Mac's LAN address may still be reachable ([[posts/running-a-bot-without-access-to-personal-files]]).
- `limactl delete` removes the guest disk and what is on it, but not actions that already left the VM ([[posts/running-a-bot-without-access-to-personal-files]]).

## Version-specific claims

- Requires Lima 2.3 or later: 2.3 added the loopback setting for `vz` with the default user-mode network (v2.3.0 release notes dated November 6, 2026) ([[posts/running-a-bot-without-access-to-personal-files]]).
- That setting leaves outbound access on, including routes to LAN or VPN services when those networks allow it ([[posts/running-a-bot-without-access-to-personal-files]]).
- Tutorial uses `template:ubuntu-24.04`, 4 CPUs, 8 GB memory, 40 GB disk (post dated 2026-11-28) ([[posts/running-a-bot-without-access-to-personal-files]]).

## Related

- [[concepts/virtual-machine-isolation]]
- [[concepts/shared-host-resources]]
- [[tools/openbot]]
- [[tools/docker-desktop]]
- [[sources/lima-v2-3-0-docs]]
- [[posts/running-a-bot-without-access-to-personal-files]]
