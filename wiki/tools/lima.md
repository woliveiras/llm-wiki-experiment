Lima is a tool for running Linux virtual machines on macOS, which the post uses with Apple's `vz` backend and plain mode to build a guest with no host directory mounts.

## What it is

A virtual machine manager invoked as `limactl`. The post uses `limactl create`, `start`, `shell`, `stop`, `delete`, and `list` for one disposable Ubuntu 24.04 guest. ([[posts/running-a-bot-without-access-to-personal-files]])

## What the blog says

- Version 2.3 added the loopback setting the post uses with `vz` and the default user-mode network. The setting keeps outbound access enabled. ([[posts/running-a-bot-without-access-to-personal-files]], [[sources/lima-v2-3-0-release-notes]])
- `--plain` disables host directory mounts and automatic application port forwarding, so file sharing stays off unless enabled later. ([[posts/running-a-bot-without-access-to-personal-files]], [[sources/lima-plain-mode-docs]])
- The post's create command sets `networkOpts.hostLoopback`, `ssh.forwardAgent`, `ssh.loadDotSSHPubKeys`, and `propagateProxyEnv` to `false`. ([[posts/running-a-bot-without-access-to-personal-files]], [[sources/lima-default-template-v2-3-0]])
- In the default user-mode network, host services can be reached from the guest through `host.lima.internal`. ([[posts/running-a-bot-without-access-to-personal-files]], [[sources/lima-user-mode-network-docs]])
- `limactl delete` removes the guest disk, which the post says includes the CSV copy, service-user files, and agent history stored in the VM. ([[posts/running-a-bot-without-access-to-personal-files]])

## Version-specific claims

- Lima 2.3.0 is the release the post names for the loopback setting. The post dates it to November 6, 2026, as the release notes list it. Not verified; the web was not fetched.
- The four `--set` keys and the `hostLoopback` behavior are as the post describes them for the v2.3.0 template. Not verified.
- The post requires Lima 2.3 or later and does not test earlier versions.

> Maintainer note: The post says `hostLoopback=false` stops loopback-based access to host services, and it also says that the host route is "still available" in one failure case. Whether that setting also cuts `host.lima.internal` is not determined from the post.

## Related

- [[tools/openbot]]
- [[concepts/isolation-boundaries]]
- [[concepts/microvm]]
- [[posts/running-a-bot-without-access-to-personal-files]]
