Dev Containers is a specification (with VS Code support) for defining a containerized development environment through `devcontainer.json`.

## What it is

The Development Container specification can define either a bind-mounted worktree or a clone inside the environment, and VS Code supports local mounts and container-volume clones. ([[posts/coding-agent-execution-boundaries]])

## What the blog says

- `devcontainer.json` "remains environment orchestration": its mounts, capabilities, features, extensions, lifecycle commands, and forwarded credentials determine the effective boundary. ([[posts/coding-agent-execution-boundaries]])
- Bind-mounted worktree vs in-environment clone: immediate host diffs and reuse of objects versus no writable host source mount, self-contained Git metadata, VM-native storage, and an explicit export workflow. ([[posts/coding-agent-execution-boundaries]])
- Development-container tooling can reuse local Git credential helpers, so authority is present without a stored secret. See [[concepts/boundary-collapse]]. ([[posts/coding-agent-execution-boundaries]])

## Version-specific claims

- None dated; the post does not give a specification or VS Code version.

## Related

- [[tools/docker]]
- [[concepts/container-boundary]]
- [[concepts/boundary-collapse]]
- [[sources/dev-containers-spec]]
- [[sources/vscode-devcontainers]]
- [[sources/vscode-devcontainer-nonroot-user]]
- [[sources/vscode-devcontainer-git-credentials]]
- [[sources/claude-code-devcontainer]]
- [[posts/coding-agent-execution-boundaries]]
