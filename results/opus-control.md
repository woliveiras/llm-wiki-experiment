# Pilot 20, Opus, Q1 control (raw posts, no wiki)

Prompt: prompts/opus-control.txt. Metrics: 105,352 tokens, 56 s, 9 tool uses.

## Reading method (differs from a full read)

Read in full: coding-agent-execution-boundaries, how-codex-sandboxes-local-commands, human-approval-agent-workflows-evidence, how-much-autonomy-should-an-ai-agent-have.
Grep excerpts / line ranges: hype-check, process-sandboxes, worktrees, internal-developer-platforms, harness, running-a-bot, cost-of-a-validated-task, software-factory, sentry-triage.
Keyword scan only (no approval/sandbox terms found): your-code-looks-professional, uv-run-fastapi-dev, writing-code-agents-can-navigate, 3d-printing, duplication, bubble-warnings, intention.
The agent chose this triage itself; the prompt allowed it. Compare with the Haiku control's method before comparing token counts.

## Summary of answer

- Agree: two separate controls failing independently; credentials bypass local isolation so destructive/external actions need their own gate; layered harness (worktree, sandbox, scoped creds, review); approval names the concrete effect; hitting a sandbox limit escalates to a person.
- Pull apart (also describes Codex approval as "a tool-level policy that can widen a session's access", without calling it a tension): prescription vs evidence (human-approval post skeptical: per-action approval did not beat risk-based escalation, habituation); "approval" means tool policy vs business authorization vs label gate.
- Gaps: approval-evidence post never mentions sandboxes; Claude Code unsandboxed fallback and VS Code/Copilot CLI sandbox off by default not followed up; Anthropic "Beyond permission prompts" listed but not developed in hype check; Sentry pipeline has no stated sandbox; software factory pairs read-only sandbox with maintainer decision without relating them.
