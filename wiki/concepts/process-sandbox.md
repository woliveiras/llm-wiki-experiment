A policy attached to a running process that limits its file, network, and process operations on the host kernel, without moving it to another kernel or copying the host.

## Definition

- **Process sandbox:** rules that restrict what a process can do in the environment where it already runs ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- The operating system checks each operation against the process's policy. An allowed operation continues, and a denied one fails ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## What the blog says

- A host sandbox narrows what a process can reach. It does not create a second kernel or a fresh copy of the host ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- The shell, compilers, and SDKs on the developer's machine stay available. The policy can allow reads outside the project and limit writes to a few directories ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- The policy can also apply to subprocesses the test starts ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- The post contrasts this with containers and microVMs, where the workload can have its own tools and files and the host exposes only what the setup requires ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- Codex runs local commands in a host process sandbox by default. The OS applies the filesystem and network policy to the launched process and its descendants ([[posts/how-codex-sandboxes-local-commands]]).
- The sandbox covers the process relationship, not the repository. Unrelated processes that share a checkout, such as an editor's formatter, are not in the same boundary ([[posts/how-codex-sandboxes-local-commands]]).

## Tensions and open questions

- The post describes the sandbox model generically. It does not name a mechanism for any operating system, and it does not describe how strong the policy is in practice.
- The post planned to show Codex as an example of this model. The Codex details are in [[posts/how-codex-sandboxes-local-commands]], which now covers the policy's coverage of descendants and related processes ([[posts/how-codex-sandboxes-local-commands]]).
- How far a policy follows descendants depends on the backend, and individual executables may behave differently ([[posts/how-codex-sandboxes-local-commands]]). See [[concepts/execution-boundary-scope]].

> Maintainer note: Because the sandboxed process still shares the host kernel, the kernel is the component whose correctness the sandbox depends on. The post implies this but does not state it. This is my synthesis.

## Related

- [[concepts/linux-container-isolation]]
- [[concepts/resource-exposure]]
- [[concepts/execution-boundary-scope]]
- [[concepts/permission-profile]]
- [[concepts/execution-authority-accountability]]. Maintainer note: this link is my synthesis. A sandbox policy encodes who may do what without a person approving each action. The post does not make this connection.
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
