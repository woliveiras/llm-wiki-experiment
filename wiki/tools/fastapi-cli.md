The FastAPI CLI provides the `fastapi` command, which discovers the app and starts Uvicorn in development or production-oriented mode.

## What it is

Installed by `fastapi[standard]`. It provides convenience and discovery but does not open the HTTP server itself; it uses Uvicorn internally. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## What the blog says

- `fastapi dev` discovers an `app` object, builds an import string such as `main:app`, enables reload, and binds to `127.0.0.1:8000`. See [[concepts/import-string]]. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- It is conceptually close to `uvicorn main:app --reload --host 127.0.0.1 --port 8000`, but performs extra discovery and configuration and prints its own output. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Explicit forms: `fastapi dev main.py` and `fastapi dev --entrypoint main:app`. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- `fastapi run` turns off reload and binds to `0.0.0.0`; it runs closer to a deployed setup but does not make architecture decisions for you. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Version-specific claims

- Defaults (reload on, `127.0.0.1`, port 8000 for `dev`; reload off, `0.0.0.0` for `run`) and the `--entrypoint` flag are as of 2026-07-23; no CLI version is given. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Related

- [[tools/fastapi]]
- [[tools/uvicorn]]
- [[tools/uv]]
- [[concepts/auto-reload]]
- [[concepts/development-vs-production-server]]
- [[sources/fastapi-cli-docs]]
