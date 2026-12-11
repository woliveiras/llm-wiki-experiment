# r1-opus ingest-02

- Model: `claude-opus-5-5`
- Started (UTC): 2026-12-10T08:41:56.265Z
- Last message (UTC): 2026-12-10T08:43:40.764Z

## Prompt

````text
You are the maintainer of an LLM wiki at <BLOG>/llm-wiki. Read <BLOG>/llm-wiki/AGENTS.md first and follow it exactly. You have no memory of previous sessions; the wiki itself is your memory.

Operation: ingest ONE source, the blog post <BLOG>/src/content/blog/how-process-sandboxes-containers-and-microvms-isolate-code.mdx. Use today's date 2026-12-10 in the log.

Rules: write only inside llm-wiki/. Do not run git. Do not fetch the web. Do not modify the post.

When finished, reply with: pages created (paths), pages updated (paths), anything you found ambiguous or hard to decide, and any schema change you would propose. Keep the report under 250 words.
````

## Final report

````text
I ingested the post "Code Isolation in Sandboxes, Containers, and MicroVMs" into the wiki. I wrote only inside llm-wiki/ and did not run git or fetch the web.

**Pages created** (all under llm-wiki/wiki/):
- posts/how-process-sandboxes-containers-and-microvms-isolate-code.md
- concepts/: process-sandbox, linux-container, virtual-machine-isolation (this one covers microVMs), system-call-mediation, shared-host-resources
- tools/: gvisor, firecracker, docker-desktop, codex
- sources/: bolin-2026-inside-the-codex-sandbox, oci-runtime-spec-linux-config-v1-3-0, linux-kernel-seccomp-bpf, docker-engine-security, docker-desktop-networking, gvisor-intro-security, gvisor-filesystem, gvisor-performance-guide, agache-2020-firecracker-nsdi, firecracker-design

**Pages updated:**
- wiki/concepts/permission-policy.md: added a link to process-sandbox, with a maintainer note that "policy" there means kernel-enforced rules, not the agent's allow/block/ask rules.
- llm-wiki/index.md and llm-wiki/log.md

**Ambiguous or hard to decide:**
- The post lists all ten references only under References, never next to a claim. Every source page's "Used to support" section is my guess by topic, and each one is marked as inferred.
- The intro says the post will explain how Codex sandboxes local commands, but the body sends readers to a separate post. The Codex tool page is thin, and its "OpenAI" attribution sits only in a maintainer note.
- Two related posts are not ingested yet: coding-agent-execution-boundaries and how-codex-sandboxes-local-commands. Their links are left dangling.
- seccomp, cgroups, namespaces and KVM have no pages of their own. I folded them into the container and Firecracker pages.
- concepts/shared-host-resources names the post's main practical lesson with a phrase I chose; the post never uses it.

**Proposed schema changes:**
1. Add a rule for references listed only under References, for example a fixed "(inferred)" marker on "Used to support" bullets.
2. Say whether kernel features like seccomp or KVM should be concepts or tools.
3. Allow "None stated" in "Tensions and open questions".
````
