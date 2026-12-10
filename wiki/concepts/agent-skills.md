An Agent Skill is a packaged set of instructions, references, and optional tools that an agent loads when a task matches the skill's purpose.

## Definition

A set of instructions, references, and optional tools that an AI agent can load when a task matches its purpose. The skill tells the agent what to inspect, which references to load, which questions matter, and where it must stop. ([[posts/ai-agent-3d-printing-creality-k2]])

## What the blog says

- A skill differs from project memory. Memory keeps facts about a user's setup and past conversations. A knowledge base gives the agent a repeatable method for a task. ([[posts/ai-agent-3d-printing-creality-k2]])
- The author made the method portable so it would not stay inside one project. ([[posts/ai-agent-3d-printing-creality-k2]])
- A skill avoids loading everything into every conversation. Its main instructions route to the references the current task needs. ([[posts/ai-agent-3d-printing-creality-k2]])
- A skill can include optional tools. The post's tools are read-only and do not modify the original file. ([[posts/ai-agent-3d-printing-creality-k2]])
- Once installed, an agent that supports Agent Skills can load the skill when a request mentions the skill's subject terms. ([[posts/ai-agent-3d-printing-creality-k2]])
- The skill's source policy ranks official documentation first. Community material can suggest a hypothesis but is not treated as proof for a specific machine or material. ([[posts/ai-agent-3d-printing-creality-k2]])

## Tensions and open questions

> Maintainer note: The post does not say how the agent decides to load a skill beyond matching the request's wording. It does not name the agents that support Agent Skills. Not determined from this post.

> Maintainer note: The post reports practical benefit from the author's own use. It does not evaluate the skill against a baseline, so the effect on print results is not established.

> Maintainer note: The wiki already holds OpenAI's documentation on Agent Skills in Codex ([[sources/openai-codex-skills]]). The K2 post does not cite it, so this page does not treat it as the post's source for the format.

> Maintainer note: The hype-check post lists skills among a harness's parts ([[posts/hype-check-on-loop-engineering]]). That is a different post's framing, and it is not restated here as this post's claim.

## Related

- [[tools/k2-3d-printing-skill]]
- [[tools/skills-cli]]
- [[tools/codex]]
- [[concepts/harness-engineering]]
- [[concepts/independent-oracle]]
- [[sources/openai-codex-skills]]
- [[posts/ai-agent-3d-printing-creality-k2]]
