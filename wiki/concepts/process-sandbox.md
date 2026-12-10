A set of rules attached to a process that restricts what it can do in the environment where it already runs.

## Definition

A sandbox does not move the process to another machine or replace its operating system; it restricts what the process can do where it is already running. The OS checks each operation against the process's policy ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## What the blog says

- Allowed operations continue normally; denied ones fail while the process keeps running on the host ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- The policy can also apply to subprocesses the test starts ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- It keeps the laptop's shell, compilers, and SDKs available, and can allow reads outside the project while limiting writes to a few directories ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- It does not by itself create a second kernel or a fresh copy of the host ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- The host of a host sandbox is the laptop running the command ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- Codex runs sandboxed commands by default in a host process sandbox, with Seatbelt on macOS, Bubblewrap on Linux, and MXC on compatible Windows devices ([[posts/how-codex-sandboxes-local-commands]]).
- A sandbox is attached to a launched process and its inheriting descendants, not to the repository; sibling processes such as the editor stay outside ([[posts/how-codex-sandboxes-local-commands]]).
- A host can also restrict the Firecracker process itself, combining host sandbox controls with a guest kernel boundary ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- For a one-file agent task, a process sandbox policy can restrict file access to the input copy and output directory; check that it covers child commands and network access, since the working directory alone enforces neither ([[posts/running-a-bot-without-access-to-personal-files]]).

## Tensions and open questions

- The post contrasts the sandbox (narrow what the process reaches on the host) with containers and microVMs (give the process its own tools and files, expose only what is needed) without ranking them ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

> Maintainer note: "Policy" here is an OS-level rule set enforced by the kernel. It is related to, but not the same as, the agent-level [[concepts/permission-policy]] (allow, block, or ask on agent actions) from [[posts/human-approval-agent-workflows-evidence]]. An agent permission policy may be implemented on top of a process sandbox; the blog has not said so yet.

> Maintainer note: [[posts/how-codex-sandboxes-local-commands]] now separates the two layers explicitly for Codex: a [[concepts/permission-profile]] is enforced as the OS sandbox, while an [[concepts/approval-policy]] only decides authorization and does not change the sandbox ([[posts/how-codex-sandboxes-local-commands]]).

## Related

- [[concepts/system-call-mediation]]
- [[concepts/shared-host-resources]]
- [[concepts/linux-container]]
- [[concepts/permission-policy]]
- [[concepts/permission-profile]]
- [[concepts/approval-policy]]
- [[concepts/execution-boundary]]
- [[concepts/agent-harness]]
- [[tools/codex]]
- [[tools/seatbelt]]
- [[tools/bubblewrap]]
- [[tools/microsoft-execution-container]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
- [[posts/how-codex-sandboxes-local-commands]]
- [[concepts/task-scoped-access]]
