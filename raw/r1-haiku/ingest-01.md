# r1-haiku ingest-01

- Model: `claude-haiku-5-5`
- Started (UTC): 2026-12-10T09:05:16.597Z
- Last message (UTC): 2026-12-10T09:06:58.689Z

## Prompt

````text
You are the maintainer of an LLM wiki at <BLOG>/llm-wiki. Read <BLOG>/llm-wiki/AGENTS.md first and follow it exactly. You have no memory of previous sessions; the wiki itself is your memory.

Operation: ingest ONE source, the blog post <BLOG>/src/content/blog/human-approval-agent-workflows-evidence.mdx. Use today's date 2026-12-10 in the log.

Rules: write only inside llm-wiki/. Do not run git. Do not fetch the web. Do not modify the post.

When finished, reply with: pages created (paths), pages updated (paths), anything you found ambiguous or hard to decide, and any schema change you would propose. Keep the report under 250 words.
````

## Final report

````text
Ingested human-approval-agent-workflows-evidence.mdx into the llm-wiki (dated 2026-12-10). The wiki was empty before this run.

Pages created:
- wiki/posts/human-approval-agent-workflows-evidence.md
- wiki/concepts/approval-evidence.md
- wiki/concepts/automated-review.md
- wiki/concepts/developer-intervention-points.md
- wiki/concepts/execution-authority-accountability.md
- wiki/concepts/human-oversight-strategies.md
- wiki/concepts/review-habituation.md
- wiki/concepts/risk-based-escalation.md
- wiki/sources/chen-2026-comparing-human-oversight-strategies.md
- wiki/sources/mccain-2026-measuring-agent-autonomy.md
- wiki/sources/park-2026-the-work-behind-delegation.md
- wiki/sources/trebacz-2026-auto-review-agent-actions.md
- wiki/sources/yan-2026-user-authored-permission-policies.md
- wiki/sources/yu-2026-habituation-at-the-gate.md

Pages updated:
- llm-wiki/index.md
- llm-wiki/log.md (appended the ingest entry)

Ambiguous or hard to decide:
- Yan's sentence "20.1 percentage points fewer out-of-scope actions were also blocked" does not state its direction. The reported interval (−32.1 to −8.1) suggests user rules blocked fewer. Flagged in the post page and the source page.
- Yu et al. is "accepted at" a workshop, not published. Park et al. is under review. Both are recorded with that status.
- The Anthropic and OpenAI author lists come from the post's references. I could not verify them without web access.
- The post links to an earlier post (code-review-in-the-ai-era-we-need-to-change) that is not in the wiki, so that link is noted in text only.
- No tool pages: the post names no specific product.
- I used "Maintainer note" lines for synthesis, such as the link between approval rate and approval evidence, and the stage table being the author's mapping rather than Park et al.'s.

Schema changes I would propose:
- Allow a `tools/` stub or an explicit "no tools" rule for posts that name none, so the index does not carry a placeholder.
- Add a required publication-status line to source pages (preprint, accepted, under review, industry), mirroring the blog's reference rules.
- Clarify whether page bodies start with an H1 title or only the summary sentence. I used the summary sentence with no H1.
````
