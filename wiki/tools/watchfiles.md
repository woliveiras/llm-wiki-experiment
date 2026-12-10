watchfiles is a library for filesystem change notifications that Uvicorn can use to drive auto-reload.

## What it is

It relies on native OS change-notification mechanisms instead of polling timestamps. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## What the blog says

- When available, Uvicorn uses it to watch files efficiently; startup logs often show the reloader started with WatchFiles. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- It is not guaranteed in every installation; availability depends on installed dependencies. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Installing Uvicorn with standard extras, which `fastapi[standard]` does, brings it along "in practice." ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- The author says he has "been bitten" by assuming it is always present. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Version-specific claims

- Its inclusion via `fastapi[standard]` is stated as of 2026-07-23; the post advises checking Uvicorn and FastAPI CLI docs for your version. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Related

- [[concepts/auto-reload]]
- [[tools/uvicorn]]
- [[sources/watchfiles-docs]]
