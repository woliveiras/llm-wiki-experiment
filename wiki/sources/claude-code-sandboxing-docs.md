Anthropic documentation on Claude Code sandboxing, cited by the post for local Bash sandboxing, platform support, and the unsandboxed fallback.

## Reference

- Author or organization: Anthropic
- Title: _Claude Code sandboxing_
- URL: https://code.claude.com/docs/en/sandboxing
- Date: not listed by the post; the post says it checked the page on August 15, 2026
- Document type and editorial status: vendor documentation (as listed); not further verified

## Cited by

- [[posts/coding-agent-execution-boundaries]] (inline, in the table of current coding-agent execution models)

## Used to support

- Claude Code local runs on the local machine with permissions and optional OS sandboxing for Bash on supported platforms.
- Native Windows sandboxing is unsupported. A startup failure warns and runs unsandboxed by default unless `sandbox.failIfUnavailable` is enabled. The body says an unsandboxed retry is a separate policy.

> Maintainer note: This is a different Anthropic page from [[sources/anthropic-claude-code-sandboxing]], which is an October 2025 engineering article. The two are not the same document.
