# Log

Append-only record of ingest, query, and lint operations.

## [2026-12-10] ingest | A Hype Check on Loop Engineering
- created: posts/hype-check-on-loop-engineering; concepts/agentic-loop, concepts/closed-and-open-loops, concepts/harness-engineering, concepts/loop-engineering, concepts/loop-failure-modes, concepts/maker-checker-verifier, concepts/safe-execution, concepts/stop-conditions, concepts/subagents; tools/geremmyas; 18 source pages under sources/ (every entry in the post's References list)
- updated: index.md (wiki was empty before this ingest); log.md
- notes: The post's body links to /posts/code-review-in-the-ai-era-we-need-to-change/ (not ingested) and a book chapter on the author's site (not an external source; no page). Body names no tool beyond the Geremmyas repo, so no Codex or Claude Code tool pages were created; their docs appear only in References. Stop-condition numbers and metrics are illustrative; the post reports no measured results. Most references lack a venue or editorial status, and no version or date was inferred. Frontmatter pubDate is 2026-06-14.

## [2026-12-10] ingest | Your Code Looks Professional. Can You Explain It?
- created: posts/your-code-looks-professional-can-you-explain-it; concepts/acceleration-and-exploration, concepts/automation-bias, concepts/comprehension-debt, concepts/illusion-of-explanatory-depth, concepts/scale-of-command; tools/github-copilot; 12 source pages under sources/ (every entry in the post's References list)
- updated: posts/hype-check-on-loop-engineering (Related posts, Concepts and tools); index.md; log.md
- notes: The body names Ahmad, Barke, and Copilot, but not Al Madi, Ferdowsi, Kruchten, Perry, Qiao, Risko, Rozenblit, Skitka, Tang, or Vaithilingam. Their source pages record the match to a claim as inferred. The five questions and seven-level scale are the post's own heuristic, which it says it derived with an LLM and did not validate. The body links to /posts/code-review-in-the-ai-era-we-need-to-change/ (not ingested). Frontmatter pubDate is 2026-07-21. The post's ideas overlap with loop-failure-modes (verification theater), which the wiki does not cross-link yet.

## [2026-12-10] ingest | What Happens When You Run uv run fastapi dev
- created: posts/what-happens-when-you-run-uv-run-fastapi-dev; concepts/asgi, concepts/auto-reload, concepts/dev-server-vs-production, concepts/lifespan-events; tools/fastapi, tools/pydantic, tools/starlette, tools/uv, tools/uvicorn, tools/watchfiles; 13 source pages under sources/ (every entry in the post's References list)
- updated: index.md; log.md
- notes: The post is outside the wiki's loop-engineering and AI-coding focus, and no existing page overlaps it, so no existing page was changed and no cross-links were added. The word "loop" here means a restart cycle, not the agentic loop. The body links the uv home page, which is not in References. Named but unpaged: uvloop, httptools, h11, Gunicorn, Hypercorn, Granian, nginx, Traefik, Kubernetes, systemd. Internals claims about FastAPI and Starlette, and the Windows uvloop behavior, are the post's own and were not checked. The post names no versions; its Gunicorn-worker-removal and "current FastAPI documentation" claims are undated. Frontmatter pubDate is 2026-07-23.
