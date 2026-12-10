The host resources a setup makes available to a workload, such as directories, ports, network routes, and credentials, and what remains shared as a result.

## Definition

- The post's central check: for each resource a workload needs, decide whether it is allowed directly, mounted, copied, or denied, and then ask what stays shared, including writes and network connections ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## What the blog says

- A writable mount lets a write reach the host directory. A copy or read-only mount changes what a write can affect ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- A forwarded port can expose a host service ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- A mounted credential can let the workload authenticate beyond the boundary it runs in ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- A writable host share in a VM can carry changes back to the host ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- A VM can start from a fresh filesystem with no host mounts, which removes these shared paths unless the setup adds them back ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## Tensions and open questions

- The post's list of resources (directories, ports, credentials, and network routes) is illustrative and not exhaustive ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

> Maintainer note: This page is my synthesis. The post presents the check as a conclusion, and I have grouped its examples under one question so that each setup can be compared on the same terms.

## Related

- [[concepts/process-sandbox]]
- [[concepts/linux-container-isolation]]
- [[concepts/microvm-isolation]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
