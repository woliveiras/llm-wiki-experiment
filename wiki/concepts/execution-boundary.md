The set of restrictions applied to one launched process and the descendants that inherit them, as opposed to every process that touches the same repository.

## Definition

A sandbox is attached to the process Codex launches, not to the repository as a permanent state; it follows descendants when the OS or backend applies the policy to them ([[posts/how-codex-sandboxes-local-commands]]).

## What the blog says

- If `pnpm test` starts a test runner that starts another executable, that child normally inherits the namespace and process restrictions ([[posts/how-codex-sandboxes-local-commands]]).
- Unrelated processes are not connected: the editor, terminal, and MCP server are siblings or independent hosts unless launched inside the same boundary ([[posts/how-codex-sandboxes-local-commands]]).
- Two distinct risks: a process boundary blocks actions at execution time; repository state can carry an effect across executions ([[posts/how-codex-sandboxes-local-commands]]).
- Example: a sandboxed install script modifies `node_modules`; a formatter later started by the editor runs with normal host permissions; Git may not show the change if `node_modules` is ignored ([[posts/how-codex-sandboxes-local-commands]]).
- Separate boundaries to track: descendants of a Codex command, the editor and its terminal, long-running services started outside the sandbox, and local `stdio` MCP servers ([[posts/how-codex-sandboxes-local-commands]]).
- Codex normally starts a configured MCP server as a separate process outside the shell sandbox; launching it with `codex sandbox` gives it an explicit profile ([[posts/how-codex-sandboxes-local-commands]]).
- Inspect an MCP server's executable, arguments, and environment before connecting it to a workspace ([[posts/how-codex-sandboxes-local-commands]]).
- A process tree does not by itself imply isolation; a parent can usually control a child unless a boundary restricts it ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## Tensions and open questions

- How individual executables behave under inheritance "still depends on the backend"; the post gives no per-backend list ([[posts/how-codex-sandboxes-local-commands]]).

> Maintainer note: The cross-execution risk (sandboxed write, unsandboxed read) is a time-shifted form of [[concepts/shared-host-resources]]: the writable workspace is the shared resource. This is synthesis.

> Maintainer note: [[posts/coding-agent-execution-boundaries]] (not ingested) likely covers overlapping ground; check when ingested.

## Related

- [[concepts/process-sandbox]]
- [[concepts/permission-profile]]
- [[concepts/shared-host-resources]]
- [[tools/codex]]
- [[posts/how-codex-sandboxes-local-commands]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
