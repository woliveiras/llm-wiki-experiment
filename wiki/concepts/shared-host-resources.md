The resources a setup leaves reachable from an isolated workload (mounts, ports, credentials, registries), which decide what isolation actually achieves.

## Definition

For each resource a workload needs, the question is whether it is allowed directly, mounted, copied, or denied, and what remains shared, including writes and network connections ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## What the blog says

- Examples of resources to decide on: an SDK, checkout, fixture, package registry, or credential ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- Mounting the checkout gives a test direct access to the host-backed file; a copy or read-only mount changes what a write can affect ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- A writable host share, a forwarded port, or a mounted credential can let a workload reach beyond a VM ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- To find where a path or connection leads in Docker Desktop, check which machine runs the runtime and what Docker exposes to it ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

> Maintainer note: This page names the post's central practical lesson; the post itself does not use the phrase "shared host resources".

## Tensions and open questions

- None stated in the post.

## Related

- [[concepts/process-sandbox]]
- [[concepts/linux-container]]
- [[concepts/virtual-machine-isolation]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
