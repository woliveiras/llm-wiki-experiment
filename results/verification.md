# Verification of findings in the posts

This file replaces the first verification pass of 2026-12-10, which was done by the orchestrating Opus session on a subset of the findings. That pass is kept in [`verification-first-pass-2026-12-10.md`](verification-first-pass-2026-12-10.md) for comparison. The procedure and rules are in [`adjudication-rules.md`](adjudication-rules.md).

## Procedure (2026-12-11)

1. **Extraction.** For each run, a Claude Sonnet 5.5 subagent listed every post problem stated in the run's own ingest reports, lint report, and `log.md` (`findings-<run>.tsv`, 474 rows, each with a verbatim quote).
2. **Grouping.** The rows were shuffled, stripped of run and source, and grouped by another Sonnet subagent into 188 candidates (`finding-to-candidate.tsv`).
3. **Blind check.** Four Sonnet subagents checked the 188 candidates against the 20 posts exported from blog commit `1b61bb2`, without access to the runs, the wiki, or this article. Verdicts: 25 error, 87 gap, 49 not a problem, 27 not checkable (`candidates-verdicts.tsv`).
4. **Consolidation.** A Sonnet subagent, still without run identity, merged candidates that describe the same problem and classified each problem as error, uncited, reasoning gap, or reference format. 112 confirmed candidates became 94 problems.
5. **Changes by the orchestrator, not blind.** After seeing which runs reported what, the orchestrating session made three changes:
   - It split P077 into P077a (the Gemini CLI cell, a single-post problem) and P077b (the Copilot and OpenCode cells against the execution boundaries post, a cross-post problem). The merged problem had joined a single-post reading of the table heading with a comparison between two posts. Without the split, Haiku's 20-post run would be credited with 5 of 9 cross-post problems instead of 4, through its wiki note on the Gemini CLI cell.
   - It marked cross-post problems by hand, as problems whose detection requires reading two posts: P014, P029, P036, P044, P051, P052, P077b, P089, P090. P015 and P018 name two posts but are single-post problems.
   - It counted P036 ("authority" in two senses) in the 6-post corpus, because two of its three posts (autonomy and human approval) are there and both 6-post runs flagged the clash in maintainer notes. The blind matching for those runs had not been given P036, because the problem also names a post outside the 6-post corpus.
6. **Wiki notes.** For each run, a Sonnet subagent checked which confirmed problems the run's maintainer notes flag (`wiki-note-matches-<run>.tsv`). Each subagent saw only one run's notes, labeled with a letter.
7. **Author review.** On 2026-12-11 the blog author checked every error, uncited, and cross-post problem below against the posts. The author confirmed 25 and withdrew P080: jscpd printed 10.95% in the run the post describes, so the post quotes the tool correctly. P080 stays in `problems.tsv` with the class `withdrawn` and is not counted below.

Final list of the 94 problems, plus the withdrawn P080, with the runs that reported each: [`problems.tsv`](problems.tsv).

## Counts

6-post corpus (34 problems: 5 errors, 3 uncited, 13 reasoning gaps, 13 reference format; 2 cross-post):

| | Opus, 6 posts | Haiku, 6 posts |
|---|---|---|
| Errors | 3 of 5 | 3 of 5 |
| Uncited claims | 2 of 3 | 2 of 3 |
| Reasoning gaps | 8 of 13 | 8 of 13 |
| Reference format | 7 of 13 | 11 of 13 |
| Cross-post | 2 of 2 | 2 of 2 (the `cat` claim only by the lint, after the ingest wrote it into the wiki as fact) |

20-post corpus (94 problems: 13 errors, 4 uncited, 36 reasoning gaps, 41 reference format; 9 cross-post):

| | Opus, 20 posts | Haiku, 20 posts |
|---|---|---|
| Errors | 9 of 13 | 9 of 13 |
| Uncited claims | 4 of 4 | 3 of 4 |
| Reasoning gaps | 18 of 36 | 21 of 36 |
| Reference format | 33 of 41 | 22 of 41 |
| Cross-post | 8 of 9 | 4 of 9 |

Eight problems in the 20 posts were reported only by a 6-post run. Problems that no run reported are not in these files.

