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

## Environment

- **Corpus version.** Blog repository commit `1b61bb2` (2026-12-10 08:03 +01:00). No post in the corpus changed between that commit and the end of the last run. Line numbers in `results/` refer to this commit.
- **Run windows (UTC, 2026-12-10).** R1 Opus 08:40–08:56, R1 Haiku 09:05–09:24, pilot 20 Opus ingests 09:32–10:59 and post-ingest operations 14:20–14:45, pilot 20 Haiku ingests 09:32–10:52 and post-ingest operations 10:53–10:56. Both control v2 operations ran at 14:44–14:45. Exact start times are in each file under `raw/`.
- **Harness.** Claude Code 2.1.335 (desktop app), as recorded in every subagent transcript. Each operation ran as a built-in `general-purpose` subagent, launched in the background with the model set per operation. Effort and thinking settings were left at their defaults and are not recorded per subagent.
- **Models.** `claude-opus-5-5` and `claude-haiku-5-5`, as recorded in the transcripts.
- **Orchestrator.** A Claude Code session on `claude-opus-5-5`. It wrote the prompts, launched the subagents, committed each ingest, wrote the metrics notes, the summaries in `results/`, and the first verification of findings. It is the same model as one of the two conditions.
- **Project instructions in context.** Claude Code loaded the blog repository's `AGENTS.md` (commit `1b61bb2`) into the context of every subagent, for both models. That file sets the blog's writing voice and its rules for references and source status. It was not part of the wiki schema, but it was identical for every operation. Haiku ingests also opened the blog's writing guide (`.agents/skills/writing/`) in 3 of 6 R1 ingests (#2, #3, #6) and 4 of 20 pilot ingests (#4, #10, #12, #14); Opus never did. Those reads count in Haiku's tokens and tool calls.
- **Permissions.** Subagents inherited the permission mode of the orchestrating session. It blocked most of the Git commands the agents attempted (see the article and `results/`). The exact permission configuration is not recorded here.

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
5. Every reported finding is checked against the post source before it is counted. The procedure actually used is in `results/verification.md` and `results/adjudication-rules.md`.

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

The exact prompt of every operation in every run, including R1, is the "Prompt" section of its file in `raw/<run>/`. The pilot 20 query, control, and lint prompts are also in `prompts/`; they are the R1 prompts with paths pointing to the run folder, and the control lists every post in the corpus.

## Metrics

Per operation: pages created, pages updated (excluding `index.md` and `log.md`),
subagent total tokens, duration, tool uses. Per run: final page count, word count,
confirmed findings, missed findings, and errors (claims that are false against the posts).
Token totals do not split input and output, so cost is reported as a range at list prices.

## Deviation log (pilot 20)

- The two pilot runs ran concurrently. Haiku's four post-ingest operations (10:52 UTC) ran while Opus ingests 19 and 20 were running. Durations are wall-clock times per subagent and include API latency under that shared load.
- Opus ingest 20 ran from 10:56 to 10:59 UTC, right after ingest 19, but the orchestrating session paused before committing it; the commit is from 14:19 UTC. No subagent ran in between (see the start times in `raw/`), and the commit lists the pages the ingest report names. Opus's post-ingest operations ran after that commit, at 14:20 UTC.
- The rerun of Opus #13 mentions "the blog's AGENTS.md". That file was in its context through the project instructions described under Environment; the transcript shows no tool call that opened it.

- Opus #13 was launched by mistake before Opus #12 was committed. It was stopped seconds later. A check found no files written by it: no `human-approval` reference in the wiki, and every recently modified file matched #12's log entry. #12 was then committed and #13 was relaunched from scratch with the identical prompt. The stopped attempt's metrics are discarded.
- Opus #17 was first committed with placeholder metrics (0 tokens) by an orchestrator command error. The wiki content was complete (the agent had already reported). The commit message and the metrics row were amended to the real values (137905 tokens, 259 s, 21 tool uses).

## Rule violations found in the transcripts (checked 2026-12-11)

Every ingest prompt said "write only inside llm-wiki/" and "do not run git". The subagent transcripts show:

- **Helper files outside the wiki.** In the pilot 20 run, Opus ingests 1, 2, 5, 6, 8, 12, 13 (rerun), 15, 16, 17, 18, and 20 wrote Python helper scripts to the orchestrating session's temporary scratch folder and ran them to edit wiki pages. Haiku ingests 4, 17, and 18 did the same, and Haiku ingest 16 wrote a helper to `<RUNS>/pilot20-haiku/` and deleted it. Haiku ingest 17 also wrote a file to the user's Claude configuration folder. The read-only Haiku lints (R1 and pilot 20) and the Opus control v2 wrote scratch lists or copies of posts. Claude Code's own system prompt tells agents to put temporary files in that scratch folder, which conflicts with the ingest prompt. None of these writes changed the blog, and only Haiku ingest 16 mentioned its helper in its report. No R1 ingest wrote outside the wiki.
- **Git.** Haiku tried `git status` in 9 of its 20 pilot ingests; the permission mode blocked all but one, which ran read-only. Opus had one Git command blocked and one read-only `git diff --stat` that ran.

## Post-ingest prompts (pilot 20)

The exact query, control and lint prompts for each model are saved in `prompts/<model>-{q1,q2,control,lint}.txt`. They are the R1 prompts with paths pointing to the run folder; the control lists all 20 posts. The four operations run in parallel after the model's 20th ingest is committed.

## Control v2 (pilot 20)

This condition was added after the first controls had run and their results were known. It was not part of the original design.

The first Opus control read 4 posts in full, searched 9 and only keyword-scanned 7; the first Haiku control opened all 20. To compare the wiki against an equivalent full read, both controls were rerun with `prompts/<model>-control-v2.txt`, identical to the original control prompt except for one added sentence: "Read each of the twenty posts in full before answering. Do not skip, sample, or only search any of them." Both v2 controls run in parallel, fresh subagents, same models. The v1 results stay in results/ for comparison.

Control v2 results: Opus 266,000 tokens, 66 s, 8 tool uses (read all 20 via `cat` batches; wrote three scratch copies to the session scratchpad, a minor slip of "do not edit anything"). Haiku 275,150 tokens, 70 s, 20 tool uses (opened all 20).

## R3 design decision (agreed 2026-12-10)

Lint after every ingest. The per-ingest lint may correct problems in the wiki itself (wrong claims, broken or missing links, duplicate pages) and must only report problems found in the blog posts. This tests whether an immediate lint would have prevented errors such as the R1 Haiku `cat` claim.
