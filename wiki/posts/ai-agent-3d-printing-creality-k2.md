A post describing an Agent Skill the author built for his Creality K2 workflow, and why the skill stops short of replacing test prints on the real printer.

## Claim

An AI agent gives more useful 3D printing help when a structured Agent Skill holds the method, the references, and the evidence limits, instead of a project memory of setup facts. The skill turns a question into a smaller experiment. It does not print for the author and does not replace tests on the real printer. ([[posts/ai-agent-3d-printing-creality-k2]])

## Key points

- Models from MakerWorld, Creality Cloud, and Printables were often prepared for Bambu Lab printers and slicer profiles. Finding a good model did not mean its original settings could be used unchanged in Creality Print. ([[posts/ai-agent-3d-printing-creality-k2]])
- The author first kept 3D printing conversations in a Codex project. The project's memory held his printer, filaments, software, and preferences. The post says this helped but was not a repeatable method. ([[posts/ai-agent-3d-printing-creality-k2]], [[tools/codex]])
- The author moved the method into an Agent Skill so it would not stay inside one project. ([[posts/ai-agent-3d-printing-creality-k2]], [[concepts/agent-skills]])
- Codex interviewed the author to set the scope. The stated needs covered materials, preventive maintenance, failure troubleshooting, preparing existing models without learning 3D modeling, balancing speed and filament use, Creality Print settings, and explained trade-offs. ([[posts/ai-agent-3d-printing-creality-k2]])
- Official Creality manuals, service documentation, product information, and Creality Print resources rank first as sources. Filament advice should be checked against the exact material. Community posts can suggest a hypothesis but cannot prove that a setting works on the author's printer. ([[posts/ai-agent-3d-printing-creality-k2]])
- The skill is a router. Its main instructions load only the references a task needs. The reference subjects include printer differences across the K2 family, filaments, file inspection, orientation and supports, Creality Print, calibration, failure diagnosis, and maintenance. ([[posts/ai-agent-3d-printing-creality-k2]], [[tools/k2-3d-printing-skill]])
- Optional read-only tools inspect 3MF projects and extract or compare embedded settings. They do not modify the original file or send anything to the printer. They need Python 3.10 or newer; the instructions and references do not. ([[posts/ai-agent-3d-printing-creality-k2]], [[tools/k2-3d-printing-skill]])
- The example prompts favor diagnosis before change. For a failed print, the agent should identify likely causes first and not change several parameters at once, so each experiment shows which change mattered. ([[posts/ai-agent-3d-printing-creality-k2]])
- A Preview screenshot can support a review of the sliced layers. It cannot prove that the physical print will succeed. ([[posts/ai-agent-3d-printing-creality-k2]], [[tools/creality-print]])
- Maintenance advice depends on the exact physical model. A slicer profile is not enough evidence to identify hardware or apply a model-specific repair procedure. ([[posts/ai-agent-3d-printing-creality-k2]], [[tools/creality-k2]])
- The skill installs with `npx skills add woliveiras/k2-3d-printing-skill`. The post says it needs no paid service and no connection to the printer. ([[posts/ai-agent-3d-printing-creality-k2]], [[tools/skills-cli]])
- The author reports that he now starts from the model and the desired result, where before he searched again for each new model. The post gives no measurements for this change. ([[posts/ai-agent-3d-printing-creality-k2]])

## Concepts and tools

- [[concepts/agent-skills]]
- [[concepts/independent-oracle]]
- [[concepts/harness-engineering]]
- [[tools/k2-3d-printing-skill]]
- [[tools/skills-cli]]
- [[tools/creality-k2]]
- [[tools/creality-print]]
- [[tools/codex]]

## External sources cited

- [[sources/k2-3d-printing-skill-repository]]
- [[sources/makerworld]]
- [[sources/creality-cloud]]
- [[sources/printables]]
- [[sources/creality-support-wiki]]
- [[sources/skills-cli-docs]]

## Related posts

None of the ingested posts covers 3D printing or physical hardware.

> Maintainer note: The concept link to [[concepts/harness-engineering]] is this wiki's synthesis. The post does not use the word "harness." It describes a project-specific environment for an agent, which the harness concept also covers.

> Maintainer note: The post's frontmatter pubDate is 2026-08-21. The body gives no other dates. The post gives no versions for the K2, Creality Print, Codex, the skills CLI, or the skill repository.

> Maintainer note: The skill's contents (reference subjects, optional tools, install behavior) are the post's description. The repository was not fetched, so none of it is verified.

> Maintainer note: The post uses "CFS" and "K2 family" without defining them. This wiki keeps the post's wording and does not expand the abbreviation.

> Maintainer note: The Examples section gives prompt templates with placeholders such as [nozzle size]. They show the intended input. They are not tested outputs.

> Maintainer note: The author's account of the change in practice is self-reported. The post offers no measurements, and it does not claim better printed results.

> Maintainer note: The post does not say which Codex product or interface it used. The Codex tool page records what the post says and does not assume one.

> Maintainer note: The post links a retailer listing for the printer. No source page was created for it, following the wiki's practice for links that appear only in the body.