Candidates each run reported, by blind verdict (before the author review, so C156, behind P080, is still counted as an error):

| Run | Error | Gap | Not a problem | Not checkable | Total |
|---|---|---|---|---|---|
| Opus, 6 posts | 6 | 12 | 2 | 2 | 22 |
| Haiku, 6 posts | 5 | 20 | 8 | 1 | 34 |
| Opus, 20 posts | 12 | 49 | 22 | 14 | 97 |
| Haiku, 20 posts | 14 | 34 | 21 | 14 | 83 |

## Errors, uncited claims, and cross-post problems

"ingest", "lint", and "wiki note" say where a run reported the problem; "no" means it did not; "—" means the post was not in that run's corpus. The author column records the blog author's review.

| ID | Class | Problem | Evidence (blog commit `1b61bb2`) | Opus 6 | Haiku 6 | Opus 20 | Haiku 20 | Author |
|---|---|---|---|---|---|---|---|---|
| P008 | error | Prose says to search open issues and PRs "for both the short ID and numeric ID" but the code block appears to search only the short ID. | automating-weekly-sentry-triage-github-actions-copilot.mdx:503: "search open GitHub Issues and pull requests for both the short ID and numeric ID"; 1138: "--search \"${short_id} in:body\"" and 1144: "--search \"${short_i | — | — | no | lint, wiki note | confirmed |
| P009 | error | Code and prose disagree: the selector code implements about six of the eleven hard gates described in the prose. | automating-weekly-sentry-triage-github-actions-copilot.mdx:621: "The selector applies the hard gates, calculates the score, and creates a triage issue."; 425-437 lists 11 gates; exclusionReason (760-790) tests status, mi | — | — | ingest, wiki note | ingest, wiki note | confirmed |
| P014 | reasoning gap (cross-post) | This post narrows the hype check post's "isolated worktrees" control. | hype-check-on-loop-engineering.mdx:163 'Each loop should work in an isolated branch or worktree'; coding-agent-execution-boundaries.mdx:11 'does not isolate processes, ports, dependencies, databases' | — | — | no | ingest, wiki note | confirmed |
| P015 | error | This post says docs were checked August 15, 2026 while the worktree post says August 16 (and its sequel pubDate 08-15), so the worktree post's date looks like a typo. | why-git-worktrees-matter-coding-agents.mdx:4 pubDate '2026-08-14' vs :197 'I checked the official documentation below on August 16, 2026'; coding-agent-execution-boundaries.mdx:383 'August 15, 2026' | — | — | ingest, lint, wiki note | ingest, wiki note | confirmed |
| P024 | error | Infralovers' models are 30B and 8B but the post also refers to "the same 14-billion-parameter model". | how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms.mdx:198 'Qwen3-Coder 30B and Llama 3.1 8B'; how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms.mdx: | — | — | ingest, wiki note | ingest, lint, wiki note | confirmed |
| P029 | reasoning gap (cross-post) | The company-platform post defines the harness a third way, as infrastructure the company operates, differing from the other two posts. | how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms.mdx:234 'the coding-agent harness around context, tools, execution, and evidence'; how-to-build-a-reliable-coding-agent-harness.mdx:15 | — | — | ingest, wiki note | no | confirmed |
| P030 | uncited | Amazon cash-flow figures, "the ECB has repeatedly noted," and "the financial analyst's view" lack inline sources. | how-early-bubble-warnings-ai-2026.mdx:155 "The ECB has repeatedly noted that today's largest companies are more diversified and profitable"; :298 "according to the financial analyst's view" | — | — | ingest, wiki note | ingest, wiki note | confirmed |
| P032 | error | The sample table is inside a JSX comment, so its Limitation column does not render. | how-early-bubble-warnings-ai-2026.mdx:33 "we use explicit endpoints and keep the limitations visible:"; :35 "{/* \| Episode \| Public warning \| ... \| Limitation \|" | — | — | ingest, wiki note | ingest, wiki note | confirmed |
| P033 | error | The published text still contains the author marker "(???)" after "current demand and monetisation are real". | how-early-bubble-warnings-ai-2026.mdx:153 "current demand and monetisation are real (???)." | — | — | ingest, lint, wiki note | ingest, wiki note | confirmed |
| P034 | error | Draft text left in the post: "I can't believe that I'll tell that." (and the "(???)" marker). | how-early-bubble-warnings-ai-2026.mdx:149 "I can't believe that I'll tell that, but the largest companies" | — | — | no | lint, wiki note | confirmed |
| P035 | error | The Warburg gap is given as "235 days, roughly eight months" and then "seven months had passed" in the next paragraph. | how-early-bubble-warnings-ai-2026.mdx:63 "Black Tuesday arrived 235 days later, roughly eight months"; :65 "because seven months had passed since his warning" | — | — | ingest, lint, wiki note | no | confirmed |
| P036 | reasoning gap (cross-post) | "Authority" means what an agent's credentials permit in the autonomy and execution boundaries posts, and a person's decision rights in the human approval post. | how-much-autonomy-should-an-ai-agent-have.mdx:28: "Authority is what the application and its credentials permit."; 60: "A support reviewer with refund authority must approve" | wiki note | ingest, wiki note | ingest, lint, wiki note | no | confirmed |
| P038 | error | The contract section has two near-duplicate lead-in sentences (lines 52 and 54). | how-much-autonomy-should-an-ai-agent-have.mdx:52: "For the order case, you could start with the following limits." and 54: "For the order-support case, one starting point is:" | ingest, lint, wiki note | no | no | no | confirmed |
| P039 | error | The intro promises to explain how Codex sandboxes local commands, but the body gives no Codex mechanism and only links a companion post. | how-process-sandboxes-containers-and-microvms-isolate-code.mdx:13 'I'll use that comparison to explain how Codex sandboxes local commands'; Codex appears only at :13,:119,:123 | ingest, wiki note | ingest, wiki note | ingest, lint, wiki note | ingest, wiki note | confirmed |
| P043 | uncited | The gVisor and Firecracker descriptions read like project self-descriptions, unattributed inline. | how-process-sandboxes-containers-and-microvms-isolate-code.mdx:57 'open-source application kernel written in Go ... strong sandboxed isolation'; :77 'purpose-built for creating and managing secure, multi-tenant' | no | no | ingest, wiki note | no | confirmed |
| P044 | error (cross-post) | The sandbox post (conclusion, about line 119) says the Codex post runs `cat` and a network probe under different profiles, but the Codex post contains no such experiment. | how-process-sandboxes-containers-and-microvms-isolate-code.mdx:119 'It runs `cat` and a network probe under different profiles'; how-codex-sandboxes-local-commands.mdx has no cat or probe text | ingest, lint, wiki note | lint | ingest, lint, wiki note | no | confirmed |
| P047 | error | The post gives no numbers for the habituation comment decline. | human-approval-agent-workflows-evidence.mdx:85 'The two measures below ... the comment count compares the first and tenth deciles'; human-approval-agent-workflows-evidence.mdx:87-101 only the approval-rate chart | no | no | ingest, wiki note | no | confirmed |
| P051 | reasoning gap (cross-post) | The two posts define "harness" differently: the harness post includes verification and the done decision in the harness while the hype check assigns them to the loop. | hype-check-on-loop-engineering.mdx:73: "A harness is the environment ... repo instructions, ... test commands, permissions, skills, MCP servers, hooks, and review rules"; 75: "A loop ... needs ... a verifier"; how-to-bui | — | — | ingest, lint, wiki note | wiki note | confirmed |
| P052 | reasoning gap (cross-post) | The two posts frame comprehension debt differently (loop metric vs unvalidated diagnostic) and neither links the other. | hype-check-on-loop-engineering.mdx:237: "The fifth metric is comprehension debt ... Track it through review questions"; your-code-looks-professional-can-you-explain-it.mdx:29: "I use the concept here as a practical diagn | — | — | ingest, lint, wiki note | wiki note | confirmed |
| P075 | uncited | Artificial Analysis ("GPT-6 Luna"), RUNTA/Baseten (27,280 runs), CursorBench and Spotify (90%) are cited in the body without reference entries or links. | the-cost-of-a-validated-task-with-ai-coding-agents.mdx:71 'Artificial Analysis ... US$ 0.11 to US$ 0.62 per attempt for GPT-6 Luna'; :75 'RUNTA and Baseten measured 27,280 runs'; :76 CursorBench; :77 'Spotify ... 90%'; r | ingest, lint, wiki note | ingest, lint, wiki note | ingest | ingest, wiki note | confirmed |
| P076 | uncited | The body's Copilot "98% more PRs and 91% more review time" (line 135) has no citation and conflicts with the Cui et al. figure of about 26%. | the-cost-of-a-validated-task-with-ai-coding-agents.mdx:135 'Copilot is not free when a team adds 98% more PRs and 91% more review time'; refs :250-260 have no source; :61 Cui et al. 'about 26%' | ingest, lint, wiki note | ingest, lint, wiki note | wiki note | ingest, lint, wiki note | confirmed |
| P077b | reasoning gap (cross-post) | The feature table headed "Features mentioned for each tool" marks Copilot (CLI, cloud agent, MCP) and OpenCode (CLI) with a cross, contradicting the execution-boundaries post if read as feature claims. | the-cost-of-a-validated-task-with-ai-coding-agents.mdx:160 'GitHub Copilot \| ❌ \| ❌ \| ✅ \| ❌ \| ❌ \| ❌ ...' (CLI, Cloud/remote, Hooks/skills/MCP); coding-agent-execution-boundaries.mdx:394 'Copilot CLI local and cloud  | — | — | ingest, lint, wiki note | no | confirmed |
| P078 | error | Draft text remains in the body: "Take some notes about your usage and we'll use it later". | the-cost-of-a-validated-task-with-ai-coding-agents.mdx:86 'Take some notes about your usage and we'll use it later on this article.' | no | wiki note | no | ingest, wiki note | confirmed |
| P080 | withdrawn | The post says 15,887 / 144,979 = 10.95% but the arithmetic gives 10.96%. | turning-unknown-duplication-into-solid-architecture.mdx:67: "15,887 duplicated lines across 144,979 lines of code, a duplication ratio of 10.95%"; 69: "10.95%" | — | — | no | ingest, wiki note | withdrawn: jscpd printed 10.95% |
| P089 | reference format (cross-post) | Bai et al. has no "version 2" in the navigable-code post but the harness post lists it. | writing-code-coding-agents-can-navigate.mdx:255 'SlopCodeBench ... version 2' and :256 Bai et al. without version; how-to-build-a-reliable-coding-agent-harness.mdx:272 'Bai ... arXiv preprint, version 2' | — | — | ingest, wiki note | no | confirmed |
| P090 | reasoning gap (cross-post) | Le et al.'s ClassEval scores (87.3, 58.7) are bare numbers in the navigable-code post but percentages (87.3%) in the harness post; the unit is unconfirmed. | writing-code-coding-agents-can-navigate.mdx:76 'fell from 87.3 on original code to 58.7 on obfuscated code'; how-to-build-a-reliable-coding-agent-harness.mdx:51 'rubric score fell from 87.3% to 58.7%' | — | — | ingest | ingest, wiki note | confirmed |

## Notes for the author's review

- **P080 (10.95%), withdrawn.** 15,887 / 144,979 is 10.958%, which rounds to 10.96%, and the current jscpd (`@jscpd/core` 4.2.5) rounds the same way. The post introduces the figure as part of the summary the command printed, and the author confirmed that jscpd printed 10.95% in that run. The post quotes the tool correctly, so this is not an error in the post. Only Haiku's 20-post run reported it.
- **P077a and P077b (feature table).** The blind checker called both errors; the consolidation reclassified them as reasoning gaps because the table heading says "Features mentioned", so a cross can mean "not mentioned" rather than "not available".
- **"Four routes" (C124) and CodeCompose "more than nine" vs "nine" (C045).** The first pass counted both as errors. The blind checker judged both as gaps: two of the four settings act host-to-guest, but all four close exposure paths; training and deployment language counts may differ.
- **Autonomy post "The diagram, actually, shows" (C069).** The first pass counted it as an editing leftover; the blind checker marked it not checkable (style).
