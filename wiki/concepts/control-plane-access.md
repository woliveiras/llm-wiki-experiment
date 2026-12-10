Control-plane access is authority to direct a runtime, such as a container daemon's API, rather than to run code inside one container. Whoever holds it can often create or change other workloads on the host.

## Definition

The authority to control the infrastructure that runs tasks. In the post's Docker example it is the Docker API behind `/var/run/docker.sock`. A holder can start privileged containers and mount host paths, so the boundary of the task container is not the boundary of the authority. ([[posts/coding-agent-execution-boundaries]])

## What the blog says

- Mounting `/var/run/docker.sock` gives a client the Docker API. On native rootful Docker Engine on Linux, that can amount to root-level host authority. ([[posts/coding-agent-execution-boundaries]])
- On Docker Desktop the daemon runs in a VM, so the host-privilege statement differs. A client can still control daemon-managed containers, images, networks, volumes, and host paths shared through Desktop. ([[posts/coding-agent-execution-boundaries]])
- Rootless Docker reduces the daemon's host privilege through a user namespace. The socket holder still has everything that rootless daemon and user can do. ([[posts/coding-agent-execution-boundaries]])
- A harness can create the task container first and withhold the socket afterward. Another `DOCKER_HOST`, control socket, or runtime API would reopen the same authority. ([[posts/coding-agent-execution-boundaries]])
- A Compose project name does not stop a daemon client from inspecting or changing other Compose projects. Naming helps coordination and cleanup, not authorization. ([[posts/coding-agent-execution-boundaries]])

## Tensions and open questions

> Maintainer note: The post's "pre-provision, then withhold" pattern is its recommendation. The post does not report testing it.

> Maintainer note: [[concepts/control-plane-replacement]] uses "control plane" for a governed gateway that sits between developers and model backends. This post uses the same term for the runtime's own management API. The two scopes differ, and the wiki keeps them separate.

## Related

- [[concepts/ambient-authority]]
- [[concepts/task-service-resources]]
- [[concepts/control-plane-replacement]]
- [[tools/docker]]
- [[posts/coding-agent-execution-boundaries]]
