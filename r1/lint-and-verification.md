# Lint (89134 tok, 65s, 10 tool uses) + my verification
Confirmed by me in the .mdx files:
1. sandboxes post l.119 says codex post runs cat + network probe; codex post has none.
2. sandboxes post intro (l.13) promises to explain Codex sandboxing; body defers to other post.
3. cost post l.135 "98% more PRs and 91% more review time" no reference; Cui l.61 ~26%.
4. cost post l.71-77 Artificial Analysis, RUNTA/Baseten, CursorBench, Spotify: no References entries.
5. cost post table l.159: Gemini CLI/Antigravity ❌ on "CLI / terminal" (table titled "Features mentioned").
6. codex post l.21 vs l.27 approval wording tension.
7. autonomy post l.99 "The diagram, actually, shows"; l.52/54 near-duplicate lead-ins.
8. bot post l.98 "four routes from the guest to the host": 2 of 4 are host->guest (wording).
9. Cross-links: autonomy post links 0 posts; bot post links 1.
Lint error caught by me: "every post cites only under References" -> false for human-approval post (6 inline external links). Lint had marked it "from wiki only".
Wiki size: 88 pages, 18549 words vs 17215 words of source. 6 ingests total ~524k subagent tokens, ~13 min.
Schema proposals across ingests: source naming rule; dangling links to un-ingested posts; evidence status; inferred-support marker; contradictions section; glossary/terminology; multi-document refs.

## Model note (2026-12-10)
Opus run preserved as tag `opus-run` in llm-wiki git. Haiku run (after the Opus run, same six posts) on branch `haiku-run` from schema commit e96ebc8.
Gist body says nothing about using a cheaper model; only "cost of maintenance is near zero" and "your LLM of choice". Comments debate: some use small/cheap models (qwen3:14b, gemini flash-lite), one says consolidation needs a capable model.
