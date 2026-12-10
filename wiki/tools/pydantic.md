Pydantic is a data validation and serialization library that FastAPI uses to validate inputs and turn return values into JSON.

## What it is

A data validation and serialization library. The post names it as the component that handles validation and serialization inside the FastAPI stack. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## What the blog says

- Pydantic does the data modeling, and FastAPI uses type hints with it to validate inputs and generate documentation. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Path and query parameters, request bodies, and declared dependencies are resolved and validated before the endpoint runs. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- The endpoint's return value is converted to JSON during serialization. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Version-specific claims

- None. The post names no Pydantic version.

## Related

- [[tools/fastapi]]
- [[tools/starlette]]
- [[posts/what-happens-when-you-run-uv-run-fastapi-dev]]
