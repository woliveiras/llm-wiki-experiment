A walkthrough of what `uv run fastapi dev` starts, from environment setup through ASGI, auto-reload, and the limits of the development server.

## Claim

`uv run fastapi dev` runs four layers: uv prepares the Python environment, the FastAPI CLI discovers the app and enables development mode, Uvicorn runs the app as an ASGI server, and the FastAPI app defines the responses. Auto-reload works by restarting the whole server process on each change, so in-memory state resets on every save, and the development server is not a production setup. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Key points

- uv is not a web server. `uv run` finds the project from `pyproject.toml`, creates or reuses `.venv`, syncs dependencies to the lockfile, and runs the command in that environment. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- `fastapi[standard]` installs the FastAPI CLI and Uvicorn with its recommended extras. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- `fastapi dev` finds an `app` object by convention and builds an import string such as `main:app`. The post calls its behavior conceptually close to `uvicorn main:app --reload --host 127.0.0.1 --port 8000`, not a literal alias. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- The `app` object is built when its module is imported. Decorators such as `@app.get` register routes at that moment, and the same object serves requests until the process stops. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Uvicorn opens the port, parses HTTP, and manages the server lifecycle. The post says the app never listens on the network by itself. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- ASGI is the contract between server and app: an async callable receiving `scope`, `receive`, and `send`. The post says this is why the same app can run under a different ASGI server. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Auto-reload uses a supervisor process that watches files and a server process that serves requests. A change stops the server, starts a new process, and re-imports the code. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- `watchfiles` uses operating-system change notifications when it is installed. The post says it is not guaranteed in every environment. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Lifespan startup code runs again on every reload, so heavy startup work, such as loading a model, slows the edit loop. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- A request passes through Uvicorn, ASGI, FastAPI and Starlette, routing, validation and dependencies, the endpoint, and serialization. Pydantic handles validation and serialization. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- `async def` endpoints run on the event loop, so a blocking call inside one blocks other requests. The post says `async def` helps only when the libraries called are async too. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- `fastapi dev` and `fastapi run` differ in reload and default host: dev reloads on `127.0.0.1`, run reloads off on `0.0.0.0`. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- The post's production guidance covers no reload, multiple workers, a reverse proxy, containers, an orchestrator or supervisor, health checks, logs, metrics, and secrets. It does not give a deployment tutorial. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Concepts and tools

- [[concepts/asgi]]
- [[concepts/auto-reload]]
- [[concepts/dev-server-vs-production]]
- [[concepts/lifespan-events]]
- [[tools/fastapi]]
- [[tools/pydantic]]
- [[tools/starlette]]
- [[tools/uv]]
- [[tools/uvicorn]]
- [[tools/watchfiles]]

## External sources cited

- [[sources/asgi-spec]]
- [[sources/fastapi-async-docs]]
- [[sources/fastapi-cli-docs]]
- [[sources/fastapi-deployment-docs]]
- [[sources/fastapi-lifespan-events]]
- [[sources/fastapi-source-applications]]
- [[sources/pydantic-docs]]
- [[sources/starlette-source-applications]]
- [[sources/starlette-website]]
- [[sources/uv-projects-guide]]
- [[sources/uv-run-docs]]
- [[sources/uvicorn-docs]]
- [[sources/watchfiles-docs]]

## Related posts

- None in the wiki. The post covers Python web-server tooling and shares no topic with the loop-engineering and AI-coding posts. The word "loop" in it means a restart cycle, not an agent loop.

> Maintainer note: Scope. This post sits outside the wiki's focus on agents and AI-assisted coding. It was ingested as a single source, and its pages are new, with no existing page to update.

> Maintainer note: Unverified internals. The post's account of FastAPI and Starlette internals (the attributes on `app`, the middleware stack built on the first request, `uvloop` not used on Windows) is the post's own reading. No source was checked, since the web is not fetched in this operation.

> Maintainer note: The body links to the uv home page (`https://docs.astral.sh/uv/`), which is not in its References list. The body also names uvloop, httptools, h11, Gunicorn, Hypercorn, Granian, nginx, Traefik, Kubernetes, and systemd without a source or page of their own.
