Uvicorn is an ASGI server that opens the network port, parses HTTP, and runs an ASGI application such as a FastAPI app.

## What it is

An ASGI server, sometimes called an application server. The post says it handles the operational side, and that FastAPI cannot be reached over a network without one. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## What the blog says

- Uvicorn binds to a port, accepts connections, parses HTTP into ASGI events, calls the app, writes the response, and manages startup and shutdown. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- `fastapi dev` uses Uvicorn internally. The post treats `uvicorn main:app --reload` as the explicit form. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Uvicorn chooses the event loop (`asyncio` or `uvloop`) and the HTTP parser (`h11` or `httptools`) based on what is installed. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- The post says `uvloop` is not used on Windows the way it is on Linux and macOS. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Installing Uvicorn with its standard extras brings `watchfiles`, which enables reload. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- For production, the post suggests `uvicorn main:app --workers 4` without reload, and notes the old Gunicorn worker class has been dropped in newer versions. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Version-specific claims

- The post names no Uvicorn version. The claim that the Gunicorn worker class was dropped in "newer Uvicorn versions" has no version attached. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- The Windows `uvloop` behavior is stated as current. No version or date is given, and it was not verified. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Related

- [[concepts/asgi]]
- [[concepts/auto-reload]]
- [[concepts/dev-server-vs-production]]
- [[tools/watchfiles]]
- [[tools/fastapi]]
- [[posts/what-happens-when-you-run-uv-run-fastapi-dev]]
