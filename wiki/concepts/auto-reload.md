Auto-reload restarts a development server when a watched source file changes, so new code takes effect without a manual restart.

## Definition

A file watcher observes source files, and on a change the server restarts itself. The post introduces it as the fix for the manual stop-and-start loop of long-running servers. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## What the blog says

- `fastapi dev` enables reload by default; it uses a supervisor (reloader) process that watches files and a server (worker) process that imports the app and answers requests. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- On a change: the worker stops, a new worker starts, modules are imported from scratch, startup code reruns, and the new worker accepts requests. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- It is a full restart, "not a magical in-place patch" of running code. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Lost on reload: globals, in-process caches, open in-memory connections, startup objects, ML models in RAM, in-process background tasks, anything not persisted. A global counter example resets to 0. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Data that must survive belongs in a database, an external cache such as Redis, or durable storage. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Efficient change detection relies on OS notifications via [[tools/watchfiles]] when it is installed, rather than polling. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Do not run auto-reload in production: stray file changes can restart the server, watching wastes resources, and it does not fit multiple replicas. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Tensions and open questions

- Heavy lifespan startup (for example loading a large model) is paid again on every save, so a fast edit loop and expensive startup "start fighting each other." See [[concepts/lifespan-events]]. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Related

- [[concepts/lifespan-events]]
- [[concepts/development-vs-production-server]]
- [[tools/uvicorn]]
- [[tools/watchfiles]]
- [[tools/fastapi-cli]]
