A permission decides whether an operation needs consent. A sandbox limits what a process can technically do. Either can be broad, disabled, or reopened, and the two are documented differently across coding-agent products.

## Definition

Permission and sandbox are separate controls. The post uses the distinction to explain why an approval prompt does not stop a permitted command from doing harm, and why a sandbox does not decide whether a human should be asked. ([[posts/coding-agent-execution-boundaries]])

## What the blog says

- Permission and sandbox are separate concepts. Either can be broad, unavailable, disabled, or reopened through a mount, socket, tool, or credential. ([[posts/coding-agent-execution-boundaries]])
- Approval is a decision boundary, not a replacement for sandboxing. A prompt can stop a cooperative mistake, but it does not make a permitted command harmless. ([[posts/coding-agent-execution-boundaries]])
- A permission policy can allow, block, or ask, but it does not explain how a system decides which actions need a person. That is a separate design question, covered by escalation. ([[posts/human-approval-agent-workflows-evidence]], [[concepts/risk-based-escalation]])
- Codex local tasks run commands under OS sandbox controls by default, with a separate approval policy. The post says both are configurable and can be bypassed. ([[posts/coding-agent-execution-boundaries]])
- Within Codex, the approval policy asks "is this action authorized now?", and the permission profile asks "which operations are possible after authorization?" A command can be approved and still fail if its profile denies the operation. ([[posts/how-codex-sandboxes-local-commands]], [[concepts/permission-profile]])
- Claude Code local runs use permissions, with optional OS sandboxing for Bash on supported platforms. If the sandbox fails to start, the default is to warn and run unsandboxed unless `sandbox.failIfUnavailable` is set. ([[posts/coding-agent-execution-boundaries]])
- Cursor's "Run Everything" mode auto-runs tool calls without the run-mode sandbox or classifier. The post says separate browser, deletion, and external-file protections may still intervene. ([[posts/coding-agent-execution-boundaries]])
- GitHub Copilot's CLI runs commands on the host as the user unless a sandbox is enabled, and local sandboxing is off by default. ([[posts/coding-agent-execution-boundaries]])
- The official documentation does not give a comparable escape-resistance benchmark, so the post says its product table cannot support a security ranking. ([[posts/coding-agent-execution-boundaries]])
- A sandbox is a policy attached to a process that narrows its operations in the environment it runs in. It is not a separate machine. ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]])

## Tensions and open questions

> Maintainer note: The product rows are the post's reading of vendor documentation checked on August 15, 2026. They are not verified here, and they can change with each release.

> Maintainer note: The post's point that approval is not sandboxing matches [[concepts/safe-execution]], which says permissions should match the task. Neither page says how to measure whether a given permission setting is enough.

## Related

- [[concepts/coordination-versus-containment]]
- [[concepts/ambient-authority]]
- [[concepts/safe-execution]]
- [[concepts/risk-based-escalation]]
- [[concepts/permission-profile]]
- [[concepts/process-scoped-sandbox]]
- [[posts/how-codex-sandboxes-local-commands]]
- [[tools/claude-code]]
- [[tools/codex]]
- [[tools/cursor]]
- [[tools/github-copilot]]
- [[posts/coding-agent-execution-boundaries]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
