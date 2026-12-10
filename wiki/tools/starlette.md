Starlette is a lightweight ASGI web toolkit that FastAPI builds on for its web layer.

## What it is

A lightweight, high-performance ASGI framework and toolkit. The post names it as the base of FastAPI's web layer. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## What the blog says

- The `FastAPI` class subclasses `starlette.applications.Starlette`. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Starlette handles ASGI application mechanics, middleware, and the routing table. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- In the request path, the routing step matches the request to the endpoint before validation and the endpoint call. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- The post names `router`, `state`, middleware, and the ASGI `__call__` as the Starlette attributes it reads. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Version-specific claims

- None. The post names no Starlette version.

> Maintainer note: The post's account of how the `FastAPI` constructor stores its attributes is its own reading of the source. It was not checked against the Starlette source the post cites.

## Related

- [[tools/fastapi]]
- [[concepts/asgi]]
- [[posts/what-happens-when-you-run-uv-run-fastapi-dev]]
