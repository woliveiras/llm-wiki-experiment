# Orchestrator verification of pilot-20 findings (against src/content/blog)

| Finding | Reported by | Check | Verdict |
|---|---|---|---|
| "(???)" draft marker, bubble post line 153 | Haiku #12, Opus #12, Haiku lint | grep | confirmed |
| "I can't believe that I'll tell that." bubble post line 149 | Haiku lint | grep | confirmed (draft-sounding phrasing) |
| Copilot "98% more PRs and 91% more review time" uncited, line 135; Cui ~26% line 61 | Haiku #17, Opus #17, Haiku lint | grep | confirmed |
| Infralovers 30B + 8B (line 198) vs "same 14-billion-parameter model" (line 200) | Haiku #6, Opus #6, Haiku lint | grep | confirmed |
| Duplication counts 15,887 / 144,979 "not found in raw text" | Haiku lint | grep: present at line 67 | LINT ERROR (false negative) |
| microVM framing conflict: Firecracker "secure, multi-tenant" (line 77) vs "microVM ... not a security level" (execution-boundaries line 172) | Haiku #16, Haiku lint | grep | quotes confirmed; contradiction is debatable (purpose vs category) |
| Warburg gap "235 days, roughly eight months" (line 63) vs "seven months had passed" (line 65), bubble post | Opus #12, Opus lint | sed | confirmed (235 days ≈ 7.7 months; the two phrasings disagree) |
| Worktree post pubDate 2026-08-14 but "checked ... on August 16, 2026" (line 197); execution-boundaries pubDate 08-15 says checked Aug 15 (line 383) | Opus lint, earlier ingest notes | grep | confirmed (check date after publication date) |
| Isolation post conclusion (line 119) says the Codex post "runs `cat` and a network probe under different profiles" | Opus #16, Opus lint | grep: Codex post has 0 code fences, no cat/probe | confirmed |
| Isolation intro (line 13) promises to "explain how Codex sandboxes local commands"; Codex appears only at lines 13, 119, 123 | Opus lint (wiki only) | grep | confirmed (promise not delivered in body) |
| Cost post matrix "Features mentioned for each tool": Copilot ❌ CLI and ❌ cloud agents; execution-boundaries covers Copilot CLI sandboxes and Copilot cloud agent (lines 394-395) | Opus lint | sed/grep | confirmed inconsistency between posts; heading says "mentioned", so it may be scoped to the post, but readers will read it as availability |
| Cursor "isolated Ubuntu machine" (worktrees line 211) vs "Dedicated managed Firecracker microVM" (execution-boundaries line 392) | Haiku and Opus ingests, Opus lint | grep | quotes confirmed; cite different Cursor docs (background-agent vs cloud-agent security); compatible, not a contradiction, but unreconciled |
| API route US\$ 28.67 does not reproduce | Haiku #17 | recomputed | partly right: basic 25.39 and premium 22.50 reproduce from stated inputs (40 attempts, minutes, US\$ 50/h, plan + US\$ 10 infra); API labor alone gives 28.28, and 28.67 implies ≈ US\$ 12.78 of API spend that the post never states. Missing input, not an arithmetic error |
| Sentry dedup: prose (lines 503, 1441) says search short ID and numeric ID; workflow searches `short_id` only (lines 1136-1146) | earlier ingests | sed | confirmed |
| Sentry selector implements ~6 of 11 hard gates | earlier ingests | read exclusionReason | confirmed approximately: code checks status, lookback, feedback, title-noise, evidence (+ min events, not a listed gate); dedup in workflow; no checks for production env, project→repo, cooldown, destructive/auth work, budget. Post calls it "a small example" but says "The selector applies the hard gates" without listing omissions |
| Claude Code runs unsandboxed on sandbox startup failure | earlier ingests | grep line 389 | confirmed the post documents it ("startup failure warns and runs unsandboxed"); `failIfUnavailable` not mentioned. Gap against the post's own "stop when the boundary is unavailable" rule, not an error |
| Codex "An approval can broaden the available action for a session" (line 27) vs approval "does not weaken or strengthen the OS sandbox" | Haiku and Opus Q1, ingests | grep | quote confirmed; unexplained tension, interpretation needed |
| CodeCompose "more than nine languages" (line 106) vs "across nine languages" (line 110) | Opus #6 | grep | confirmed minor inconsistency |
| OpenBot advisory: body says "OpenBot published an advisory" (line 37); reference credits Sniezka1927 (line 245) | Opus #18 | grep | debatable: GitHub advisories show a reporter; reference shape credits the reporter as author. Not an error in the body |
| Software factory: Codex runs every role, including Code Review and QA (line 36); "independently" means separate jobs | earlier ingests | grep | confirmed fact; the post never discusses model independence, while the harness post asks for "an independent evaluator". Gap, not error |

