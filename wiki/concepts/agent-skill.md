An Agent Skill is a packaged set of instructions, references, and optional tools that an AI agent loads when a task matches its purpose.

## Definition

"A set of instructions, references, and optional tools" an agent can load when a task matches its purpose. Instead of putting everything into every conversation, the skill tells the agent what to inspect, which references to load, which questions matter, and where to stop because physical validation is required. ([[posts/ai-agent-3d-printing-creality-k2]])

## What the blog says

- Skills are listed as part of an agent harness, next to repo instructions, hooks, and MCP servers, and the author's own harness includes them. ([[posts/hype-check-on-loop-engineering]])
- Skills are one of the practices loop engineering matured through. ([[posts/hype-check-on-loop-engineering]])
- Project memory and a skill solve different problems: memory keeps facts about a setup and past conversations; a knowledge base gives a repeatable method. A skill makes the method portable instead of trapped in one project. ([[posts/ai-agent-3d-printing-creality-k2]])
- The K2 skill's main instructions work as a router that loads only the references a task needs, rather than placing the whole library in every conversation. ([[posts/ai-agent-3d-printing-creality-k2]])
- A skill can bundle optional read-only tools (here, 3MF inspection) that do not modify files or act on external devices. ([[posts/ai-agent-3d-printing-creality-k2]])
- A skill can encode a source hierarchy (official documentation over community posts) and explicit evidence boundaries. ([[posts/ai-agent-3d-printing-creality-k2]])
- Installed with `npx skills add <owner>/<repo>` via the skills CLI; an agent that supports Agent Skills loads it when a request mentions its subjects. See [[tools/skills-cli]]. ([[posts/ai-agent-3d-printing-creality-k2]])

## Tensions and open questions

> Maintainer note: the hype check treats skills as harness ingredients for coding agents; the 3D printing post uses one as a domain knowledge base outside coding. Both fit the same definition. Neither post explains how an agent decides a request "matches" a skill.

## Related

- [[concepts/agent-harness]]
- [[concepts/context-engineering]]
- [[tools/k2-3d-printing-skill]]
- [[tools/skills-cli]]
- [[tools/codex]]
- [[sources/openai-codex-agent-skills]]
- [[posts/ai-agent-3d-printing-creality-k2]]
- [[posts/hype-check-on-loop-engineering]]
