The development server optimizes for fast feedback, while production optimizes for stability, observability, and predictable operation.

## Definition

The post's boundary: the dev server and a production deployment are "different tools for different jobs." ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## What the blog says

- Command defaults: `fastapi dev` reload on, host `127.0.0.1`; `fastapi run` reload off, host `0.0.0.0`; `uvicorn main:app` with or without `--reload` uses Uvicorn's default host. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- `127.0.0.1` is loopback, reachable only from your machine; `0.0.0.0` listens on all interfaces, which suits containers. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Never run auto-reload in production. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Production usually combines containers, replicas, a load balancer, an orchestrator or supervisor (Kubernetes, systemd), health checks, structured logs, metrics, tracing, environment-variable config, and secret management. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Production still uses an ASGI server; Uvicorn is capable there, without reload and often with `--workers`. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- None of the four commands is by itself a complete production setup. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- The author deliberately does not give a deployment tutorial because it depends on where you deploy. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Tensions and open questions

- The post says advice on Gunicorn with Uvicorn workers has changed over recent years and depends on versions; see [[tools/uvicorn]]. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Related

- [[concepts/auto-reload]]
- [[tools/uvicorn]]
- [[tools/fastapi-cli]]
- [[sources/fastapi-deployment-docs]]
