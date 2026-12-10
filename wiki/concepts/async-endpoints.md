FastAPI endpoints can be written with `def` or `async def`, and the choice changes how they interact with the event loop.

## Definition

The event loop is the single-threaded scheduler ASGI applications use to interleave concurrent operations waiting on I/O. `async def` endpoints can run directly on it; plain `def` endpoints are run so their blocking work stays off the loop. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## What the blog says

- Neither form is universally better; what matters is the mechanics. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Blocking work inside `async def` (a synchronous DB driver, `time.sleep`, a CPU-bound loop) blocks the loop and hurts concurrency for everyone. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Benefiting from `async def` requires libraries with async APIs. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Guidance: use `async def` when the endpoint awaits genuinely async operations; use plain `def` when dependencies are synchronous. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- The author says he has reviewed code where every endpoint was `async def` and every call blocked, "the worst of both worlds." ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Tensions and open questions

> Maintainer note: the post does not say how FastAPI runs `def` endpoints off the loop (for example, which thread pool); it only says it keeps the loop free.

## Related

- [[concepts/asgi]]
- [[tools/fastapi]]
- [[sources/fastapi-async-docs]]
