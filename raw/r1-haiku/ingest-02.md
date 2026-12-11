# r1-haiku ingest-02

- Model: `claude-haiku-5-5`
- Started (UTC): 2026-12-10T09:07:12.363Z
- Last message (UTC): 2026-12-10T09:09:25.871Z

## Prompt

````text
You are the maintainer of an LLM wiki at <BLOG>/llm-wiki. Read <BLOG>/llm-wiki/AGENTS.md first and follow it exactly. You have no memory of previous sessions; the wiki itself is your memory.

Operation: ingest ONE source, the blog post <BLOG>/src/content/blog/how-process-sandboxes-containers-and-microvms-isolate-code.mdx. Use today's date 2026-12-10 in the log.

Rules: write only inside llm-wiki/. Do not run git. Do not fetch the web. Do not modify the post.

When finished, reply with: pages created (paths), pages updated (paths), anything you found ambiguous or hard to decide, and any schema change you would propose. Keep the report under 250 words.
````

## Final report

````text
Ingested the sandboxes/containers/microVMs post into llm-wiki/. All links resolve (34 wiki pages total). Nothing outside llm-wiki/ was touched.

Created (20):
- wiki/posts/how-process-sandboxes-containers-and-microvms-isolate-code.md
- wiki/concepts/process-sandbox.md, linux-container-isolation.md, userspace-kernel.md, microvm-isolation.md, resource-exposure.md
- wiki/tools/codex.md, docker.md, firecracker.md, gvisor.md
- wiki/sources/bolin-2026-inside-codex-sandbox.md, oci-2025-linux-container-configuration.md, linux-kernel-seccomp-filter.md, docker-engine-security.md, docker-desktop-networking.md, gvisor-intro-security.md, gvisor-filesystem-guide.md, gvisor-performance-guide.md, agache-2020-firecracker.md, firecracker-design.md

Updated:
- index.md (new post, concepts, tools, sources)
- log.md (appended the ingest entry dated 2026-12-10)
- wiki/posts/human-approval-agent-workflows-evidence.md (related-post link, marked as my synthesis)
- wiki/concepts/execution-authority-accountability.md (related link, marked as synthesis)

Ambiguous or hard to decide:
- The post has no inline external links. Each source-to-claim mapping is my inference from topic, and each source page says so.
- The post promises a Codex example but gives no Codex mechanism. The only detail is a companion post that is not in the wiki, so the Codex tool page is thin.
- The post uses "host" for three different machines. I kept its usage and named which one each concept means.
- Versions are missing for gVisor, Docker Desktop and Firecracker, and the Directfs default is unstated. I flagged the architecture claims as time-sensitive.
- Dates are not listed for seven references, so those pages say "date not listed".
- Author lists, dates and editorial status were not verified, because I did not fetch the web.
- Two blog posts it links to (coding-agent-execution-boundaries, how-codex-sandboxes-local-commands) are not ingested.

Proposed schema changes:
1. Allow a source page to record "no inline link" with a standard mapping note, since many posts will list references without linking them in the body.
2. Add a rule for undated references ("date not listed") so the source template is consistent.
3. Permit a concept "Related" link across domains (here, sandboxing and human approval), labelled as synthesis.
````
