# Haiku R1 metrics (branch haiku-run, run after the Opus R1 run; no attempt was discarded)

The notes column was written by the orchestrator, not by the model.
| ingest | created | updated(ex index/log) | tokens | time | tool uses |
| 1 human-approval | 14 | 0 | 87293 | 102s | 21 |
| 2 sandboxes | 20 | 2 | 100493 | 134s | 17 |
| 3 codex | 10 | 8 | 114612 | 150s | 40 |  MISSED cat contradiction, wrote garbled claim |
| 4 cost | 20 | 4 | 118375 | 156s | 12 | caught unsourced figures + quantified API cost gap (verified) |
| 5 bot | 12 | 5 | 122894 | 154s | 38 | missed four-routes wording; new: mailbox ambiguity, VM vs microVM |
| 6 autonomy | 10 | 14 | 126179 | 142s | 22 | caught authority two senses; missed editing leftovers |
Wiki after 6: 86 pages, 22649 words (Opus: 88 pages, 18549 words).

## Haiku Q1 control (raw posts)
Core: separate layers; agree on concrete-effect approvals, resource-scoped boundary, sandboxes don't make effects safe. Tension: per-action approval (64.6% both arms) vs bot post reliance; sandbox deterministic vs approval detection step. Gaps: no combined measurement; codex post no approval trigger config; injection detection in approval UI; denial -> approval or fail.
Did not flag the "broaden" tension (restated both without noting conflict).
metrics control: 93417 tok, 20s, 6 tool uses

## Haiku Q2 via wiki: 79872 tok, 30s, 22 tool uses (10 failed reads: wrong paths without wiki/ prefix). 8 steps, synthesis flagged; no raw check. Did not mention coding-agent-execution-boundaries gap.
## Haiku Q1 via wiki: caught the codex "broaden" tension (wiki maintainer note carried it) — the Haiku raw-post control did NOT. No place where approval belongs tested; no post connects sandbox to approval evidence. Verified 81.4 and 64.6 exist in post.
Haiku Q1 via wiki metrics: 87478 tok, 31s, 8 tool uses

## Haiku lint: 196146 tok, 193s, 18 tool uses
Caught: cat/probe (and that tools/codex repeats it) -> lint repaired ingest miss; API 28.28 vs 28.67; 98/91; broaden; mailbox; Yan 20.1; missing refs. Missed: editing leftovers (autonomy), four-routes wording, Gemini CLI table cell.
Structural: 14/26 concepts + 12/13 tools single-source; 41 source pages; ~25 maintainer notes not in blockquotes (format drift).
ERROR: "bot post links to Codex and human-approval posts; neither links back" — false; bot links only sandboxes post.
