Starlette is the lightweight ASGI framework and toolkit that FastAPI builds on for its web layer.

## What it is

The post describes it as a lightweight, high-performance ASGI framework and toolkit for asynchronous web services in Python. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## What the blog says

- `FastAPI` subclasses `starlette.applications.Starlette`. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Starlette handles the ASGI application mechanics, middleware, and the routing table. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- It reads `scope` to route, builds a `Request` from `receive`, calls the endpoint, and sends response events through `send`. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Version-specific claims

- Source details (`router`, `state`, ASGI `__call__` on the base class) come from the `master` branch with no version, as of 2026-07-23. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Related

- [[tools/fastapi]]
- [[concepts/asgi]]
- [[sources/starlette-docs]]
- [[sources/starlette-source-applications]]
