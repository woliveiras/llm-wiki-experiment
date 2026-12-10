An approval policy decides which agent operations need human consent; it is a decision boundary separate from the sandbox that limits what a process can technically do.

## Definition

"Permission and sandbox are separate concepts": permission decides whether an operation needs consent; a sandbox limits what a process can do. Either can be broad, unavailable, disabled, or reopened through a mount, socket, tool, or credential. ([[posts/coding-agent-execution-boundaries]])

## What the blog says

- Approval records make the environment observable, but "approval is a decision boundary, not a replacement for sandboxing." A prompt can stop a cooperative mistake; it does not make a permitted command harmless or prove what a generated command means. ([[posts/coding-agent-execution-boundaries]])
- Require explicit approval for destructive or externally visible actions, and treat credentials and approvals as independent from local isolation. ([[posts/coding-agent-execution-boundaries]])
- Codex local tasks pair OS sandbox controls with a separate approval policy, both configurable and bypassable. See [[tools/codex]]. ([[posts/coding-agent-execution-boundaries]])
- Claude Code local combines permissions with optional OS sandboxing for Bash; an unsandboxed retry is separate policy. See [[tools/claude-code]]. ([[posts/coding-agent-execution-boundaries]])
- Cursor's local Agent has run modes and approvals; "Run Everything" auto-runs tool calls without the run-mode sandbox or classifier, and the classifier is not a security boundary. See [[tools/cursor]]. ([[posts/coding-agent-execution-boundaries]])
- VS Code agent mode uses approvals for commands and permissions for built-in file tools, with an optional preview terminal sandbox. See [[tools/github-copilot]]. ([[posts/coding-agent-execution-boundaries]])
- The post's `AGENTS.md` policy says selecting a boundary does not authorize provisioning, reconfiguration, external mutations, or destructive cleanup. ([[posts/coding-agent-execution-boundaries]])
- The platform post requires human approval for irreversible actions alongside sandboxes and scoped credentials. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- In the Sentry triage design, a human approves or rejects each candidate before any agent starts; labels (`awaiting-approval`, `copilot-approved`, `copilot-rejected`, `copilot-delegated`) form the state machine, and the GitHub Issue is the durable approval record. See [[concepts/control-and-execution-planes]]. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- A label is an authorization control only when trusted maintainers alone can apply it; otherwise use a protected GitHub Environment with required reviewers. Slack notifies but does not record decisions. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Approval does not stop at the start: CI, branch protection, code owners, and human merge approval stay unchanged, and "a score is not permission." ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])

## Tensions and open questions

> Maintainer note: [[posts/hype-check-on-loop-engineering]] puts permissions inside the harness and [[concepts/executable-controls]] lists approvals among controls. This post adds that approval alone is not containment. The posts agree; none treats approval as a sufficient boundary.

> Maintainer note: earlier posts discuss approval of individual agent operations (commands, file edits). The Sentry triage post approves whole tasks before delegation. Both treat approval as one layer among sandboxing, credentials, and review.

## Related

- [[concepts/process-sandbox]]
- [[concepts/least-privilege-credentials]]
- [[concepts/executable-controls]]
- [[concepts/isolation-boundaries]]
- [[sources/openai-agent-approvals-security]]
- [[sources/claude-code-permissions]]
- [[sources/cursor-agent-run-modes]]
- [[sources/vscode-agent-approvals]]
- [[posts/coding-agent-execution-boundaries]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
- [[tools/github-actions]]
- [[posts/automating-weekly-sentry-triage-github-actions-copilot]]
