Lifespan events are the startup and shutdown phases of an ASGI application, which FastAPI models with a lifespan context manager.

## Definition

In FastAPI, an `@asynccontextmanager` function passed as `FastAPI(lifespan=...)` runs code before `yield` at startup and after `yield` at shutdown. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## What the blog says

- Lifecycle: import, startup, serving requests, shutdown. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Every reload runs the whole cycle again. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Matters most for expensive or stateful resources: connection pools, reusable HTTP clients, queue producers and consumers, AI models, GPU resources, telemetry exporters, background workers. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- At the ASGI level, the server opens a `lifespan`-type connection and exchanges `lifespan.startup` and `lifespan.startup.complete` messages; shutdown mirrors it. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- The lifespan context manager is held on `app.router` in the post's simplified view of the app object. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Tensions and open questions

- Startup cost repeats on each save during development; see [[concepts/auto-reload]]. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Related

- [[concepts/asgi]]
- [[concepts/auto-reload]]
- [[tools/fastapi]]
- [[sources/fastapi-lifespan-events-docs]]
