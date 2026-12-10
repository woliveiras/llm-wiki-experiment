A process-scoped sandbox is a policy that applies to one launched process and to the descendants that keep its inheritance. Processes started outside that launch, such as editors, servers, and MCP servers, keep their own access.

## Definition

The sandbox is attached to the process Codex launches, not to the repository as a lasting state. A child process normally inherits the namespace and process restrictions, while an unrelated process does not. ([[posts/how-codex-sandboxes-local-commands]])

## What the blog says

- The sandbox is attached to the process Codex launches, not to the repository as a permanent state. ([[posts/how-codex-sandboxes-local-commands]])
- If `pnpm test` starts a test runner that starts another executable, that child normally inherits the applicable restrictions. Two unrelated processes do not share that relationship. ([[posts/how-codex-sandboxes-local-commands]])
- A process boundary blocks an action at execution time. A repository state can carry an effect into a later execution. ([[posts/how-codex-sandboxes-local-commands]])
- A sandboxed process can change a file in the workspace, such as a package script changing `node_modules`. A later process running under a different policy can read that file. ([[posts/how-codex-sandboxes-local-commands]])
- The post's example is a formatter started by the editor, which gets the editor's host permissions. Git may show a clean source diff when the changed package directory is ignored. ([[posts/how-codex-sandboxes-local-commands]])
- The post lists four separate boundaries: descendants of a Codex command, the editor and its terminal, long-running services, and local `stdio` MCP servers. ([[posts/how-codex-sandboxes-local-commands]])
- A development server started outside the sandbox keeps running after Codex finishes. Connecting to it can reach a service the sandbox never controlled. ([[posts/how-codex-sandboxes-local-commands]])
- Codex normally starts a local MCP server configured in `config.toml` as a separate process outside the shell sandbox. The server may read or write host resources according to its own process permissions. ([[posts/how-codex-sandboxes-local-commands]])
- The fact that every process uses the same repository does not place every process in the same sandbox. The post advises tracking which process holds a capability, what it can reach, and when it consumes the resource. ([[posts/how-codex-sandboxes-local-commands]])
- A host sandbox narrows what a process can reach in the environment it already runs in. It does not create a second kernel or a copy of the host. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])

## Tensions and open questions

> Maintainer note: The post hedges its descendant claim: the platform policy "should cover" the shell and inherited processes, but "the behavior of individual executables still depends on the backend." The post gives no table of which executables or backends keep the inheritance. Windows MXC is described as native process isolation, and the post does not say whether it keeps the same descendant rule.

> Maintainer note: The node_modules and formatter example is an illustration. The post does not report running it.

> Maintainer note: [[concepts/isolation-boundaries]] and [[posts/coding-agent-execution-boundaries]] already say a worktree does not isolate processes, ports, or services. This post adds the mechanism for a Codex command: the sandbox follows the launched process tree, so processes outside that tree keep host access.

> Maintainer note: The general post says a host sandbox policy "can also apply" to subprocesses. It does not name a backend, so it does not test the Codex post's backend hedge. Both views are kept on this page. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])

## Related

- [[concepts/permission-profile]]
- [[concepts/permission-versus-sandbox]]
- [[concepts/isolation-boundaries]]
- [[concepts/ambient-authority]]
- [[concepts/safe-execution]]
- [[tools/codex]]
- [[posts/how-codex-sandboxes-local-commands]]
- [[concepts/kernel-boundary]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
