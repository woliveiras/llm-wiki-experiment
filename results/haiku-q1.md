# Pilot 20, Haiku, Q1 (wiki)

Metrics: 123723 tokens, 43 s, 30 tool uses.

Answer summary:
- Agree: permission/approval vs sandbox are different controls; Codex approval policy does not strengthen/weaken sandbox; sandbox follows the process tree; credentials separate boundary; approval should name the exact effect (autonomy, bot posts).
- Disagree/unsettled: Codex "broaden" vs "does not strengthen or weaken" (raw-checked); gate design (single start gate in Sentry/software factory vs per-action money approvals in autonomy vs no general answer in approval-evidence; Chen 64.6%); Yan/Yu habituation; Claude Code runs unsandboxed if sandbox cannot start unless failIfUnavailable vs safe-execution "stop when boundary unavailable"; worktree as control (hype check) vs not a sandbox (worktrees post).
- Gaps: no approval-policy concept page; Claude Code approval modes/MCP coverage; Codex worktree chats sandboxing; no miss rate for escalation triggers; who can apply approval labels.

Files: AGENTS.md, index.md, 17 wiki pages, 1 raw-post grep. NOTE: the raw grep went to the main repo path /src/content/blog/how-codex-sandboxes-local-commands.mdx (same file content via symlink target), not the pilot folder. Several early opens failed (missing wiki/ segment).

## log entry
## [2026-12-10] query | Approvals and sandboxes across the blog
- created: none
- updated: none
- notes: Answered from wiki concept and post pages; no pages edited. Raw check: src/content/blog/how-codex-sandboxes-local-commands.mdx (lines 13, 21, 27, grep only) confirmed the "approval can broaden the available action" sentence, which the wiki marks as ambiguous. Gaps for a lint pass: no approval-policy concept page; Claude Code approval modes and MCP sandbox coverage not described; Codex worktree-chat sandboxing open; no measured miss rate for escalation triggers; approval-label permissions unverified. Possible new page (not filed, needs human request): concepts/approval-versus-sandbox.md. Claude Code default of running unsandboxed on sandbox failure conflicts with the stop-when-unavailable rule in safe-execution; both kept.
