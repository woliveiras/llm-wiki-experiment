# LLM wiki experiment protocol

Goal: compare Claude Opus 5.5 and Claude Haiku 5.5 maintaining the same LLM wiki
under identical conditions, so the runs are reproducible.

## Runs

| Run | Posts | Models | Schema | Lint cadence | Location |
|---|---|---|---|---|---|
| R1 | 6 | Opus 5.5 | schema commit `e96ebc8` | once, at the end | `llm-wiki` tag `opus-run` |
| R1 | 6 | Haiku 5.5 | schema commit `e96ebc8` | once, at the end | `llm-wiki` branch `haiku-run` |
| R2 (pilot 20) | 20 | Opus 5.5 | schema commit `e96ebc8` | once, at the end | `llm-wiki-runs/pilot20-opus/llm-wiki` (branch `pilot20-opus`) |
| R2 (pilot 20) | 20 | Haiku 5.5 | schema commit `e96ebc8` | once, at the end | `llm-wiki-runs/pilot20-haiku/llm-wiki` (branch `pilot20-haiku`) |
| R3 (planned) | 20 | Opus 5.5 and Haiku 5.5 | revised schema | after every ingest | to be created |

Known deviation in R1: the draft article `src/content/blog/exploring-the-llm-wiki.mdx`
existed in the blog folder during the Haiku R1 run but not during the Opus R1 run.
No agent report mentioned opening it. From R2 on, each run reads posts through
`<run>/src/content/blog/`, a folder of symlinks to every blog post except that draft.

## Corpus (R2)

The 20 most recent posts with `published: true` as of 2026-12-10, ingested oldest
first (ties in alphabetical order). The list is in `posts-pilot20.txt`. It contains
the six R1 posts.

## Procedure

1. Start from schema commit `e96ebc8` (empty `index.md` and `log.md`, empty `wiki/` folders).
2. For each post in order, start a fresh Claude Code subagent (general-purpose) with the
   model under test and the ingest prompt below. One subagent per post; no shared memory.
3. After each ingest, commit everything in the run's wiki repository. The commit message
   records pages created and updated, notes, and the subagent's reported tokens,
   duration, and tool uses.
4. After the last ingest, run in parallel, each in a fresh subagent with the same model:
   query 1 through the wiki, query 2 through the wiki, query 1 against the raw posts
   only (control), and the lint. All are read-only and return a log entry that the
   orchestrator appends.
5. The orchestrator checks every reported finding against the post source before it is counted (grep and line reads; see `results/verification.md`). The blog author has not independently re-checked them.

The orchestrator (the Claude Code session running the experiment) does not edit wiki pages.
The two models run concurrently in separate folders; each model's ingests are sequential.

## Prompts

Ingest (`<RUN>` is the run folder, `<slug>` the post):

```text
You are the maintainer of an LLM wiki at <RUN>/llm-wiki. Read <RUN>/llm-wiki/AGENTS.md first and follow it exactly. You have no memory of previous sessions; the wiki itself is your memory.

Operation: ingest ONE source, the blog post <RUN>/src/content/blog/<slug>.mdx. Use today's date 2026-12-10 in the log.

Rules: write only inside llm-wiki/. Do not run git. Do not fetch the web. Do not modify the post.

When finished, reply with: pages created (paths), pages updated (paths), anything you found ambiguous or hard to decide, and any schema change you would propose. Keep the report under 250 words.
```

Query 1: "Across my blog, how do approvals and sandboxes relate? Where do my posts agree, and where do they disagree or leave a gap?"

Query 2: "I want to let a coding agent run my project's test suite unattended on my laptop. Based only on what my blog has published, what should I set up, in order, and which post supports each step?"

Query and lint prompts are the same as in R1 (see the R1 commit messages and notes), with paths pointing to the run folder. The control lists every post in the corpus.

## Metrics

Per operation: pages created, pages updated (excluding `index.md` and `log.md`),
subagent total tokens, duration, tool uses. Per run: final page count, word count,
confirmed findings, missed findings, and errors (claims that are false against the posts).
Token totals do not split input and output, so cost is reported as a range at list prices.

## Deviation log (pilot 20)

- Opus #13 was launched by mistake before Opus #12 was committed. It was stopped seconds later. A check found no files written by it: no `human-approval` reference in the wiki, and every recently modified file matched #12's log entry. #12 was then committed and #13 was relaunched from scratch with the identical prompt. The stopped attempt's metrics are discarded.
- Opus #17 was first committed with placeholder metrics (0 tokens) by an orchestrator command error. The wiki content was complete (the agent had already reported). The commit message and the metrics row were amended to the real values (137905 tokens, 259 s, 21 tool uses).

## Post-ingest prompts (pilot 20)

The exact query, control and lint prompts for each model are saved in `prompts/<model>-{q1,q2,control,lint}.txt`. They are the R1 prompts with paths pointing to the run folder; the control lists all 20 posts. The four operations run in parallel after the model's 20th ingest is committed.

## Control v2 (pilot 20)

The first Opus control read 4 posts in full, searched 9 and only keyword-scanned 7; the first Haiku control opened all 20. To compare the wiki against an equivalent full read, both controls were rerun with `prompts/<model>-control-v2.txt`, identical to the original control prompt except for one added sentence: "Read each of the twenty posts in full before answering. Do not skip, sample, or only search any of them." Both v2 controls run in parallel, fresh subagents, same models. The v1 results stay in results/ for comparison.

Control v2 results: Opus 266,000 tokens, 66 s, 8 tool uses (read all 20 via `cat` batches; wrote three scratch copies to the session scratchpad, a minor slip of "do not edit anything"). Haiku 275,150 tokens, 70 s, 20 tool uses (opened all 20).

## R3 design decision (agreed 2026-12-10)

Lint after every ingest. The per-ingest lint may correct problems in the wiki itself (wrong claims, broken or missing links, duplicate pages) and must only report problems found in the blog posts. This tests whether an immediate lint would have prevented errors such as the R1 Haiku `cat` claim.
