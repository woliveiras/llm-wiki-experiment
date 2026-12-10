Codex is OpenAI's coding agent, which the post cites for worktree-managed desktop chats and a container-based cloud product.

## What it is

OpenAI's coding agent, named by the post in two interfaces: Codex in the ChatGPT desktop app and Codex cloud. The post describes their behavior from OpenAI's documentation. ([[posts/why-git-worktrees-matter-coding-agents]])

## What the blog says

- Parallel Codex chats in the desktop app can run in managed Git worktrees. These start detached by default, and Codex can later create a branch or hand the work back to the local checkout. ([[posts/why-git-worktrees-matter-coding-agents]], [[sources/openai-codex-worktrees]])
- The managed worktrees are stored under `$CODEX_HOME/worktrees`. ([[posts/why-git-worktrees-matter-coding-agents]], [[sources/openai-codex-worktrees]])
- OpenAI's documentation warns that per-checkout dependencies and caches can use substantial disk space. ([[posts/why-git-worktrees-matter-coding-agents]], [[sources/openai-codex-worktrees]])
- Codex cloud creates a container, checks out the selected repository revision, runs setup, and then runs the agent there. ([[posts/why-git-worktrees-matter-coding-agents]], [[sources/openai-codex-cloud-environments]])
- The post uses Codex to show that one product can use different isolation boundaries across interfaces. ([[posts/why-git-worktrees-matter-coding-agents]])

## Version-specific claims

- The worktree and cloud-container behavior above is as the post documented it on August 16, 2026. The post gives no product version. Product behavior may have changed since.

> Maintainer note: This wiki also holds OpenAI's sandbox documentation ([[sources/openai-codex-sandboxing]]). The worktree post does not discuss the sandbox, and it does not say whether a worktree-managed chat runs in that sandbox. That is not determined.

## Related

- [[tools/claude-code]]
- [[tools/cursor]]
- [[tools/github-copilot]]
- [[tools/git]]
- [[concepts/isolation-boundaries]]
- [[sources/openai-codex-sandboxing]]
- [[posts/why-git-worktrees-matter-coding-agents]]
