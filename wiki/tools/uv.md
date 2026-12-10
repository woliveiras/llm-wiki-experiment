uv is a Python package and project manager that prepares a project's environment and runs commands inside it.

## What it is

The post describes uv as a package and project manager, and stresses that it is not a web server. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## What the blog says

- In a directory with `pyproject.toml`, `uv run` identifies the project, reads dependencies, creates or reuses `.venv`, syncs installs with the lockfile, resolves the requested executable, and runs it with the project's interpreter. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Conceptually close to `.venv/bin/fastapi dev` (or `.venv\Scripts\fastapi.exe dev` on Windows), but not literally the same implementation. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Project setup in the post: `uv init` then `uv add "fastapi[standard]"`. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- It removes a category of environment bugs and makes the environment reproducible across machines. See [[concepts/virtual-environment]]. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

> Maintainer note: the post links the uv docs home page (docs.astral.sh/uv) inline; that URL is not in its References list, so it has no source page.

## Version-specific claims

- The post gives no uv version. Behavior described (default `.venv` location, lockfile sync on `uv run`) is as of the post date, 2026-07-23. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## Related

- [[concepts/virtual-environment]]
- [[tools/fastapi-cli]]
- [[sources/uv-running-commands-docs]]
- [[sources/uv-working-on-projects-docs]]
