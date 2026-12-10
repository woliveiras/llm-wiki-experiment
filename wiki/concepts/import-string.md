An import string such as `main:app` tells an ASGI server which module to import and which application object to call.

## Definition

Two parts separated by a colon: the Python module (`main` for `main.py`) and the object inside it (`app`). ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## What the blog says

- `fastapi dev` with no arguments discovers an `app` object in `main.py` or common variants such as `app.py`, then builds the import string and prints something like `Using import string: main:app`. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- You can skip discovery with `fastapi dev main.py` or `fastapi dev --entrypoint main:app`. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- With `uvicorn` directly you name the import string yourself. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Resolving it is an ordinary Python import that runs the module once, constructing `app` and registering routes at import time. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Tensions and open questions

> Maintainer note: the FastAPI CLI reference entry mentions a `pyproject.toml` entrypoint, which the post body does not explain.

## Related

- [[tools/fastapi-cli]]
- [[tools/uvicorn]]
- [[sources/fastapi-cli-docs]]
