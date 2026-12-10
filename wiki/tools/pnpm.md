pnpm is a JavaScript package manager used in the execution-boundaries post's example commands and supply-chain example, and in the clone-review post to run jscpd via `pnpm dlx`.

## What it is

The post's example project runs `pnpm install`, `pnpm dev`, `pnpm db:migrate`, and `pnpm test`. ([[posts/coding-agent-execution-boundaries]])

## What the blog says

- `pnpm install` may touch the registry network, package store, project hooks, approved dependency build scripts, credentials, and `node_modules`. ([[posts/coding-agent-execution-boundaries]])
- Installation does not universally execute every dependency lifecycle script, but project hooks and approved builds can, and later build or test commands run downloaded code anyway. ([[posts/coding-agent-execution-boundaries]])
- Installation is both a state-management operation and a software-trust decision. ([[posts/coding-agent-execution-boundaries]])
- Shared writable package caches trade warm-start speed for a larger trust boundary and cross-task state. ([[posts/coding-agent-execution-boundaries]])
- The clone-review post runs jscpd through `pnpm dlx jscpd@5` and checks the resolved version with `pnpm dlx jscpd@5 --version` before analysis. See [[tools/jscpd]]. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- Used as an example of process inheritance: if `pnpm test` starts a test runner that starts another executable, the child normally inherits Codex's sandbox restrictions. ([[posts/how-codex-sandboxes-local-commands]])

## Version-specific claims

- "Current pnpm behavior" controls dependency builds according to version and configuration, as of around 2026-08-15; no pnpm version is given. ([[posts/coding-agent-execution-boundaries]])
- The clone-review post (2026-08-31) reports that `jscpd@5` resolved to `5.1.0` through `pnpm dlx`; no pnpm version is given. ([[posts/turning-unknown-duplication-into-solid-architecture]])

## Related

- [[concepts/coordination-vs-containment]]
- [[concepts/worktree-isolation]]
- [[sources/pnpm-supply-chain-security]]
- [[sources/pnpm-build-settings]]
- [[sources/pnpm-git-worktrees]]
- [[posts/coding-agent-execution-boundaries]]
- [[tools/jscpd]]
- [[sources/pnpm-dlx-docs]]
- [[posts/turning-unknown-duplication-into-solid-architecture]]
- [[posts/how-codex-sandboxes-local-commands]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
