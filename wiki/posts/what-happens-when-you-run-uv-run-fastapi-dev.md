A guided tour (2026-07-23) of the layers behind `uv run fastapi dev`: uv, the FastAPI CLI, Uvicorn, ASGI, and the auto-reload loop.

## Claim

One short command starts a layered stack in which each tool has a separate job: uv prepares the environment, the FastAPI CLI discovers the app and enables development mode, Uvicorn serves it over ASGI, and watchfiles (when available) triggers reloads. Reload is a full process restart, which explains why in-memory state resets and lifespan startup reruns, and why the dev server is not a production setup. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Key points

- Four layers: uv, then the FastAPI CLI, then Uvicorn, then your application. Neither uv nor the CLI is a web server, and the app never listens on the network by itself. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- `uv run` locates `pyproject.toml`, creates or reuses `.venv`, syncs dependencies with the lockfile, and runs the command in that environment. The post calls this conceptually close to running `.venv/bin/fastapi dev`, not literally the same. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- `fastapi[standard]` is an extra that brings the FastAPI CLI and Uvicorn with its recommended extras. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- With no arguments, `fastapi dev` discovers an object named `app` in a file such as `main.py` and resolves an import string like `main:app`. See [[concepts/import-string]]. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- `fastapi dev` is "conceptually close" to `uvicorn main:app --reload --host 127.0.0.1 --port 8000`; the post stresses this is not a literal alias. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- The `app` object is built once at import time; route decorators run during the import. FastAPI subclasses Starlette, routes live on `app.router`, and `__call__(scope, receive, send)` is the ASGI entrypoint. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- ASGI is the interface between server and app, the asynchronous successor in a CGI, WSGI, ASGI lineage. See [[concepts/asgi]]. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Auto-reload uses a supervisor process that watches files and a worker process that serves requests; a change restarts the worker. See [[concepts/auto-reload]]. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Everything in process memory is lost on reload, and lifespan startup and shutdown rerun each time. See [[concepts/lifespan-events]]. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Request path: client, Uvicorn, ASGI, FastAPI and Starlette, routing, validation and dependencies, endpoint, serialization, response. Pydantic handles validation and serialization. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- `async def` is not a free upgrade: blocking calls inside it block the event loop. See [[concepts/async-endpoints]]. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Uvicorn picks event loop and HTTP implementations automatically; `uvloop` is not used on Windows the way it is on Linux and macOS. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Compares `fastapi dev`, `fastapi run`, and `uvicorn` with and without `--reload`; none is by itself a complete production setup. See [[concepts/development-vs-production-server]]. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

> Maintainer note: the post flags several statements as approximations and says some behavior depends on the operating system and installed dependencies. Unlike earlier ingested posts, its References entries each carry a one-line description of what they cover, so the "Used to support" sections below mostly rest on the post's own words. Only uv, watchfiles, and the FastAPI deployment docs are linked inline.

## Concepts and tools

- [[concepts/asgi]]
- [[concepts/async-endpoints]]
- [[concepts/auto-reload]]
- [[concepts/development-vs-production-server]]
- [[concepts/import-string]]
- [[concepts/lifespan-events]]
- [[concepts/virtual-environment]]
- [[tools/fastapi]]
- [[tools/fastapi-cli]]
- [[tools/pydantic]]
- [[tools/starlette]]
- [[tools/uv]]
- [[tools/uvicorn]]
- [[tools/watchfiles]]

## External sources cited

- [[sources/asgi-specification]]
- [[sources/fastapi-async-docs]]
- [[sources/fastapi-cli-docs]]
- [[sources/fastapi-deployment-docs]]
- [[sources/fastapi-lifespan-events-docs]]
- [[sources/fastapi-source-applications]]
- [[sources/pydantic-docs]]
- [[sources/starlette-docs]]
- [[sources/starlette-source-applications]]
- [[sources/uv-running-commands-docs]]
- [[sources/uv-working-on-projects-docs]]
- [[sources/uvicorn-docs]]
- [[sources/watchfiles-docs]]

## Related posts

- None in the wiki yet. The post links no other blog post.

> Maintainer note: this is the first Python web post in the wiki; it shares no concepts or tools with the two agent-focused posts ingested so far.
