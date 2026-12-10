The OCI Runtime Specification's Linux-specific configuration document.

## Reference

- Author or organization: Open Container Initiative
- Title: OCI Runtime Specification: Linux-specific configuration
- Venue, type, or date as listed: Specification on GitHub (main branch); not dated
- URL as listed: <https://github.com/opencontainers/runtime-spec/blob/main/config-linux.md>
- Also cited as: Open Container Initiative, "Linux Container Configuration," OCI Runtime Specification, version 1.3.0, published November 4, 2025, <https://github.com/opencontainers/runtime-spec/blob/v1.3.0/config-linux.md> ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])

## Cited by

- [[posts/coding-agent-execution-boundaries]] — linked in the body next to the claim it supports and listed under References. ([[posts/coding-agent-execution-boundaries]])
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]] — the v1.3.0 tag of the same document, listed under References only. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])

## Used to support

- Gives a more accurate mental model than "the code is isolated in Docker": a runtime assembles PID, mount, network, and user namespaces, capabilities, cgroups, and seccomp. ([[posts/coding-agent-execution-boundaries]])
- OCI permits a namespace to be inherited when its type is absent from the configuration. ([[posts/coding-agent-execution-boundaries]])
- Probably the container setup description: namespaces, mounts, seccomp, and cgroups configured at setup time. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])

> Maintainer note: merged the v1.3.0-tagged URL into this page because it is the same `config-linux.md` document; the earlier post linked the `main` branch with no version. The mapping for the isolation post is my inference.

Related wiki pages:

- [[concepts/container-boundary]]
- [[tools/docker]]
- [[posts/coding-agent-execution-boundaries]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
