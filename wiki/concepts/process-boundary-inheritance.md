Process boundary inheritance is the rule that a sandbox follows the launched process and its descendants, not the repository, so unrelated processes and later executions sit outside it.

## Definition

The sandbox "is attached to the process Codex launches," not to the repository as a permanent state. Descendants normally inherit namespace and process restrictions; sibling or independent processes do not. ([[posts/how-codex-sandboxes-local-commands]])

## What the blog says

- If `pnpm test` starts a test runner that starts another executable, the child normally inherits the restrictions, though individual executables' behavior still depends on the backend. ([[posts/how-codex-sandboxes-local-commands]])
- Two risks differ: a process boundary blocks an action at execution time, while repository state can carry an effect across executions to a process with different permissions. ([[posts/how-codex-sandboxes-local-commands]])
- Example: a sandboxed install script modifies `node_modules` in the checkout; a formatter the editor starts next runs with the editor's host permissions, and Git may show no change if `node_modules` is ignored. ([[posts/how-codex-sandboxes-local-commands]])
- Outside the Codex command sandbox: the editor and its terminal (formatters, language servers, debuggers), long-running services started outside it, and local `stdio` MCP servers. ([[posts/how-codex-sandboxes-local-commands]])
- "The fact that every process uses the same repository does not place every process in the same sandbox." Track which process holds a capability, what it reaches, and when resources are consumed. ([[posts/how-codex-sandboxes-local-commands]])
- Process groups and sessions associate related processes but "do not automatically imply isolation": processes in one tree can have different credentials or policies, and a parent can usually control a child unless a boundary restricts it. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])

## Tensions and open questions

> Maintainer note: [[posts/why-git-worktrees-matter-coding-agents]] and [[posts/coding-agent-execution-boundaries]] note that a worktree shares processes, ports, and services. This post makes the parallel point for sandboxes: sharing a checkout does not share a boundary, in either direction.

> Maintainer note: the concept name is mine; the post has no single term for it.

## Related

- [[concepts/process-sandbox]]
- [[concepts/isolation-boundaries]]
- [[concepts/boundary-collapse]]
- [[tools/model-context-protocol]]
- [[tools/codex]]
- [[posts/how-codex-sandboxes-local-commands]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
