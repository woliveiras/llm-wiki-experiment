Lifespan events are startup and shutdown hooks that an ASGI application runs once per server process, modeled in FastAPI as an async context manager that yields.

## Definition

Code before the `yield` in a lifespan context manager runs at startup, and code after it runs at shutdown. The server signals both phases through the same ASGI message channel used for requests. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## What the blog says

- The post's example passes a `lifespan` function to `FastAPI(lifespan=lifespan)`. The code before `yield` runs at startup and the code after it at shutdown. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Every reload runs the whole lifespan cycle again. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Resources the post names as expensive or stateful: database connection pools, long-lived HTTP clients, message-queue clients, models in memory, GPU resources, telemetry exporters, and background workers. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- If startup loads a large model, each save in development pays that cost again. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- The post says lifespan runs through ASGI `lifespan` messages: the app replies to `lifespan.startup` and later to shutdown. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Tensions and open questions

- The post does not say what happens to requests in flight during shutdown, or how long shutdown may take. Not stated.

## Related

- [[concepts/asgi]]
- [[concepts/auto-reload]]
- [[tools/fastapi]]
- [[posts/what-happens-when-you-run-uv-run-fastapi-dev]]
