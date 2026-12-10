Auto-reload is a development-server cycle that watches source files and restarts the whole server process when one changes, so the new code takes effect.

## Definition

A supervisor process watches files on disk and, on a change, stops the serving process and starts a new one that re-imports the application from scratch. The post stresses that this is a full restart, not an in-place patch of the running code. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## What the blog says

- Development mode enables auto-reload with two roles: a supervisor that watches files and a server process that imports the app and answers requests. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- The reload sequence is: detect the change, stop the server, start a new process, import modules again, run startup code again, and accept requests. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- `watchfiles` lets the supervisor use operating-system change notifications instead of polling timestamps. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- `watchfiles` is not guaranteed in every installation. Installing Uvicorn with its standard extras brings it along, per the post. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Everything held only in the old process is lost on reload: globals, in-process caches, open connections, loaded models, and background tasks. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- The post's example is a global counter that returns to `0` after a save, because the top-level assignment runs again in a new process. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- The post says the right place for state that must survive is a database, an external cache, or durable storage. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Reload is on for `fastapi dev` and `uvicorn main:app --reload`. It is off for `fastapi run` and for plain `uvicorn main:app`. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Tensions and open questions

- The post does not say which files are watched by default or how to change the watch list. Not stated.
- The post says it flags approximations. Its description of the reload sequence is a conceptual model; the post does not show logs or source to confirm the exact steps. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

> Maintainer note: "Reload loop" here is a process restart cycle. It is not the agentic loop in [[concepts/agentic-loop]]. The two share a word, not a mechanism.

## Related

- [[concepts/dev-server-vs-production]]
- [[concepts/lifespan-events]]
- [[tools/watchfiles]]
- [[tools/uvicorn]]
- [[tools/fastapi]]
- [[posts/what-happens-when-you-run-uv-run-fastapi-dev]]
