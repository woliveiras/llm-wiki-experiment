# Pilot 20, Opus, Q2 (wiki)

Prompt: prompts/opus-q2.txt. Metrics: 80,441 tokens, 45 s, 6 tool uses.

## Summary of answer

Ten ordered steps, each cited to a post page; stated as maintainer synthesis (no single post covers unattended local test runs):
1. decide what a mistaken run can reach; smallest boundary or stop (running-a-bot, execution-boundaries)
2. own worktree, "not a sandbox" (worktrees)
3. execution boundary: Codex :workspace profile or container/VM; avoid Docker socket, --privileged, host network, home mount, SSH agent; bind mounts write back; VM can reach host loopback
4. per-task DB and ports (execution-boundaries)
5. short-lived task-scoped credentials (concepts/least-privilege-credentials)
6. approvals are not the control (execution-boundaries, codex)
7. run limits and spending caps (running-a-bot); execution budget vs business limits (autonomy)
8. verify the boundary first: marker-file loopback test, no mounts, no SSH_AUTH_SOCK (running-a-bot)
9. independent verification; record actions not reasoning (harness)
10. deliberate cleanup of task-owned resources (execution-boundaries)

Caveats: Codex details dated 2026-11-23; editor and MCP servers run outside the sandbox.
Proposed filing a synthesis page concepts/unattended-local-agent-setup (not filed).

## Files opened

AGENTS.md, index.md, log.md (tail), then wiki pages: posts/coding-agent-execution-boundaries, posts/how-codex-sandboxes-local-commands, posts/why-git-worktrees-matter-coding-agents, posts/running-a-bot-without-access-to-personal-files, posts/how-much-autonomy-should-an-ai-agent-have, posts/how-process-sandboxes-containers-and-microvms-isolate-code, posts/how-to-build-a-reliable-coding-agent-harness, posts/human-approval-agent-workflows-evidence (read, not cited), concepts/least-privilege-credentials, concepts/task-environment-lifecycle. Raw posts opened: none.

## log entry

## [2026-12-10] query | Setting up a coding agent to run the test suite unattended on a laptop
- created: none
- updated: none
- notes: Answered from wiki pages only; no raw posts opened. No single post covers this scenario; the ordered setup (decide reach, worktree, execution boundary, task service resources, scoped credentials, approval is not the control, run limits, pre-run boundary check, independent verification, cleanup) is maintainer synthesis across coding-agent-execution-boundaries, how-codex-sandboxes-local-commands, why-git-worktrees-matter-coding-agents, running-a-bot-without-access-to-personal-files, how-much-autonomy-should-an-ai-agent-have, how-process-sandboxes-containers-and-microvms-isolate-code, and how-to-build-a-reliable-coding-agent-harness. Gap: no post explicitly treats unattended local test runs, and "run limits and spending caps" comes from a non-coding laptop-agent post. Codex profile details are version-sensitive (2026-11-23). Proposed filing as a synthesis page (e.g. concepts/unattended-local-agent-setup); not filed.
