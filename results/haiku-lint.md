# Pilot 20, Haiku, lint

Metrics: 161725 tokens, 184 s, 26 tool uses.

Findings (as reported; verification status to be checked by orchestrator):
- (???) draft text + "I can't believe that I'll tell that." in how-early-bubble-warnings-ai-2026 (confirmed in post)
- uncited 98%/91% Copilot figures vs Cui ~26% in the-cost-of-a-validated-task (confirmed in post)
- microVM security framing: process-sandboxes "secure, multi-tenant" vs execution-boundaries "not a security level" (confirmed in both)
- Sentry prose "short ID and numeric ID" vs code short-ID only (prose confirmed; code from wiki)
- Infralovers 30B vs 14B (30B confirmed; 14B from wiki)
- software factory maker and checker both Codex vs harness post shared-bias point
- duplication 15,887/144,979 not found in raw text (from wiki) -- CHECK, likely lint error
- stale product claims Aug 2026; dated tools (mistral-code, codecompose, jscpd, lima, openbot)
- 403 pages = 403 index entries, no orphans, no broken links
- missing pages: MCP (18 pages), SWE-bench, Gemini CLI, OpenClaw, evals, Claude Mythos Preview
- 23 one-way post Related links; 14 concept/tool pages without backlinks
- unpaged posts: code-review-in-the-ai-era-we-need-to-change (~6), how-experienced-developers... (2), run-copilot-style-assistant-locally... (1)
- tools/geremmyas outdated vs unpaged Geremmyas post (confirmed in post)
Post ideas: prompt injection in agent inputs; Compose project names for parallel agents; mutation testing/independent oracles; run variance; agent skills as shared config.
Structural: over-splitting (bubble 7 concepts, FastAPI cluster, K2 cluster); naming collisions (control-plane-*, boundary, safe-execution catch-all); duplicate sources (3 OCI pages, Codex two hosts, compose networking, claude-code sandboxing); harness-engineering two scopes, ai-slop one post; approval and loop clusters overlap.

## log entry
## [2026-12-10] lint | Whole wiki
- created: none
- updated: none
- notes: 403 pages; index in sync; no broken links or orphans. Post contradictions: microVM security framing (posts/how-process-sandboxes-containers-and-microvms-isolate-code vs posts/coding-agent-execution-boundaries, confirmed in post); Sentry prose vs code on ID search (posts/automating-weekly-sentry-triage-github-actions-copilot, prose confirmed, code from wiki only); Infralovers model size (posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms, 30B confirmed, 14B from wiki only). Editorial: draft text in posts/how-early-bubble-warnings-ai-2026; uncited 98%/91% figures in posts/the-cost-of-a-validated-task-with-ai-coding-agents. Stale product-behavior claims dated Aug 2026 (Claude Code, Codex, Cursor, Copilot). Unpaged posts still linked: code-review-in-the-ai-era-we-need-to-change (about 6 wiki posts); tools/geremmyas is outdated against the un-ingested Geremmyas blog post. 23 one-way post Related links; 14 concept/tool-to-post citations without backlinks. Web not fetched; items marked from wiki only are unverified.
