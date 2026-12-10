Pydantic is the data validation and serialization library FastAPI uses.

## What it is

The post's mental model: Pydantic "handles validation and serialization of the data." ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## What the blog says

- FastAPI uses Pydantic for data validation and serialization; Pydantic does the data modeling. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- In the request path, validation of path and query parameters, bodies, and dependencies happens before the endpoint runs, and serialization to JSON happens after. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Version-specific claims

- None given in the post. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

> Maintainer note: the post does not explicitly assign the dependency-resolution step to Pydantic; it attributes validation and serialization to it.

## Related

- [[tools/fastapi]]
- [[sources/pydantic-docs]]
- [[tools/zod]]