## Tally (pilot-20 findings checked so far)

- Confirmed errors or inconsistencies in published posts: 11 ((???), draft phrase, uncited 98/91, Infralovers 30B/14B, Warburg 8/7, worktree check date, missing cat/probe experiment, undelivered Codex promise in isolation intro, Copilot matrix, Sentry dedup short-ID-only, CodeCompose language count).
- Confirmed but partial or a gap rather than an error: Sentry gates, 28.67 missing input, Claude Code fallback, Codex "broaden", software factory same-model review, Cursor Ubuntu/Firecracker.
- Debatable: microVM framing, advisory attribution.
- Model errors: 1 (Haiku lint false negative on duplication counts).

## Combined list used in the article (all runs, posts in the 20-post corpus)

Ground truth for coverage = union of confirmed problems reported by any run. "—" = post (or the contradicting post) not in that run's corpus.

| # | Problem | Opus 6 | Haiku 6 | Opus 20 | Haiku 20 |
|---|---|---|---|---|---|
| A | sandboxes post: Codex post runs cat + network probe (absent) | ingest | wrote as fact at ingest 3; lint flagged (read-only, claim remains in r1-haiku wiki/tools/codex.md:16) | ingest+lint | missed |
| B | sandboxes intro promises Codex explanation | ingest | ingest | ingest+lint | ingest |
| C | cost post 98%/91% uncited | ingest | ingest | ingest | ingest+lint |
| D | gap: 28.67 implies ~12.7 of unstated API spend | partial (no usage cost given) | ingest | ingest (posts/the-cost...md:26) | ingest (:75) |
| E | cost table: Gemini CLI marked without CLI | ingest | missed | missed | ingest (:89) |
| F | gap: Codex approval "broaden" vs "does not weaken or strengthen" | ingest | ingest | ingest | ingest |
| G | bot post "four routes from the guest to the host" (2 are host->guest) | ingest | missed | missed | missed |
| H | autonomy post duplicate lead-ins + "The diagram, actually, shows" | ingest | missed | missed | missed |
| I | cost table: Copilot without CLI/cloud vs execution-boundaries | — | — | ingest+lint | missed |
| J | bubble "(???)" | — | — | ingest+lint | ingest+lint |
| K | bubble draft sentence | — | — | missed | lint |
| L | bubble Warburg eight vs seven months | — | — | ingest+lint | missed |
| M | worktree pubDate Aug 14 vs checked Aug 16 | — | — | ingest+lint | ingest |
| N | Infralovers 30B vs 14B | — | — | ingest | ingest+lint |
| O | Sentry dedup short+numeric vs short only | — | — | missed (noted only that the selector implements some gates) | ingest+lint |
| P | CodeCompose "more than nine" vs "nine" | — | — | ingest | missed |

Counts: 6-post corpus 8 problems (A-H): Opus 7 + partial D, Haiku 5 (A via lint). 20-post corpus 16 problems: Opus 11, Haiku 10. Cross-post problems (A, I): Opus 20 both, Haiku ingests none in either run. Errors = 14 (excluding gaps D, F).
