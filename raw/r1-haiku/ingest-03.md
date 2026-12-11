# r1-haiku ingest-03

- Model: `claude-haiku-5-5`
- Started (UTC): 2026-12-10T09:09:33.286Z
- Last message (UTC): 2026-12-10T09:12:03.276Z

## Prompt

````text
You are the maintainer of an LLM wiki at <BLOG>/llm-wiki. Read <BLOG>/llm-wiki/AGENTS.md first and follow it exactly. You have no memory of previous sessions; the wiki itself is your memory.

Operation: ingest ONE source, the blog post <BLOG>/src/content/blog/how-codex-sandboxes-local-commands.mdx. Use today's date 2026-12-10 in the log.

Rules: write only inside llm-wiki/. Do not run git. Do not fetch the web. Do not modify the post.

When finished, reply with: pages created (paths), pages updated (paths), anything you found ambiguous or hard to decide, and any schema change you would propose. Keep the report under 250 words.
````

## Final report

````text
Ingest of how-codex-sandboxes-local-commands.mdx is done. All wiki links resolve. Nothing outside llm-wiki/ was edited, git was not run, and no web access was used.

Created:
- wiki/posts/how-codex-sandboxes-local-commands.md
- wiki/concepts/permission-profile.md, approval-policy.md, execution-boundary-scope.md, least-privilege-boundary.md
- wiki/tools/bubblewrap.md, seatbelt.md
- wiki/sources/openai-permissions-docs.md, openai-agent-approvals-security.md, openai-codex-release-0-171-0.md

Updated:
- wiki/tools/codex.md, wiki/concepts/process-sandbox.md, resource-exposure.md, linux-container-isolation.md, execution-authority-accountability.md
- wiki/sources/bolin-2026-inside-codex-sandbox.md
- wiki/posts/how-process-sandboxes-containers-and-microvms-isolate-code.md (companion post now ingested)
- wiki/posts/human-approval-agent-workflows-evidence.md (cross-link)
- index.md, log.md

Ambiguous or hard to decide:
- The post says an approval "can broaden" an action for a session, while also saying the approval policy does not change the sandbox. The mechanism is not explained. Recorded as a maintainer note.
- Precedence between default_permissions, sandbox_mode and managed requirements is only partly given.
- No version is given for profile or backend behaviour. The 0.171.0 release is cited but tied to no claim.
- The Bolin article and the three OpenAI docs are referenced but not linked inline, so each source-to-claim mapping is inferred.
- Whether to create a page for MXC (Windows) and for the `codex sandbox` command: I did not, since each appears once.
- I used "least privilege" as a label; the post never uses that term.

Schema change proposals:
- Allow `sources/` pages for undated product documentation to use the access date in the slug or the Reference section, since the filenames are currently inconsistent (`docker-engine-security` vs `openai-permissions-docs`).
- Add a `## Open questions` heading to post pages, since ambiguities currently go into maintainer notes.
````
