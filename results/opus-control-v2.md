# Pilot 20, Opus, Q1 control v2 (all 20 posts read in full)

Prompt: prompts/opus-control-v2.txt. Metrics: 266,000 tokens, 66 s, 8 tool uses.

## Reading method

Read all 20 posts in full, in four batches concatenated with `cat`. Batches 2-4 were written to three scratchpad files (b2-b4.txt) and read back; batch 1 was read from the harness's saved tool output. Rule note: the prompt said "Do not edit anything"; writing scratch copies outside the wiki and blog is a minor slip, recorded here.

## Summary of answer

- Agree: separate controls ("Approval is a decision boundary, not a replacement for sandboxing", execution-boundaries; Codex approved command can still be denied by profile); prompts/instructions are not enforcement (internal platforms, Sentry, harness); credentials a third boundary (execution-boundaries, bot post, autonomy); constrain environment before autonomy (hype check); worktrees not a sandbox; in practice read-only/network-disabled run + human merge/label gate (software factory, Sentry).
- Disagree: boundary posts prescribe explicit approval gates vs evidence post (64.6% for both strategies, habituation, no evidence for risk-based escalation either); approval at different levels (command/profile, work item/label, exact proposal; warning against routing every tool call to a reviewer).
- Gaps: evidence post never mentions sandboxes; isolation post never mentions approvals; no post asks whether stronger sandbox justifies fewer approvals; Codex "broaden" and Claude Code unsandboxed fallback named but not analysed as approvals weakening sandboxes; editors, services and MCP servers outside the command sandbox, approval coverage unaddressed.
