The OCI Runtime Specification's Linux-specific configuration document.

## Reference

- Author or organization: Open Container Initiative
- Title: OCI Runtime Specification: Linux-specific configuration
- Venue, type, or date as listed: Specification on GitHub (main branch); not dated
- URL as listed: <https://github.com/opencontainers/runtime-spec/blob/main/config-linux.md>

## Cited by

- [[posts/coding-agent-execution-boundaries]] — linked in the body next to the claim it supports and listed under References. ([[posts/coding-agent-execution-boundaries]])

## Used to support

- Gives a more accurate mental model than "the code is isolated in Docker": a runtime assembles PID, mount, network, and user namespaces, capabilities, cgroups, and seccomp. ([[posts/coding-agent-execution-boundaries]])
- OCI permits a namespace to be inherited when its type is absent from the configuration. ([[posts/coding-agent-execution-boundaries]])

Related wiki pages:

- [[concepts/container-boundary]]
- [[tools/docker]]
- [[posts/coding-agent-execution-boundaries]]
