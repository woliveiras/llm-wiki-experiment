watchfiles is a filesystem change-notification library that Uvicorn can use to detect source changes for auto-reload.

## What it is

A library for watching the filesystem. The post names it as the mechanism Uvicorn can use for reload, through operating-system notifications. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## What the blog says

- When available, watchfiles uses native operating-system change notifications instead of polling files by hand. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- The dev server's startup log can show that the reloader was started using WatchFiles. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- The post says it is not guaranteed to be installed. It depends on the dependencies installed and the environment. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Version-specific claims

- None. The post names no watchfiles version.

## Related

- [[concepts/auto-reload]]
- [[tools/uvicorn]]
- [[posts/what-happens-when-you-run-uv-run-fastapi-dev]]
