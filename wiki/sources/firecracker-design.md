The Firecracker design document.

## Reference

- Author or organization: Firecracker project
- Title: Firecracker design
- Venue, type, or date as listed: Design document on GitHub (main branch); not dated
- URL as listed: <https://github.com/firecracker-microvm/firecracker/blob/main/docs/design.md>
- The isolation post lists it as "Firecracker Design," project design documentation, same URL. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])

## Cited by

- [[posts/coding-agent-execution-boundaries]] — listed under References ("Platform and virtualization boundaries"); not linked inline in the body. ([[posts/coding-agent-execution-boundaries]])
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]] — listed under References only. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])

## Used to support

- Probably the claim that Firecracker is a Linux/KVM microVM implementation for Linux guests, not a drop-in option on every OS. ([[posts/coding-agent-execution-boundaries]])
- Probably the description of a VMM that provides only the devices a workload needs, and a host process that manages lifecycle and devices (mapping inferred). ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])

> Maintainer note: the execution-boundaries post lists this source only under References, grouped by topic, and does not link it next to a claim. The mappings above are my inference from the post's text.

Related wiki pages:

- [[tools/firecracker]]
- [[posts/coding-agent-execution-boundaries]]
- [[concepts/virtual-machine-boundary]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
