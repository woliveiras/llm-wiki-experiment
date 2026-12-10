# Pilot 20, Haiku, Q2 (wiki)

Metrics: 106753 tokens, 43 s, 20 tool uses.

Answer (summary of report): 7 steps — (1) named test command + stop rules [hype-check, stop-conditions]; (2) execution boundary before first unattended run; worktree isolates source only; credentials as authority; no publish rights [isolation-boundaries, execution-boundaries, safe-execution]; (3) per-task service resources [isolation-boundaries]; (4) tests out of agent's control, gate in harness [independent-oracle, executable-controls, harness]; (5) record the run [harness, execution-boundaries]; (6) check the suite: coverage vs expectations, 77.0% surviving mutants SWE-bench Verified [independent-oracle, mutation-testing]; (7) scope unattended work by risk [hype-check, proportional-verification].
Uncertainty: vendor behavior dated 2026-08-15, unverified.

Files: AGENTS.md, index.md, 11 wiki pages (posts: harness, execution-boundaries, hype-check; concepts: independent-oracle, proportional-verification, safe-execution, stop-conditions, executable-controls, isolation-boundaries, mutation-testing), 1 raw post grep (coding-agent-execution-boundaries, lines 518-549).
Proposed synthesis page (not filed): concepts/unattended-test-runs.

## log entry
## [2026-12-10] query | Setting up an unattended test-suite agent on a laptop
- created: none
- updated: none
- notes: Answered from wiki pages (12 wiki pages plus index). One raw-post check: grep of blog coding-agent-execution-boundaries.mdx for boundary and stop rules, lines 518-549. Answer is synthesis across posts; no post evaluated an unattended laptop setup end to end. Vendor product behavior is dated August 15, 2026 and unverified. Possible synthesis page proposed, not filed.
