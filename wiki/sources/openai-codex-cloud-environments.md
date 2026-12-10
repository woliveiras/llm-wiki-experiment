OpenAI's Codex documentation page on cloud environments.

## Reference

- Author or organization: OpenAI
- Title: Codex cloud environments
- Venue, type, or date as listed: Product documentation; not dated (checked by the author August 16, 2026)
- URL as listed: <https://developers.openai.com/codex/cloud/environments/>
- The buying guide lists the title "Cloud environments" at <https://learn.chatgpt.com/docs/environments/cloud-environments>, product documentation accessed November 25, 2026.

## Cited by

- [[posts/why-git-worktrees-matter-coding-agents]] — linked in the body next to the claim it supports and listed under References. ([[posts/why-git-worktrees-matter-coding-agents]])
- [[posts/coding-agent-execution-boundaries]] — linked in the agent execution-model table at a different URL, <https://learn.chatgpt.com/docs/environments/cloud-environment>, and listed under References ("checked August 15, 2026"). ([[posts/coding-agent-execution-boundaries]])
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]] — listed under References only. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])

## Used to support

- A Codex cloud chat creates a container, checks out the repository revision, runs setup, and executes the agent there. ([[posts/why-git-worktrees-matter-coding-agents]])
- Codex cloud uses an OpenAI-managed isolated container with setup, network, secret, and caching policies; setup and agent phases have different access, and a container does not mean absolute containment. ([[posts/coding-agent-execution-boundaries]])
- Codex offers cloud execution as one of its surfaces. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])

> Maintainer note: the execution-boundaries post links <https://learn.chatgpt.com/docs/environments/cloud-environment>, while the worktree post linked <https://developers.openai.com/codex/cloud/environments/>. I treated them as one document because the titles match; this is unverified.

> Maintainer note: merged by matching title and vendor; the URL differs from the one first recorded, which is unverified as the same document.

Related wiki pages:

- [[tools/codex]]
- [[concepts/isolation-boundaries]]
- [[posts/coding-agent-execution-boundaries]]
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]
