K2 3D Printing Skill is the author's open Agent Skill that gives an AI agent structured knowledge about the Creality K2 family, Creality Print, filaments, slicing, troubleshooting, and maintenance.

## What it is

An Agent Skill published at github.com/woliveiras/k2-3d-printing-skill, built with Codex from the author's requirements. Scope: FDM printing decisions around existing models; it does not teach 3D modeling or operate the printer. ([[posts/ai-agent-3d-printing-creality-k2]])

## What the blog says

- Main instructions route each task to references on printer identity across the K2 family, filament compatibility, STL/STEP/3MF/G-code inspection, orientation and supports, Creality Print settings, calibration and Preview, failure diagnosis, maintenance, and safety and evidence boundaries. ([[posts/ai-agent-3d-printing-creality-k2]])
- Optional read-only tools inspect 3MF projects and extract or compare embedded settings; they do not change the original file or send anything to the printer. ([[posts/ai-agent-3d-printing-creality-k2]])
- Helps identify settings inherited from another printer or slicer profile, and asks for the variables that change a decision (printer, nozzle, plate, material, visible surfaces, strength, dimensions, time budget, support tolerance). ([[posts/ai-agent-3d-printing-creality-k2]])
- Prefers official Creality sources; community posts are hypotheses only. ([[posts/ai-agent-3d-printing-creality-k2]])
- Self-contained: no paid service and no printer connection required. ([[posts/ai-agent-3d-printing-creality-k2]])

## Version-specific claims

- Installed with `npx skills add woliveiras/k2-3d-printing-skill`; optional tools need Python 3.10 or newer. No skill version given; as of 2026-08-21. ([[posts/ai-agent-3d-printing-creality-k2]])

## Related

- [[concepts/agent-skill]]
- [[concepts/diagnosis-first-experimentation]]
- [[tools/creality-k2]]
- [[tools/creality-print]]
- [[tools/skills-cli]]
- [[tools/codex]]
- [[sources/k2-3d-printing-skill-repository]]
- [[posts/ai-agent-3d-printing-creality-k2]]
