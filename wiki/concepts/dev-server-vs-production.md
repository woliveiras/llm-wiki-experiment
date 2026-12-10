The development server optimizes for fast feedback, while a production setup optimizes for stability, observability, and predictable operation; the post treats the two as different tools.

## Definition

The distinction between a dev command that reloads code and binds to localhost, and a deployed setup that runs without reload, with replicas, a reverse proxy, and monitoring around it. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## What the blog says

- The post's main rule is not to run auto-reload in production. It cites unexpected restarts, file-watching overhead, replica conflicts, and duplicated startup work. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- `fastapi run` drops reload and binds to `0.0.0.0`, which the post says suits containers. It runs closer to a deployed instance but does not make production decisions. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- A real deployment usually combines containers, replicas, a load balancer, an orchestrator or supervisor, health checks, structured logs, metrics, tracing, environment configuration, and secret management. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Uvicorn can run in production without reload, for example with `--workers`. The post names Hypercorn and Granian as other ASGI servers. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- The post says the older Gunicorn-plus-Uvicorn-worker pattern is no longer the recommendation. It says the worker class was dropped in newer Uvicorn versions. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- The post says no one of its four commands is a complete production setup, and that knowing their defaults prevents shipping a dev server by accident. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Tensions and open questions

- The Gunicorn advice is time-dependent. The post gives no version or date for the change, and it tells readers to confirm the details in the FastAPI deployment docs. Not verified here. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- The post deliberately omits a deployment tutorial, so this page summarizes its guidance only.

## Related

- [[concepts/auto-reload]]
- [[tools/uvicorn]]
- [[tools/fastapi]]
- [[posts/what-happens-when-you-run-uv-run-fastapi-dev]]
