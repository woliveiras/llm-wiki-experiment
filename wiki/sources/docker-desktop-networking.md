Docker Desktop documentation on networking and VM architecture.

## Reference

- Author or organization: Docker
- Title: Docker Desktop networking and VM architecture
- Venue, type, or date as listed: Official documentation; not dated
- URL as listed: <https://docs.docker.com/desktop/features/networking/>
- Also listed as: "Networking on Docker Desktop," Docker Desktop documentation, same URL. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])

## Cited by

- [[posts/coding-agent-execution-boundaries]] — listed under References ("Platform and virtualization boundaries"); not linked inline in the body. ([[posts/coding-agent-execution-boundaries]])
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]] — listed under References only. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])

## Used to support

- Probably the topology claim that Docker Desktop runs Linux containers in a shared VM and mediates ports and file sharing across it. ([[posts/coding-agent-execution-boundaries]])
- Probably the claims that Docker Desktop on a Mac runs Linux containers in a Linux VM and can expose macOS directories and ports across it, and that container `127.0.0.1` is not the host's (mapping inferred). ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])

> Maintainer note: the execution-boundaries post lists this source only under References, grouped by topic, and does not link it next to a claim. The mappings above are my inference from the post's text.

Related wiki pages:

- [[tools/docker]]
- [[concepts/container-boundary]]
- [[posts/coding-agent-execution-boundaries]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
