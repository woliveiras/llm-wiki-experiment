The author's public GitHub template repository for the software-factory tutorial, with a Go todo API, GitHub Actions workflows, role prompts, and a Python test suite for the factory.

## What it is

A GitHub template repository (`woliveiras/github-software-factory`) that the tutorial copies with `gh repo create --template`. It contains the Go API, the workflows, and the role prompts for Issue to Code, Code Review, QA, Repair PR, Documentation, and Incident Response. ([[posts/software-factory-with-github-actions]], [[sources/github-software-factory-repository]])

## What the blog says

- The baseline checks are `go vet ./...`, `go test -race ./...`, and `python3 -m unittest discover -s factory/tests -v`. The Python suite runs a failing Go test against a seeded regression. ([[posts/software-factory-with-github-actions]])
- The repository needs two Actions secrets, `OPENAI_API_KEY` and `FACTORY_APP_PRIVATE_KEY`, and two variables, `FACTORY_APP_ID` and `FACTORY_BOT_LOGIN`. The tutorial sets the variable `FACTORY_ENABLED` to `true` and creates the labels `agent-ready` and `agent-repair`. ([[posts/software-factory-with-github-actions]])
- The tutorial's example change adds a `limit` query parameter to `GET /todos`. It accepts an integer from 1 to 100, returns JSON `400` for invalid input, and applies the completion filter before counting toward the limit. ([[posts/software-factory-with-github-actions]])
- The post links the six role prompts in `factory/prompts/`. It describes their contents but does not quote them. ([[posts/software-factory-with-github-actions]], [[sources/github-software-factory-repository]])
- The post reports recorded runs in the repository, including PR #3 (completion filter), PR #4 (documentation draft), issue #2 (smoke incident), PR #8 (review repair), and PR #9 (check repair). ([[posts/software-factory-with-github-actions]])

## Version-specific claims

- The post requires Go 1.27 and Python 3.11 or later. The versions are as the post states them on its publication date (2026-11-30). Not verified.
- The recorded runs are dated November 29, 2026 in the post's References list. Not checked.

## Related

- [[tools/github-actions]]
- [[tools/codex]]
- [[concepts/software-factory]]
- [[posts/software-factory-with-github-actions]]
