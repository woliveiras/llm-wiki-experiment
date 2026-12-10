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
- A permission policy (allow, block, ask) does not by itself explain how a system decides which actions need approval; that is the job of an escalation mechanism. See [[concepts/human-oversight-strategies]]. ([[posts/human-approval-agent-workflows-evidence]])
- "An approval button records a decision", not what the person checked or what evidence supported it. ([[posts/human-approval-agent-workflows-evidence]])
- In Yan's study, user-authored permission rules cut approval requests but not reliably total intervention time, and blocked fewer out-of-scope actions than per-action approval; 81.4% of rules chose "ask." ([[posts/human-approval-agent-workflows-evidence]])
- In Codex, an approval policy decides whether an action may run or retry without separate approval, and "does not weaken or strengthen the OS sandbox"; the [[concepts/permission-profile]] decides which operations are possible. An approved command can still fail on a profile denial. ([[posts/how-codex-sandboxes-local-commands]])
- If an agent must send mail, the approval should show the recipient and attachment, not a request to approve finishing the task; sending results later is a separate permission decision. ([[posts/running-a-bot-without-access-to-personal-files]])
- In the software factory, labels are authorization: `agent-ready` delegates an issue and `agent-repair` opts a PR into one repair, and the workflow checks that the labeler has write access. The maintainer still marks the draft ready and merges. ([[posts/software-factory-with-github-actions]])
- Approval should show the concrete effect (for example, a refund amount, order, and payment method), be bound to that exact proposal, and be rechecked against current permissions and state when the run resumes. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- Place approval where someone holds information that could change the decision; routing every tool call to one reviewer spends time on reads that are easy to verify. See [[concepts/delegation-contract]]. ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## Tensions and open questions

> Maintainer note: [[posts/hype-check-on-loop-engineering]] puts permissions inside the harness and [[concepts/executable-controls]] lists approvals among controls. This post adds that approval alone is not containment. The posts agree; none treats approval as a sufficient boundary.

> Maintainer note: earlier posts discuss approval of individual agent operations (commands, file edits). The Sentry triage post approves whole tasks before delegation. Both treat approval as one layer among sandboxing, credentials, and review.

> Maintainer note: the evidence post questions approval from the human side: earlier posts treat approval as a boundary layer, while this one asks what the approver can actually know and change. See [[concepts/execution-authority-accountability]].

> Maintainer note: the Codex post says approval does not change the sandbox, but also that "an approval can broaden the available action for a session." It does not explain how both hold; possibly approval of an escalated or out-of-sandbox action. Worth a human look.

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
- [[sources/yan-user-authored-permission-policies]]
- [[concepts/human-oversight-strategies]]
- [[concepts/execution-authority-accountability]]
- [[posts/human-approval-agent-workflows-evidence]]
- [[concepts/permission-profile]]
- [[posts/how-codex-sandboxes-local-commands]]
- [[posts/running-a-bot-without-access-to-personal-files]]
- [[posts/software-factory-with-github-actions]]
- [[concepts/delegation-contract]]
- [[concepts/agent-autonomy]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
