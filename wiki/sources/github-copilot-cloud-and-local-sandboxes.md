GitHub documentation on Copilot cloud and local sandboxes, cited by the post for the CLI's host execution default and opt-in sandbox modes.

## Reference

- Author or organization: GitHub
- Title: _About GitHub Copilot cloud and local sandboxes_
- URL: https://docs.github.com/en/copilot/concepts/about-cloud-and-local-sandboxes
- Date: not listed by the post; the post says it checked the page on August 15, 2026
- Document type and editorial status: vendor documentation (as listed); not further verified

## Cited by

- [[posts/coding-agent-execution-boundaries]] (inline, in the table of current coding-agent execution models)

## Used to support

- Without sandboxing, Copilot CLI commands run on the host as the user. Local OS sandboxing and a hosted sandbox are opt-in, public-preview modes; local sandboxing is off by default.
- When local sandboxing is enabled, network and Git/GitHub credentials remain available by default, and the built-in file-tool policy is best effort.
