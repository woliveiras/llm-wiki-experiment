A set of rules attached to a process that restricts what it can do in the environment where it already runs.

## Definition

A sandbox does not move the process to another machine or replace its operating system; it restricts what the process can do where it is already running. The OS checks each operation against the process's policy ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## What the blog says

- Allowed operations continue normally; denied ones fail while the process keeps running on the host ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- The policy can also apply to subprocesses the test starts ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- It keeps the laptop's shell, compilers, and SDKs available, and can allow reads outside the project while limiting writes to a few directories ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- It does not by itself create a second kernel or a fresh copy of the host ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- The host of a host sandbox is the laptop running the command ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- A host can also restrict the Firecracker process itself, combining host sandbox controls with a guest kernel boundary ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## Tensions and open questions

- The post contrasts the sandbox (narrow what the process reaches on the host) with containers and microVMs (give the process its own tools and files, expose only what is needed) without ranking them ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

> Maintainer note: "Policy" here is an OS-level rule set enforced by the kernel. It is related to, but not the same as, the agent-level [[concepts/permission-policy]] (allow, block, or ask on agent actions) from [[posts/human-approval-agent-workflows-evidence]]. An agent permission policy may be implemented on top of a process sandbox; the blog has not said so yet.

## Related

- [[concepts/system-call-mediation]]
- [[concepts/shared-host-resources]]
- [[concepts/linux-container]]
- [[concepts/permission-policy]]
- [[tools/codex]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
