ASGI is the interface between an ASGI server and a Python web application: the application is an async callable that receives a scope, a receive function, and a send function.

## Definition

A contract that lets a server and an application talk without knowing each other's internals. The application is called once per connection with `scope`, `receive`, and `send`; the server parses the network bytes, and the app answers through `send`. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## What the blog says

- ASGI is an interface, so the server and the app can be swapped independently. Uvicorn is one ASGI server, and FastAPI produces an ASGI application. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- The post calls ASGI the asynchronous successor to WSGI, which Flask and Django were built on. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- The post traces a lineage: CGI starts a process per request, WSGI calls a synchronous callable, and ASGI calls an asynchronous one. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- The async design supports concurrent requests without one OS thread per connection, WebSockets, and startup and shutdown events. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- The post gives a framework-free example in which the app awaits `receive()` and then sends `http.response.start` and `http.response.body` events. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- The `scope` dictionary carries a `type` of `"http"`, `"websocket"`, or `"lifespan"`. Lifespan startup and shutdown use the same message channel. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- FastAPI's `__call__(scope, receive, send)` is the entry point that Uvicorn calls for each request. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Tensions and open questions

> Maintainer note: The post's ASGI example and message names are its own illustration. They were not checked against the ASGI specification, which the post cites but does not quote.

## Related

- [[concepts/lifespan-events]]
- [[concepts/auto-reload]]
- [[tools/uvicorn]]
- [[tools/starlette]]
- [[tools/fastapi]]
- [[posts/what-happens-when-you-run-uv-run-fastapi-dev]]
