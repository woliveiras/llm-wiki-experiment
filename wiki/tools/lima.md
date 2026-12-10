Lima is a tool that runs and manages Linux virtual machines, which the post uses on macOS with Apple's `vz` virtualization backend for a disposable guest.

## What it is

- In the post, Lima creates and starts the guest VM. The example uses the `limactl create`, `limactl start`, `limactl shell`, `limactl list`, `limactl stop`, and `limactl delete` commands, with the `template:ubuntu-24.04` base ([[posts/running-a-bot-without-access-to-personal-files]]).

## What the blog says

- The VM is created with `--vm-type=vz`, 4 CPUs, 8 GB of memory, and a 40 GB disk ([[posts/running-a-bot-without-access-to-personal-files]]).
- `--plain` disables host directory mounts and automatic application port forwarding, so file sharing stays off unless it is enabled later ([[posts/running-a-bot-without-access-to-personal-files]]). See [[sources/lima-plain-mode-and-user-network]].
- The `--set` option disables four guest-to-host routes: the loopback host setting, SSH agent forwarding, copying the Mac's SSH public keys into the guest, and proxy environment propagation ([[posts/running-a-bot-without-access-to-personal-files]]).
- The default user-mode network exposes host services through `host.lima.internal`. The post's check uses a marker file served on the Mac's loopback. The guest should not be able to read it, while GitHub should still be reachable ([[posts/running-a-bot-without-access-to-personal-files]]).
- The check covers only the loopback route. A service on the Mac's LAN address may still be reachable from the guest ([[posts/running-a-bot-without-access-to-personal-files]]).
- The loopback setting leaves outbound access on, including routes to LAN or VPN services when those networks allow it. The post advises disconnecting a VPN that exposes sensitive services ([[posts/running-a-bot-without-access-to-personal-files]]).
- `limactl delete` removes the guest disk, including the CSV copy, service-user files, and agent history stored in the VM ([[posts/running-a-bot-without-access-to-personal-files]]).

## Version-specific claims

- The post requires Lima 2.3 or later. It says version 2.3 added the loopback setting used for `vz` with the default user-mode network ([[posts/running-a-bot-without-access-to-personal-files]]). See [[sources/lima-v2-3-0-release-and-config]].
- The post says Lima 2.3 added the `hostLoopback` option. The release reference lists v2.3.0 with a November 6, 2026 date, but I did not verify the option against that release ([[sources/lima-v2-3-0-release-and-config]]).

> Maintainer note: The post says `--plain` disables automatic application port forwarding. That statement and the description of the user-mode network come from the post. I did not check them against the project docs, because web access was not permitted.

## Related

- [[tools/openbot]]
- [[concepts/microvm-isolation]]
- [[concepts/resource-exposure]]
- [[posts/running-a-bot-without-access-to-personal-files]]
