A personal build story (2026-08-21) about turning Codex project memory into a portable Agent Skill that helps the author learn 3D printing with a Creality K2.

## Claim

The author built the K2 3D Printing Skill so an AI agent can move him from a question to a better-informed physical experiment, without researching the same subject from scratch each time. The skill routes each task to on-demand references and stops where physical validation is required; it does not print, replace test prints, or produce a perfect profile. ([[posts/ai-agent-3d-printing-creality-k2]])

## Key points

- Motivation: many downloaded models were prepared for Bambu Lab printers and slicer profiles, so their settings could not be reused unchanged in Creality Print on a K2. ([[posts/ai-agent-3d-printing-creality-k2]])
- The author first kept 3D printing conversations in a Codex project, which accumulated setup facts (printer, filaments, software, preferences). ([[posts/ai-agent-3d-printing-creality-k2]])
- "Project memory and a knowledge base solve different problems": memory keeps setup facts, while a knowledge base gives a repeatable method. He wanted the method portable, so he made it an Agent Skill. See [[concepts/agent-skill]]. ([[posts/ai-agent-3d-printing-creality-k2]])
- Scope came from Codex interviewing him: materials, preventive maintenance, troubleshooting, preparing existing models (no 3D modeling yet), speed vs filament vs quality, finding Creality Print settings, and explained trade-offs instead of unexplained numbers. ([[posts/ai-agent-3d-printing-creality-k2]])
- Source priority: official Creality manuals, service docs, product information, and Creality Print resources first; filament advice checked against the exact material; community posts only as hypotheses, not proof. ([[posts/ai-agent-3d-printing-creality-k2]])
- The main instructions act as a router that loads only the references a task needs (materials, slicing and Preview, Creality Print, failure diagnosis, maintenance). See [[concepts/context-engineering]]. ([[posts/ai-agent-3d-printing-creality-k2]])
- Optional read-only tools inspect 3MF projects and extract or compare embedded settings; they do not modify files or send anything to the printer. ([[posts/ai-agent-3d-printing-creality-k2]])
- Good prompts give the physical setup, the artifact, and the desired result; the post gives six example prompts (adapting a model, orientation and supports, quality/time/filament, failed print, Preview review, maintenance checklist). ([[posts/ai-agent-3d-printing-creality-k2]])
- Failed prints follow a diagnosis-first workflow that changes one parameter at a time. See [[concepts/diagnosis-first-experimentation]]. ([[posts/ai-agent-3d-printing-creality-k2]])
- Evidence limits: a Preview screenshot cannot prove a print will succeed, and a slicer profile is not enough evidence to identify hardware for a model-specific repair. ([[posts/ai-agent-3d-printing-creality-k2]])
- The agent removes search overhead, but the printer remains where "the hypothesis meets the plastic." ([[posts/ai-agent-3d-printing-creality-k2]])

## Concepts and tools

- [[concepts/agent-skill]]
- [[concepts/context-engineering]]
- [[concepts/diagnosis-first-experimentation]]
- [[tools/k2-3d-printing-skill]]
- [[tools/creality-k2]]
- [[tools/creality-print]]
- [[tools/codex]]
- [[tools/skills-cli]]

## External sources cited

- [[sources/k2-3d-printing-skill-repository]]
- [[sources/makerworld]]
- [[sources/creality-cloud]]
- [[sources/printables]]
- [[sources/creality-support-wiki]]
- [[sources/skills-cli-docs]]

## Related posts

- [[posts/hype-check-on-loop-engineering]] — lists skills as part of the agent harness and as a precursor of loop engineering. (maintainer link; neither post links the other)

> Maintainer note: this is the first ingested post outside software development; it shares only Codex and the skills idea with earlier posts. It does not link any earlier post, and the Related link above is my inference. The post also links a Creality K2 Combo product page (Amazon short link) inline, which is not in References and has no source page.
