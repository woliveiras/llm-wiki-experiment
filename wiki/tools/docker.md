Docker is the container runtime and CLI the execution-boundaries post uses for its worked examples, with Docker Engine on Linux and Docker Desktop on macOS, Windows, and Linux.

## What it is

The post uses Docker and Compose for practical examples and says the model also applies to other container, VM, and sandbox runtimes. ([[posts/coding-agent-execution-boundaries]])

## What the blog says

- The example `docker run --rm -it --mount type=bind,source="$PWD",target=/workspace --workdir /workspace --publish 3001:3000` mounts only the task worktree read-write. ([[posts/coding-agent-execution-boundaries]])
- The app inside must listen on `0.0.0.0:3000` for bridge-port forwarding to reach it. ([[posts/coding-agent-execution-boundaries]])
- Files under `/workspace` (including `node_modules`) persist after exit; files only in the writable layer disappear with `--rm`; anonymous volumes are removed; images, named volumes, build caches, and separately started services remain. ([[posts/coding-agent-execution-boundaries]])
- The bind source resolves on the daemon host, so a remote daemon cannot see the CLI machine's `$PWD`. ([[posts/coding-agent-execution-boundaries]])
- A linked worktree's `.git` file may point to a host path missing inside the container, so Git commands can fail while builds work. ([[posts/coding-agent-execution-boundaries]])
- On native Linux, root in the image can create root-owned bind-mounted files; blindly adding `--user "$(id -u):$(id -g)"` can break images. Docker Desktop mediates file sharing differently. ([[posts/coding-agent-execution-boundaries]])
- The Docker socket, `--privileged`, and `--network host` reopen boundaries; see [[concepts/boundary-collapse]]. ([[posts/coding-agent-execution-boundaries]])
- An agent with access to the same daemon can inspect or manipulate other Compose projects. ([[posts/coding-agent-execution-boundaries]])
- Kernel topology differs by platform; see [[concepts/container-boundary]]. ([[posts/coding-agent-execution-boundaries]])
- Re-uses the `/workspace` mount: a test opening a fixture there reads host-backed storage, so writes reach the host checkout after exit; a read-only mount or copy prevents that. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- Inside a container, `127.0.0.1` is the container's loopback; a host service needs an explicit route, port, or forwarding rule. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])
- Docker Desktop on a Mac runs Linux containers in a Linux VM whose kernel they share (not the macOS kernel) and can expose macOS directories and ports across it; check which machine runs the runtime. See [[concepts/container-boundary]]. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])

## Version-specific claims

- "Docker currently publishes" `3001:3000` on all host interfaces by default; use `127.0.0.1:3001:3000` for loopback. ([[posts/coding-agent-execution-boundaries]])
- Docker networking permits outbound connections by default, and Docker applies no CPU or memory limits by default. ([[posts/coding-agent-execution-boundaries]])
- Docker Desktop offers opt-in host networking with different layer-four behavior from native Linux. ([[posts/coding-agent-execution-boundaries]])
- All as documented around the post's 2026-08-15 date; no Docker version is given. ([[posts/coding-agent-execution-boundaries]])

## Related

- [[tools/docker-compose]]
- [[tools/dev-containers]]
- [[concepts/container-boundary]]
- [[concepts/boundary-collapse]]
- [[concepts/process-sandbox]]
- [[sources/docker-container-run-reference]]
- [[sources/docker-running-containers]]
- [[sources/docker-engine-security]]
- [[sources/docker-bind-mounts]]
- [[sources/docker-volumes]]
- [[sources/docker-port-publishing]]
- [[sources/docker-host-network-driver]]
- [[sources/docker-rootless-mode]]
- [[sources/docker-userns-remap]]
- [[sources/docker-resource-constraints]]
- [[sources/docker-build-secrets]]
- [[sources/docker-desktop-networking]]
- [[sources/docker-desktop-vmm-macos]]
- [[sources/docker-desktop-wsl2]]
- [[sources/docker-desktop-linux]]
- [[posts/coding-agent-execution-boundaries]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
