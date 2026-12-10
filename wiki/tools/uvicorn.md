Uvicorn is an ASGI server that opens the port, speaks HTTP, and runs a FastAPI application.

## What it is

An ASGI server, sometimes called an application server. The post's summary: FastAPI defines how the app responds; Uvicorn runs it as a server. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## What the blog says

- Responsibilities: bind a port, accept connections, parse HTTP, translate requests into ASGI events, call the app, write responses back, manage startup and shutdown. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Development reload uses a supervisor and a worker process; see [[concepts/auto-reload]]. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- In automatic mode it selects implementations based on what is installed, preferring faster ones: event loop `asyncio` or `uvloop`, HTTP `h11` or `httptools`, and WebSocket implementations. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- `uvloop` is not used on Windows the way it is on Linux and macOS, so the loop falls back to the standard library there. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Uvicorn is capable in production, without reload and often with `--workers 4`. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Version-specific claims

- Gunicorn managing Uvicorn workers (`gunicorn -k uvicorn.workers.UvicornWorker`) was common for a long time; the post says recent FastAPI docs favor Uvicorn with `--workers` or orchestrator replication, and that the old worker class "has been dropped in newer Uvicorn versions." No version is named; stated as of 2026-07-23. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- `fastapi[standard]` installs Uvicorn with standard extras that bring `watchfiles`, per the post as of 2026-07-23. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

> Maintainer note: the Gunicorn worker-class removal is the most version-sensitive claim in the post and gives no version number; the post itself tells readers to confirm in the FastAPI deployment docs.

## Related

- [[concepts/asgi]]
- [[concepts/auto-reload]]
- [[concepts/development-vs-production-server]]
- [[tools/watchfiles]]
- [[tools/fastapi-cli]]
- [[sources/uvicorn-docs]]
- [[sources/fastapi-deployment-docs]]
