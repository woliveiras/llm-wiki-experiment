# pilot20-opus ingest-16

- Model: `claude-opus-5-5`
- Started (UTC): 2026-12-10T10:38:27.620Z
- Last message (UTC): 2026-12-10T10:41:47.882Z

## Prompt

````text
You are the maintainer of an LLM wiki at <RUNS>/pilot20-opus/llm-wiki. Read <RUNS>/pilot20-opus/llm-wiki/AGENTS.md first and follow it exactly. You have no memory of previous sessions; the wiki itself is your memory.

Operation: ingest ONE source, the blog post <RUNS>/pilot20-opus/src/content/blog/how-process-sandboxes-containers-and-microvms-isolate-code.mdx. Use today's date 2026-12-10 in the log.

Rules: write only inside llm-wiki/. Do not run git. Do not fetch the web. Do not modify the post.

When finished, reply with: pages created (paths), pages updated (paths), anything you found ambiguous or hard to decide, and any schema change you would propose. Keep the report under 250 words.
````

## Final report

````text
I ingested the post. Every page appears in index.md, and all wiki links resolve.

**Pages created** (all under llm-wiki/wiki/)
- posts/how-process-sandboxes-containers-and-microvms-isolate-code.md
- concepts/system-call-mediation.md, concepts/virtual-machine-boundary.md
- sources/linux-seccomp-filter-docs.md, gvisor-security-intro.md, gvisor-filesystem-guide.md, gvisor-performance-guide.md, agache-firecracker-nsdi20.md

**Pages updated**
- tools/gvisor (rewritten from a stub), firecracker, docker, codex, bubblewrap, pnpm
- concepts/process-sandbox, container-boundary, process-boundary-inheritance, isolation-boundaries, boundary-collapse
- sources/bolin-inside-the-codex-sandbox, oci-runtime-spec-linux, docker-engine-security, docker-desktop-networking, firecracker-design
- posts/how-codex-sandboxes-local-commands (its "not ingested" line is now a real link), coding-agent-execution-boundaries, why-git-worktrees-matter-coding-agents, hype-check-on-loop-engineering
- llm-wiki/index.md, llm-wiki/log.md

**Ambiguous or hard to decide**
- The intro promises to explain how Codex sandboxes commands, but the body never does.
- The conclusion says the Codex post runs `cat` and a network probe. The raw Codex .mdx has no such experiment. Worth a human look.
- OCI v1.3.0 `config-linux.md` went into the existing page, which cites `main`. Two other sources had slightly different titles but the same URLs. I merged both.
- All 10 references appear only under References, so every claim-to-source mapping is my inference. Bolin's article maps to no claim.
- I had to decide whether VM material belonged on container-boundary. I created virtual-machine-boundary and kept the earlier claims where they were.
- No pages for KVM, Gofer, Directfs, or hypervisor.

**Proposed schema change**
- Add a rule for one source cited at different versions or titles: merge it or split it per version.
- Allow a short note on source pages for how the post cites them (inline vs References-only), instead of repeating a maintainer note on every page.
````
