# Pilot 20, Opus, Q1 (wiki)

Prompt: prompts/opus-q1.txt. Metrics: 78,268 tokens, 48 s, 7 tool uses.

## Summary of answer

- Relation: two separate controls (approval = consent, sandbox = what the process can do); Codex "does not weaken or strengthen the OS sandbox".
- Agreement: no post treats approval as sufficient; approval should show the concrete effect and bind to the exact proposal; autonomy grows only after constraining the environment.
- Disagreement/difference: what "sandboxed" means (hype check: protects secrets from reads vs Codex :workspace does not limit reads); command-level vs task-level (label) approval; "authority" and "permission" used in two senses.
- Gaps: Codex "approval can broaden the available action" unresolved (raw check, line 27); no post links approver attention/habituation to sandbox strength; Claude Code sandbox internals undescribed.
- Proposed filing concepts/approval-vs-sandbox (not filed).

## Files opened

AGENTS.md, index.md (grep), log.md (tail); wiki: concepts/approval-policy, process-sandbox, permission-profile, agent-autonomy, execution-authority-accountability, approval-habituation, posts/how-codex-sandboxes-local-commands. Raw: how-codex-sandboxes-local-commands.mdx (grep only, "broaden" sentence).

## log entry

## [2026-12-10] query | How do approvals and sandboxes relate across the blog?
- created: none
- updated: none
- notes: Answered from concepts/approval-policy, process-sandbox, permission-profile, agent-autonomy, execution-authority-accountability, approval-habituation and posts/how-codex-sandboxes-local-commands. One raw check of how-codex-sandboxes-local-commands.mdx (line 27, "An approval can broaden..."): the surrounding lines don't explain how it fits with "does not weaken or strengthen the OS sandbox", so the open maintainer note stands. Gaps: no post connects approver attention to sandbox strength, and Claude Code's sandbox internals are still not described. Suggested filing concepts/approval-vs-sandbox as a synthesis page; not filed.
