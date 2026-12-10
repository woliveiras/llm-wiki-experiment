ASGI (Asynchronous Server Gateway Interface) is the contract that defines how a Python server and a web application talk to each other.

## Definition

The post stresses that ASGI is an interface: if both server and app speak it, either can be swapped independently. An ASGI app is a coroutine called with three arguments, `scope`, `receive`, and `send`. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## What the blog says

- ASGI is the asynchronous successor to WSGI, the synchronous interface behind Flask and Django. The lineage runs CGI (process per request), WSGI (synchronous callable), ASGI (asynchronous callable). ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- The async design makes practical: async code, many concurrent connections without a thread per connection, WebSockets, startup and shutdown events. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- `scope` describes the connection and its `type` (`http`, `websocket`, or `lifespan`); the app pulls events with `receive` and pushes events with `send`. The server owns the socket. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- An HTTP response is an `http.response.start` event followed by one or more `http.response.body` events. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Lifespan startup and shutdown are just more message types on the same interface. See [[concepts/lifespan-events]]. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- FastAPI's `__call__(scope, receive, send)` is an ASGI app; Starlette does the raw messaging for you. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Because ASGI is a contract, the same app can run under Uvicorn or another ASGI server such as Hypercorn or Granian. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Tensions and open questions

- The post says you need not memorize byte-level protocol details to work productively. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Related

- [[tools/uvicorn]]
- [[tools/fastapi]]
- [[tools/starlette]]
- [[concepts/async-endpoints]]
- [[sources/asgi-specification]]
