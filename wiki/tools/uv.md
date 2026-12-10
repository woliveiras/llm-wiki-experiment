uv is a Python package and project manager that prepares a project's environment and then runs a command inside it.

## What it is

A Python package and project manager. The post says it is not a web server: it selects the environment and hands control to the command. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## What the blog says

- The example project is set up with `uv init` and `uv add "fastapi[standard]"`. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- In a directory with `pyproject.toml`, `uv run` finds the project, reads its dependencies, creates or reuses a `.venv`, syncs dependencies with the lockfile, resolves the executable, and runs it. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- The post says the environment is predictable and reproducible across machines because it is derived from `pyproject.toml` and the lockfile each time. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- The post names global-install conflicts, forgotten activation, and environment drift as the bugs `uv run` removes. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Version-specific claims

- None. The post names no uv version.

## Related

- [[tools/fastapi]]
- [[tools/uvicorn]]
- [[posts/what-happens-when-you-run-uv-run-fastapi-dev]]
