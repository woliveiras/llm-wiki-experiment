Docker is a container runtime and, on macOS, Docker Desktop runs Linux containers inside a Linux VM.

## What it is

- In this post, Docker is the container runtime in the "Docker example," where the agent's worktree is mounted into a container at `/workspace` ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## What the blog says

- Docker Desktop on macOS runs Linux containers in a Linux VM. The containers share that VM's kernel, not the macOS kernel ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- Docker Desktop can make macOS directories and ports available across that VM boundary. The post advises checking which machine runs the runtime and which resources Docker exposes to it ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- The post cites Docker Engine security and Docker Desktop networking documentation in its references ([[sources/docker-engine-security]], [[sources/docker-desktop-networking]]).

## Version-specific claims

- The Docker Desktop architecture (Linux containers in a Linux VM on macOS) is stated without a version or date ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]). Treat it as time-sensitive.

## Related

- [[concepts/linux-container-isolation]]
- [[tools/gvisor]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
