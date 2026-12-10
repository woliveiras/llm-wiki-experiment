Open-source microVM technology that uses Linux KVM and a minimal virtual machine monitor.

## What it is

An open-source virtualization technology built for secure, multi-tenant container and function-based services ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## What the blog says

- Uses Linux KVM to execute guest code and a VMM that provides only the devices a workload needs ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- The guest has its own kernel; the Firecracker process on the host manages lifecycle and virtual devices ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- The host can restrict the Firecracker process too, combining host sandbox controls with the guest kernel boundary ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## Version-specific claims

- None given; the post cites the 2020 NSDI paper and the project's design document without a release version ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## Related

- [[concepts/virtual-machine-isolation]]
- [[concepts/process-sandbox]]
- [[sources/agache-2020-firecracker-nsdi]]
- [[sources/firecracker-design]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
