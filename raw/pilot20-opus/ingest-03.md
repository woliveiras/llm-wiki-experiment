# pilot20-opus ingest-03

- Model: `claude-opus-5-5`
- Started (UTC): 2026-12-10T09:40:04.366Z
- Last message (UTC): 2026-12-10T09:42:37.032Z

## Prompt

````text
You are the maintainer of an LLM wiki at <RUNS>/pilot20-opus/llm-wiki. Read <RUNS>/pilot20-opus/llm-wiki/AGENTS.md first and follow it exactly. You have no memory of previous sessions; the wiki itself is your memory.

Operation: ingest ONE source, the blog post <RUNS>/pilot20-opus/src/content/blog/what-happens-when-you-run-uv-run-fastapi-dev.mdx. Use today's date 2026-12-10 in the log.

Rules: write only inside llm-wiki/. Do not run git. Do not fetch the web. Do not modify the post.

When finished, reply with: pages created (paths), pages updated (paths), anything you found ambiguous or hard to decide, and any schema change you would propose. Keep the report under 250 words.
````

## Final report

````text
The ingest is done: 28 pages created, 1 page updated, and every wiki link points to an existing page. index.md now has 86 entries, one per page, sorted within each group. I also appended the log entry for 2026-12-10.

**Created (all under llm-wiki/wiki/):**
- posts/what-happens-when-you-run-uv-run-fastapi-dev.md
- concepts/: asgi, async-endpoints, auto-reload, development-vs-production-server, import-string, lifespan-events, virtual-environment
- tools/: fastapi, fastapi-cli, pydantic, starlette, uv, uvicorn, watchfiles
- sources/: asgi-specification, fastapi-async-docs, fastapi-cli-docs, fastapi-deployment-docs, fastapi-lifespan-events-docs, fastapi-source-applications, pydantic-docs, starlette-docs, starlette-source-applications, uv-running-commands-docs, uv-working-on-projects-docs, uvicorn-docs, watchfiles-docs

**Updated:** llm-wiki/index.md, plus the append to llm-wiki/log.md.

**Ambiguous or hard to decide:**
- The post has nothing in common with the two agent posts already in the wiki. No existing page was relevant, and it has no related posts.
- I gave the FastAPI CLI its own page instead of folding it into the FastAPI page.
- Minor tools (Gunicorn, Hypercorn, Granian, uvloop, httptools, h11, Redis, Swagger UI) went into existing pages rather than getting their own.
- The references list no authors or dates. Two link to GitHub `master` branches, so their content can change.
- The most perishable claim: Gunicorn's UvicornWorker was "dropped in newer Uvicorn versions." The post names no version.
- The CLI reference's description mentions a `pyproject.toml` entrypoint that the post body never explains.
- The post links the uv docs home page in the text, but that link isn't in its References, so it has no source page.

**Proposed schema changes:**
1. Add a `## Related` section to source pages. They currently use an ad hoc "Related wiki pages:" list.
2. Set a rule for when a briefly mentioned tool gets its own page.
3. Say how to handle sources linked only in the text and missing from References.
````
