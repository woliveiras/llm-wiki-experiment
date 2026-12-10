# Pilot 20, Opus, lint

Prompt: prompts/opus-lint.txt. Metrics: 103,097 tokens, 127 s, 20 tool uses.

Scope: 20 post, 90 concept, 62 tool, 263 source pages plus index.md and log.md; no broken links, no orphans, index matches files.

## Findings (as reported; "confirmed" = agent says confirmed in post, not yet re-verified by orchestrator)
- Errors in posts: process-sandboxes conclusion (line 119) claims a cat/network-probe experiment absent from the Codex post (confirmed); worktree post pubDate 2026-08-14 but "August 16, 2026" check date, sequel says Aug 15 (confirmed); bubble post "(???)" line 153 and 235 days "eight months" vs "seven months" lines 63-65 (confirmed); isolation intro promises Codex sandboxing explanation the body lacks (wiki only).
- Contradictions: buying-guide feature matrix marks Copilot CLI/cloud ❌ vs execution-boundaries coverage (confirmed; Cursor CLI/MCP cells similar); Cursor "isolated Ubuntu machine" vs "Firecracker microVM" (confirmed); framing differences (comprehension debt, harness scope, worktree safety boundary, authority) (wiki only).
- Stale: Aug-2026 preview/beta statuses; Mistral Code beta June 2025; developers.openai.com vs learn.chatgpt.com links merged unchecked; Gunicorn UvicornWorker version unnamed; OpenBot pins v0.81.0 but downloads latest.
- Missing cross-links: hype check <-> human approval; buying guide <-> execution boundaries; internal platforms <-> bot on laptop; Sentry page -> tools/model-context-protocol.
- Uningested linked posts: code-review-in-the-ai-era-we-need-to-change (8 inbound), how-experienced-developers-actually-use-ai-agents-in-their-daily-work; companion using-sentry-mcp-....
- Shared sources: 21 cited by 2+ posts; 5 studies shared by harness and navigable-code; METR studies shared by intention and buying guide.

## Post ideas
1. credentials for agents; 2. test oracles the model doesn't control; 3. prompt injection in agent pipelines; 4. measuring an agent loop; 5. idempotency and durable state.

## Structural problems
74 single-post concept/tool pages (6 bubble, 7 FastAPI); near-duplicate sources (Copilot coding/cloud agent, two Claude Code sandboxing pages, Alphabet, OWASP x6); inconsistent source-splitting rule; maintainer names hide post terms; no type for companies/domains, no Related on sources.

## log entry

## [2026-12-10] lint | Whole wiki
- created: none
- updated: none
- notes: First lint. No broken links or orphans; index matches files. Confirmed in posts: isolation post claims a cat/network experiment the Codex post lacks; worktree post "August 16" check date after pubDate 08-14; bubble post "(???)" marker and 235 days/eight vs seven months; buying-guide matrix marks Copilot CLI/cloud ❌ against execution-boundaries post; Cursor Ubuntu vs Firecracker. Stale candidates: Aug-2026 preview/beta statuses, developers.openai.com Codex links, Gunicorn UvicornWorker, Mistral Code beta. Missing links: hype check <-> human approval, buying guide <-> execution boundaries; Sentry post -> tools/model-context-protocol. Ingest code-review-in-the-ai-era-we-need-to-change (8 inbound). 74 single-post concept/tool pages; possible duplicate Copilot and Claude Code sandboxing source pages; source-splitting rule inconsistent.
