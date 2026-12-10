OpenAI documentation on Codex cloud environments, cited by the post for the container-based cloud agent.

## Reference

- Author or organization: OpenAI
- Title: _Codex cloud environments_
- URL: https://developers.openai.com/codex/cloud/environments/
- Date: not listed by the post
- Document type and editorial status: vendor documentation (as listed); not further verified

## Cited by

- [[posts/why-git-worktrees-matter-coding-agents]] (References section; the body cites it for the container and checkout behavior)
- [[posts/coding-agent-execution-boundaries]] (inline, in the table of coding-agent execution models, linked at https://learn.chatgpt.com/docs/environments/cloud-environment for Codex cloud)
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]] (References list only, at learn.chatgpt.com/docs/environments/cloud-environments, a different address from this page's)

## Used to support

- The post's description of Codex cloud: an OpenAI-managed isolated container with setup, network, secret, and caching policies. The body says setup and agent phases have different access.
- A cloud chat creates a container, checks out the selected revision, runs setup, and executes the agent there.

> Maintainer note: The coding-agent post links this document at a learn.chatgpt.com address, while this page records a developers.openai.com address. The wiki cannot tell from the posts whether these are one document or a moved page. Not checked, since the web was not fetched.

> Maintainer note: The cost post lists this document at a learn.chatgpt.com address with the plural "cloud-environments". The coding-agent post uses the singular. Neither matches the developers.openai.com address recorded on this page. Not reconciled; see [[sources/openai-codex-worktrees]].

