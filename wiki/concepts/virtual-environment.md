A virtual environment gives each Python project its own isolated set of installed packages.

## Definition

The post presents `venv` as the usual fix for installing everything into the global system Python. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])

## What the blog says

- Without isolation, all projects share one package set, so two apps needing different FastAPI versions cannot coexist, and the OS-managed Python can break. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- The classic workflow: `python -m venv .venv`, activate, `pip install`, run, and reactivate every time you return. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- `uv run` creates or reuses `.venv` and runs the command inside it, removing bugs such as using the global Python, forgetting to activate, installing into the wrong place, or environment drift between machines. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Because uv derives the environment from `pyproject.toml` and the lockfile each time, the post calls it predictable and reproducible across machines. ([[posts/what-happens-when-you-run-uv-run-fastapi-dev]])
- Each Git worktree may need its own Python virtual environment (or `node_modules`, Rust `target`, caches), which moves disk cost from Git objects to dependencies; sharing caches saves space but weakens isolation. ([[posts/why-git-worktrees-matter-coding-agents]])

## Tensions and open questions

- None recorded yet.

## Related

- [[tools/uv]]
- [[sources/uv-running-commands-docs]]
- [[sources/uv-working-on-projects-docs]]
- [[concepts/worktree-isolation]]
- [[posts/why-git-worktrees-matter-coding-agents]]
