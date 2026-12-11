# Adjudication rules for reported findings

The extraction, blind-check, and counting rules were written on 2026-12-11, before the second verification pass but after the first pass and its per-run tallies were known. The consolidation step and the crediting of wiki notes were added during the pass, after a first tally by run showed that one problem was often split across several candidates and that the rule above left out the maintainer notes, where the article says the ingest records disagreements. Both changes apply to every run in the same way.

## Which reports count

Candidate findings come from text written by each run's model: its ingest reports, its lint report (both in `raw/<run>/`), and its `log.md`. A confirmed problem also counts as reported by a run if a maintainer note in that run's final wiki flags it; notes were matched to the confirmed problems after the blind check, one run at a time. Text written by the orchestrator does not count: the metrics notes, the commit messages, and the summaries in `results/`. Query and control answers are not a source of findings.

## Extraction

For each run, a Claude Sonnet 5.5 subagent listed every statement in those sources that says a post has a problem (`results/findings-<run>.tsv`, with a verbatim quote for each row). Rows were then grouped into distinct candidate problems (`results/finding-to-candidate.tsv`). The grouping subagent saw the rows shuffled and without run or source.

## Blind check

Four separate Claude Sonnet 5.5 subagents, each with a quarter of the candidates, checked each candidate against the posts at blog commit `1b61bb2`. It saw only the candidate's text and the post slugs, never which model or run reported it. Sonnet was not one of the two models compared. Each candidate gets one verdict:

- **error**: the post states something false against its own text, another post in the corpus, or arithmetic on its own numbers; contradicts itself; contains leftover draft or editing text; promises something its body does not deliver; or presents a specific external figure or claim with no citation where the rest of the post cites its sources.
- **gap**: nothing in the post is wrong, but something a reader needs to understand or check a claim is missing or unexplained (an unstated input, an unreconciled tension between two statements that can both be true).
- **not a problem**: the post does not say what the finding claims, or what it says is consistent.
- **not checkable**: judging it needs sources outside the corpus (the web, the cited papers), or it is a matter of style or opinion.

Each verdict records the file and line numbers that support it.

## Consolidation

After the blind check, a Sonnet subagent without run identity merged candidates that describe the same problem and classified each problem as **error**, **uncited** (a specific external figure or claim with no source), **reasoning gap**, or **reference format** (references not linked inline, not mapped to a claim, missing versions or dates). A problem is **cross-post** when detecting it requires reading two posts.

## Author review

The blog author reviews every error, uncited, and cross-post problem and records agreement or disagreement in `results/verification.md`. The reasoning-gap and reference-format problems are listed in `results/problems.tsv` with the blind verdicts. Where the author disagreed, both verdicts are kept and the author's is used in the counts.

## Counting

A confirmed problem counts as found by a run if any of that run's sources reported it, including its wiki notes. A problem counts once per run, however many sources reported it.
