FastAPI is a Python web framework, built on Starlette and Pydantic, whose app object and `fastapi` CLI the post uses for its example.

## What it is

A Python web framework. The post says it builds on Starlette for the web layer and uses Pydantic for validation and serialization. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## What the blog says

- `FastAPI()` builds the app object, and `@app.get("/")` registers a route at import time. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- `fastapi[standard]` installs the FastAPI CLI and Uvicorn with recommended extras. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- `fastapi dev` discovers the app by convention, usually `app` in `main.py`, and prints an import string such as `main:app`. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- The CLI accepts explicit targets, such as `fastapi dev main.py` or `fastapi dev --entrypoint main:app`. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- FastAPI generates Swagger UI at `/docs` from the route definitions. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Endpoints can be `def` or `async def`. The post says `def` endpoints do not block the event loop, and `async def` endpoints run on it. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- The app's routes live on `app.router`, and the `FastAPI` class subclasses Starlette's `Starlette`. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Version-specific claims

- The post names no FastAPI version. It states these defaults without one: `fastapi dev` binds `127.0.0.1` with reload on, and `fastapi run` binds `0.0.0.0` with reload off. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- The post says `fastapi run` is what "the current FastAPI documentation" points to for production. The date of that documentation is not given. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Related

- [[tools/starlette]]
- [[tools/pydantic]]
- [[tools/uvicorn]]
- [[concepts/lifespan-events]]
- [[concepts/auto-reload]]
- [[posts/what-happens-when-you-run-uv-run-fastapi-dev]]
