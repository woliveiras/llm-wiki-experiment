FastAPI is a Python web framework that builds on Starlette for the web layer and Pydantic for validation and serialization.

## What it is

`FastAPI()` builds an application object, by convention named `app`, which is an ASGI callable application, "not a server and ... not a process." ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## What the blog says

- Route decorators like `@app.get("/")` register routes at import time; they delegate to `app.router`, an `APIRouter`. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- The `FastAPI` class subclasses Starlette's `Starlette` class and stores router, middleware, exception handlers, dependency overrides, state, and OpenAPI metadata as instance attributes. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- The middleware stack is composed once on the first request and reused. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- The same `app` object serves every request until the process stops; there is no per-request re-import. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- FastAPI generates interactive Swagger UI docs at `/docs` from route definitions. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- FastAPI ties Starlette (web plumbing) and Pydantic (data modeling) together, which is why it can validate inputs and generate docs from type hints. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Supports both `def` and `async def` endpoints; see [[concepts/async-endpoints]]. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Lifespan is modeled with a context manager; see [[concepts/lifespan-events]]. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Version-specific claims

- The attribute list is drawn from the FastAPI source on the `master` branch, linked without a commit or version, as of 2026-07-23. The post calls its view "simplified." ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Related

- [[tools/fastapi-cli]]
- [[tools/starlette]]
- [[tools/pydantic]]
- [[tools/uvicorn]]
- [[concepts/asgi]]
- [[sources/fastapi-source-applications]]
- [[tools/zup-codegen]] — Zup's internal coding agent uses a FastAPI backend for authentication and routing. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
