OCI runtime specification page for Linux-specific configuration, which the post cites for how a runtime combines namespaces, mounts, devices, capabilities, and resource limits.

## Reference

- Author or organization: Open Container Initiative
- Title: _OCI Runtime Specification: Linux-specific configuration_
- URL: https://github.com/opencontainers/runtime-spec/blob/main/config-linux.md
- Date: not listed by the post
- Document type and editorial status: industry specification on GitHub (as listed); not further verified

## Cited by

- [[posts/coding-agent-execution-boundaries]] (inline, in the section on the container as a configured set of boundaries)

## Used to support

- The claim that OCI lets a namespace be inherited when its type is absent from the configuration.
- The claim that mounts, devices, capabilities, and resource limits are explicit settings, so the effective boundary is the configured combination.
