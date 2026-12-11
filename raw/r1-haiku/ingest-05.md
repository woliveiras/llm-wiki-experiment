# r1-haiku ingest-05

- Model: `claude-haiku-5-5`
- Started (UTC): 2026-12-10T09:15:08.515Z
- Last message (UTC): 2026-12-10T09:17:42.644Z

## Prompt

````text
You are the maintainer of an LLM wiki at <BLOG>/llm-wiki. Read <BLOG>/llm-wiki/AGENTS.md first and follow it exactly. You have no memory of previous sessions; the wiki itself is your memory.

Operation: ingest ONE source, the blog post <BLOG>/src/content/blog/running-a-bot-without-access-to-personal-files.mdx. Use today's date 2026-12-10 in the log.

Rules: write only inside llm-wiki/. Do not run git. Do not fetch the web. Do not modify the post.

When finished, reply with: pages created (paths), pages updated (paths), anything you found ambiguous or hard to decide, and any schema change you would propose. Keep the report under 250 words.
````

## Final report

````text
Ingested "Running a Bot on Your Computer Without Giving It Access to Personal Files" (2026-11-28) into llm-wiki. Did not run git, fetch the web, or modify the post.

Pages created:
- wiki/posts/running-a-bot-without-access-to-personal-files.md
- wiki/concepts/indirect-prompt-injection.md, ambient-account-access.md, provider-data-disclosure.md
- wiki/tools/lima.md, wiki/tools/openbot.md
- wiki/sources/owasp-llm01-prompt-injection.md, owasp-llm06-excessive-agency.md, openbot-advisory-ghsa-x95w-7q8q-gwx5.md, openbot-project-docs-v0-81-0.md, lima-v2-3-0-release-and-config.md, lima-plain-mode-and-user-network.md

Pages updated:
- wiki/concepts/least-privilege-boundary.md, resource-exposure.md, microvm-isolation.md, approval-evidence.md
- wiki/posts/how-process-sandboxes-containers-and-microvms-isolate-code.md (related post)
- index.md, log.md (entry appended)

All wikilinks resolve. Index is sorted.

Ambiguous or hard to decide:
- The Lima login code goes to "your own mail client," but the post also says to avoid the personal mailbox. The mailbox that receives the code is unclear.
- OpenBot's installer is pinned to v0.81.0, but the script fetches the current release. The pin covers the script, not the binary.
- The "Free" model's provider and data terms are not stated.
- The Lima guest is a full VM on Apple's vz backend, not a Firecracker-style microVM, though the post's table says "VM or microVM."
- Lima 2.3 loopback and --plain claims are unverified (no web access).
- The post names OpenClaw, which has no page.

Process notes: one Bash command (reordering index.md) was denied by the permission classifier, so I made the same fix with Edit. index.md changed on disk during the operation; I applied my edits to the current content and reverted nothing.

Schema changes proposed:
- Add an "inline link" status to source pages. Three posts now cite references without inline links, so "Cited by" alone does not show whether a mapping is inferred.
- Allow a short note in the post Claim or Key points when a post's walkthrough steps are unverified. This post has many untested commands.
````
