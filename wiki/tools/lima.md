Lima is a tool for running Linux VMs on a Mac; the blog uses it with Apple's `vz` backend to isolate an agent in a disposable Ubuntu guest.

## What it is

A VM manager (`limactl`) installed via Homebrew, used to create and run a headless Ubuntu VM on Apple silicon with Apple's `vz` virtualization backend. ([[posts/running-a-bot-without-access-to-personal-files]])

## What the blog says

- `--plain` disables host directory mounts and automatic application port forwarding, so file sharing stays off unless enabled later. ([[posts/running-a-bot-without-access-to-personal-files]])
- Four `--set` options close guest-to-host routes: `networkOpts.hostLoopback=false` (no host services through loopback), `ssh.forwardAgent=false` (no forwarded SSH agent socket), `ssh.loadDotSSHPubKeys=false` (no Mac SSH public keys copied in), `propagateProxyEnv=false` (no proxy variables from the launching process). See [[concepts/boundary-collapse]]. ([[posts/running-a-bot-without-access-to-personal-files]])
- The default user-mode network exposes host services to the guest through `host.lima.internal`; a local API that trusts loopback traffic could receive guest requests. ([[posts/running-a-bot-without-access-to-personal-files]])
- With the loopback setting off, outbound access stays enabled, including routes to LAN or VPN services those networks allow; disconnect a work VPN exposing sensitive services. ([[posts/running-a-bot-without-access-to-personal-files]])
- `limactl shell --workdir=/tmp bot-lab` opens a guest shell; `limactl delete` removes the guest disk and everything stored on it, but not actions that already left the VM. See [[concepts/virtual-machine-boundary]]. ([[posts/running-a-bot-without-access-to-personal-files]])
- Verify rather than trust the config: check for virtiofs/9p/sshfs mounts and `SSH_AUTH_SOCK`, and probe a host loopback marker from the guest. ([[posts/running-a-bot-without-access-to-personal-files]])

## Version-specific claims

- Lima 2.3 (release notes dated November 6, 2026 per the references) added the loopback setting used here for `vz` with the default user-mode network; the tutorial requires 2.3 or later. ([[posts/running-a-bot-without-access-to-personal-files]])

## Related

- [[tools/openbot]]
- [[concepts/virtual-machine-boundary]]
- [[concepts/boundary-collapse]]
- [[concepts/isolation-boundaries]]
- [[sources/lima-v2-3-docs]]
- [[posts/running-a-bot-without-access-to-personal-files]]
