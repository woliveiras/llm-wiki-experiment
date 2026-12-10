Boundary collapse is when a convenience setting (socket, privilege, network, mount, or credential) reopens the isolation a container or VM was meant to provide.

## Definition

The execution-boundaries post lists configurations that "collapse the intended boundary" when an agent can run arbitrary project code: the Docker socket, `--privileged`, host networking, host and home-directory mounts, and forwarded credentials. ([[posts/coding-agent-execution-boundaries]])

## What the blog says

- The Docker socket is control-plane authority. On native rootful Linux, Docker warns that daemon access can give root-level host authority; on Docker Desktop the daemon is in a VM, but the client still controls containers, images, networks, volumes, and shared host paths. ([[posts/coding-agent-execution-boundaries]])
- Rootless Docker reduces daemon host privilege but does not make the socket task-local. ([[posts/coding-agent-execution-boundaries]])
- If the harness creates the task container first and withholds the socket, code cannot control the daemon through that endpoint; another `DOCKER_HOST` or runtime API would reopen it. ([[posts/coding-agent-execution-boundaries]])
- `--privileged` enables all capabilities, disables default seccomp, AppArmor, and SELinux labeling, exposes host devices, and makes sensitive mounts writable; it "converts an unknown set of failures into an unknown amount of authority." ([[posts/coding-agent-execution-boundaries]])
- `--network host` on native Linux removes the network namespace, ignores publish flags, and exposes host-local services; Docker Desktop's opt-in host networking behaves differently. ([[posts/coding-agent-execution-boundaries]])
- Bind mounts are writable by default. Mounting `/`, `/etc`, `/var`, or the home directory exposes repositories, configuration, tokens, cloud profiles, SSH files, and personal data; read-only mode still allows reading and exfiltration. ([[posts/coding-agent-execution-boundaries]])
- The control is to make the writable set explicit: task checkout, task dependency volume, and selected output directories. ([[posts/coding-agent-execution-boundaries]])
- Mounting `~/.ssh` exposes keys; SSH-agent forwarding lets code authenticate as the user while forwarding is active; Dev Container tooling can reuse Git credential helpers. "The secret may not be stored inside the container, yet the authority is available there." ([[posts/coding-agent-execution-boundaries]])
- A container that cannot write `/etc` but can delete a production bucket is not low-privilege for that task. ([[posts/coding-agent-execution-boundaries]])
- The worktree post makes the same point more briefly: a container is not safe if mounted secrets and privileges are broad. ([[posts/why-git-worktrees-matter-coding-agents]])
- In a VM, a writable host share, a forwarded port, or a mounted credential reopens paths to the host. See [[concepts/virtual-machine-boundary]]. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- A guest network can route to a host service bound to `127.0.0.1`; Lima's default user-mode network exposes host services via `host.lima.internal`, so a local API trusting loopback traffic could receive guest requests. Disable the route and verify it with a marker file. See [[tools/lima]]. ([[posts/running-a-bot-without-access-to-personal-files]])
- In a container, mounting the home directory, forwarding an SSH agent, or exposing a container engine socket grants extra capabilities; on macOS, also check which paths the runtime shares with its Linux VM. ([[posts/running-a-bot-without-access-to-personal-files]])
- A signed-in browser profile or account brings its permissions back into an otherwise empty guest. ([[posts/running-a-bot-without-access-to-personal-files]])

## Tensions and open questions

> Maintainer note: "boundary collapse" is my page name, taken from the post's section heading. The post's `AGENTS.md` policy turns this list into defaults (no home directory, host root, socket, production credentials, privileged mode, host networking, or shared writable state).

> Maintainer note: the isolation post says a container's `127.0.0.1` is its own loopback, needing an explicit route to reach the host; the laptop-agent post shows a VM network that provides such a route by default. Compatible: both say the route is a configuration choice.

## Related

- [[concepts/container-boundary]]
- [[concepts/least-privilege-credentials]]
- [[concepts/process-sandbox]]
- [[concepts/isolation-boundaries]]
- [[tools/docker]]
- [[tools/dev-containers]]
- [[sources/docker-engine-security]]
- [[sources/docker-running-containers]]
- [[sources/docker-rootless-mode]]
- [[sources/docker-host-network-driver]]
- [[sources/docker-bind-mounts]]
- [[sources/github-ssh-agent-forwarding]]
- [[posts/coding-agent-execution-boundaries]]
- [[concepts/process-boundary-inheritance]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
- [[tools/lima]]
- [[posts/running-a-bot-without-access-to-personal-files]]
