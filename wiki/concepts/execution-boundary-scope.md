The set of processes that a given sandbox policy covers, which depends on the process relationship and the backend, not on the repository they share.

## Definition

- **Execution boundary scope:** the processes that a policy applies to at the moment they perform an operation. A sandbox attached to a launched command covers that command and its descendants where the backend keeps the policy ([[posts/how-codex-sandboxes-local-commands]]).
- The sandbox does not belong to the repository. Two unrelated processes that touch the same checkout are not in the same boundary unless they are launched inside it ([[posts/how-codex-sandboxes-local-commands]]).

## What the blog says

- If `pnpm test` starts a test runner, and that runner starts another executable, the child normally inherits the applicable restrictions ([[posts/how-codex-sandboxes-local-commands]]).
- The behavior of individual executables still depends on the backend ([[posts/how-codex-sandboxes-local-commands]]).
- A process boundary blocks an action at execution time. A repository state can carry an effect into a later execution ([[posts/how-codex-sandboxes-local-commands]]).
- A sandboxed install script can modify `node_modules` in the checkout. The script may not be able to write outside the workspace, but a later unsandboxed formatter reads the modified package with the editor's host permissions ([[posts/how-codex-sandboxes-local-commands]]).
- Ignored files can hide that change from `git diff`, so the source diff can look clean while executable code has changed ([[posts/how-codex-sandboxes-local-commands]]).
- The post lists four processes that need a separate boundary: descendants of a Codex command, the editor and its terminal, long-running services started outside the sandbox, and local `stdio` MCP servers ([[posts/how-codex-sandboxes-local-commands]]).
- A development server started outside the sandbox keeps running after Codex finishes, and a connection to it can reach a service the policy never controlled ([[posts/how-codex-sandboxes-local-commands]]).
- A local MCP server configured in `config.toml` normally starts outside the shell sandbox. It may read or write host resources according to its own process permissions, even if a test command's profile denies that access ([[posts/how-codex-sandboxes-local-commands]]).

## Tensions and open questions

- The post says which processes keep the inheritance in general terms, but it does not name the executables that break it ([[posts/how-codex-sandboxes-local-commands]]).
- The post says the editor's processes keep the user's host access. It does not describe how a user would confine an editor-launched process, if that is possible ([[posts/how-codex-sandboxes-local-commands]]).

> Maintainer note: My synthesis. The static view of which resources a setup exposes is in [[concepts/resource-exposure]]. This page adds the time dimension and the process relationship. The "repository carries effects" case is the post's own example, grouped here by me.

## Related

- [[concepts/process-sandbox]]
- [[concepts/resource-exposure]]
- [[concepts/least-privilege-boundary]]
- [[tools/codex]]
- [[posts/how-codex-sandboxes-local-commands]]
