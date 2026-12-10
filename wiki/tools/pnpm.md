pnpm is a JavaScript package manager. The post uses it in the `pnpm install` and `pnpm dev` examples to show that installing dependencies crosses several boundaries.

## What it is

A Node.js package manager. The post cites its supply-chain security, build-settings, and Git-worktree documentation. ([[posts/coding-agent-execution-boundaries]])

## What the blog says

- `pnpm install` reaches the registry, the package store, project hooks, approved dependency build scripts, credentials, and `node_modules`. ([[posts/coding-agent-execution-boundaries]])
- A package installation does not universally run every dependency lifecycle script. pnpm's build behavior depends on its version and configuration. ([[posts/coding-agent-execution-boundaries]])
- Project hooks and explicitly approved builds can still run during install, and later build or test commands run downloaded third-party code. ([[posts/coding-agent-execution-boundaries]])
- Installation is both a state-management operation and a software-trust decision. ([[posts/coding-agent-execution-boundaries]])
- The duplication post runs a dependency one-off with `pnpm dlx jscpd@5` and checks which version resolves before reporting results. ([[posts/turning-unknown-duplication-into-solid-architecture]])

## Version-specific claims

- The post says "current pnpm behavior" without naming a version. Not verified here, since the web was not fetched.

## Related

- [[concepts/coordination-versus-containment]]
- [[tools/docker]]
- [[posts/coding-agent-execution-boundaries]]
- [[tools/jscpd]]
- [[posts/turning-unknown-duplication-into-solid-architecture]]
