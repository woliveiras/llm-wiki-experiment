# LLM wiki experiment

This repository holds the protocol, prompts, metrics, and wiki histories of an experiment with Andrej Karpathy's [LLM wiki pattern](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f). An agent read posts from my technical blog one at a time and maintained a linked Markdown wiki about them. I ran it with Claude Opus 5.5 and Claude Haiku 5.5, on 6 posts and then on 20, under the same schema and prompts.

The write-up is a blog post that is still a draft. I'll link it here when it is published.

## What is in each branch

| Branch | Run | Contents |
|---|---|---|
| `main` | all | Protocol, prompts, metrics, results, and finding verification (this branch) |
| `r1-opus` | 6 posts, Opus 5.5 | The wiki, one commit per ingest, plus the query and lint log entries |
| `r1-haiku` | 6 posts, Haiku 5.5 | Same, for Haiku |
| `pilot20-opus` | 20 posts, Opus 5.5 | Same, for 20 posts |
| `pilot20-haiku` | 20 posts, Haiku 5.5 | Same, for Haiku |

The four wiki branches share the schema commit `e96ebc8`, which contains `AGENTS.md`, an empty `index.md` and `log.md`, and empty `wiki/` folders. Every ingest commit message records the pages created and updated, the subagent's reported tokens, duration, and tool calls, and notes on what it found. `git log -p` on a wiki branch shows exactly what each ingest changed.

In [`PROTOCOL.md`](PROTOCOL.md), the 6-post runs are called R1 and live under the tag `opus-run` and the branch `haiku-run` of a local repository. Here they are the branches `r1-opus` and `r1-haiku`.

## Files on this branch

- [`PROTOCOL.md`](PROTOCOL.md): corpus, procedure, ingest prompt, deviations, and the design of the next run (R3).
- [`posts-pilot20.txt`](posts-pilot20.txt): the 20 post slugs, in ingest order.
- [`prompts/`](prompts/): the exact query, control, and lint prompts for the 20-post run. `*-control-v2.txt` adds one sentence asking the control agent to read every post in full.
- [`pilot20-opus-metrics.md`](pilot20-opus-metrics.md), [`pilot20-haiku-metrics.md`](pilot20-haiku-metrics.md): one row per ingest and one per post-ingest operation.
- [`results/`](results/): summaries of each query, control, and lint answer, and [`verification.md`](results/verification.md), which records each reported problem in the posts, where it was checked, and the verdict.
- [`r1/`](r1/): working notes from the 6-post runs.
- [`commit.sh`](commit.sh): the helper that committed each ingest and appended its metrics row.

## Paths

The prompts and notes used absolute paths on my machine. They are replaced here with two placeholders:

- `<BLOG>`: a checkout of the blog repository.
- `<RUNS>`: the folder that held the 20-post runs. Each run had `<RUNS>/pilot20-<model>/llm-wiki` (a Git worktree of the wiki) and `<RUNS>/pilot20-<model>/src/content/blog`, a folder of symlinks to the published posts, without the draft of the write-up.

The blog posts themselves are not copied here. They are public on the blog, and the slugs in `posts-pilot20.txt` identify them.

## Reproducing a run

1. Check out the schema commit `e96ebc8` into a new folder and put the posts where the prompts expect them.
2. For each slug in order, start a fresh agent session with the model under test and the ingest prompt from `PROTOCOL.md`. Commit after each ingest.
3. After the last ingest, run the query, control, and lint prompts from `prompts/` in fresh sessions.
4. Check every reported problem against the post before counting it.

I ran each operation as a Claude Code subagent. Its system prompt and tools are part of the setup, and token totals include that fixed prompt.

## Limits

- Each condition ran once, so there is no measure of variance between runs.
- Problems in the posts were checked against the post source by the orchestrating agent session and then reviewed by me, the author of the posts. There was no independent annotator.
- The reported token totals do not separate input from output, so costs are given as ranges at list prices.
- The 6-post and 20-post runs ingested some posts in a different order.

## License

The contents of this repository are licensed under [Creative Commons Attribution 4.0 International](LICENSE) (CC BY 4.0).
