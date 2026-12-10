Codex is OpenAI's coding agent, which the post cites for worktree-managed desktop chats and a container-based cloud product.

## What it is

OpenAI's coding agent, named by the post in two interfaces: Codex in the ChatGPT desktop app and Codex cloud. The post describes their behavior from OpenAI's documentation. ([[posts/why-git-worktrees-matter-coding-agents]])

## What the blog says

- Parallel Codex chats in the desktop app can run in managed Git worktrees. These start detached by default, and Codex can later create a branch or hand the work back to the local checkout. ([[posts/why-git-worktrees-matter-coding-agents]], [[sources/openai-codex-worktrees]])
- The managed worktrees are stored under `$CODEX_HOME/worktrees`. ([[posts/why-git-worktrees-matter-coding-agents]], [[sources/openai-codex-worktrees]])
- OpenAI's documentation warns that per-checkout dependencies and caches can use substantial disk space. ([[posts/why-git-worktrees-matter-coding-agents]], [[sources/openai-codex-worktrees]])
- Codex cloud creates a container, checks out the selected repository revision, runs setup, and then runs the agent there. ([[posts/why-git-worktrees-matter-coding-agents]], [[sources/openai-codex-cloud-environments]])
- The post uses Codex to show that one product can use different isolation boundaries across interfaces. ([[posts/why-git-worktrees-matter-coding-agents]])
- The author used Codex for 3D printing help. He first kept his printer, filament, and software details in a Codex project, then had Codex interview him to set the scope of an Agent Skill. The post does not say which Codex interface he used. ([[posts/ai-agent-3d-printing-creality-k2]], [[tools/k2-3d-printing-skill]])

- Codex local tasks run commands locally under platform-specific OS sandbox controls, with a separate approval policy. The post says both can be configured or deliberately bypassed, and that a local sandbox is not a container or VM. ([[posts/coding-agent-execution-boundaries]], [[sources/openai-codex-sandboxing]])
- Codex cloud runs in an OpenAI-managed isolated container with setup, network, secret, and caching policies. Setup and agent phases have different access. ([[posts/coding-agent-execution-boundaries]], [[sources/openai-codex-cloud-environments]])

## Version-specific claims

- The execution-model bullets above are the post's reading of OpenAI's documentation as checked on August 15, 2026. The post gives no product version.
- The worktree and cloud-container behavior above is as the post documented it on August 16, 2026. The post gives no product version. Product behavior may have changed since.

> Maintainer note: This wiki also holds OpenAI's sandbox documentation ([[sources/openai-codex-sandboxing]]). The worktree post does not discuss the sandbox, and it does not say whether a worktree-managed chat runs in that sandbox. That is not determined.

## Related

- [[posts/coding-agent-execution-boundaries]]
- [[tools/claude-code]]
- [[tools/cursor]]
- [[tools/github-copilot]]
- [[tools/git]]
- [[concepts/isolation-boundaries]]
- [[sources/openai-codex-sandboxing]]
- [[posts/why-git-worktrees-matter-coding-agents]]
- [[posts/ai-agent-3d-printing-creality-k2]]
- [[tools/k2-3d-printing-skill]]
