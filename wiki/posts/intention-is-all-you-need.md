An opinion essay (2026-10-24) arguing that good work with generative AI is possible when people intend it, and that intention shows in the checks and choices made after the model produces output.

## Claim

The presence of generative AI is not enough information to dismiss a piece of work; what matters is the intention behind its use: whether someone wants to solve a problem and is willing to work on the result. Intention is a necessary condition for good work, not a sufficient one, and it should be judged by the choices people make when the output disappoints them. ([[posts/intention-is-all-you-need]])

## Key points

- The author opens by saying he detests shoddy AI work, and argues that SEO content, algorithm-bait videos, and insecure software existed before generative AI and were in the training data. ([[posts/intention-is-all-you-need]])
- He thinks some companies add conversational assistants mainly to announce AI features, which gives people reasons to distrust AI-made work. The post marks this as his belief. ([[posts/intention-is-all-you-need]])
- The title plays on Vaswani et al.'s 2017 Transformer paper and is called a deliberate exaggeration: intention cannot replace knowledge, time, resources, or a capable tool. ([[posts/intention-is-all-you-need]])
- Pew's 2026 survey: 52% of US adults were more concerned than excited about AI in daily life and 9% more excited (38% and 15% in 2022). Concern has stayed around half since 2023, so the post says this is not a story of steady deterioration. See [[sources/pew-young-adults-wary-of-ai-2026]]. ([[posts/intention-is-all-you-need]])
- The 2026 Stack Overflow survey found 62% of 14,428 respondents favorable toward AI, but the post warns against setting it beside Pew because the question and population differ. The narrower claim: concern is substantial, attitudes vary, and causes are unmeasured. ([[posts/intention-is-all-you-need]])
- Apple's App Store catalog grew from about 1.78 million apps (2022) to 2.17 million (2025), about 21.8%; submissions reviewed grew from 6.10 to 9.10 million, about 49.1%. The reports do not identify AI authorship or quality. ([[posts/intention-is-all-you-need]])
- A GamesChart snapshot (October 21, 2026, based on SteamDB) found AI disclosures on 28.9% of February 2026 Steam releases and 45.8% of September releases. Disclosures measure neither quality nor amount of generated work. ([[posts/intention-is-all-you-need]])
- The author found no defensible count of "AI slop" across app stores, software sites, and GitHub, and gives a working definition instead. See [[concepts/ai-slop]]. ([[posts/intention-is-all-you-need]])
- Five examples of good work share a pattern: people defined the purpose, built ways to evaluate output, involved experts, and changed course. Firefox 150 shipped fixes for 271 security bugs found with Claude Mythos Preview; FunSearch made generated programs answer to an evaluator; the Therabot trial built specialist involvement and supervision around a chatbot; Refik Anadol's *Unsupervised* kept artistic decisions with the studio; Embark re-recorded some *ARC Raiders* dialogue with actors over quality. ([[posts/intention-is-all-you-need]])
- The Therabot example "complicates" the author's opening criticism of chatbots: a conversational interface can be useful when people design for the result. ([[posts/intention-is-all-you-need]])
- The post names a trap in its own argument: if every good result proves good intention and every bad one its absence, intention becomes untestable and blames people who lacked time, skill, resources, or tools. See [[concepts/intention-in-ai-work]]. ([[posts/intention-is-all-you-need]])
- METR's early-2025 randomized study found 16 experienced developers took 19% longer on 246 tasks with AI allowed; its February 2026 update pointed toward faster work but METR considered that signal unreliable. Neither measures intention, and the post says the older result is not a verdict on current tools. ([[posts/intention-is-all-you-need]])
- curl ended its bug bounty in January 2026 after a flood of poor reports; by October 22, Daniel Stenberg said fabricated reports had practically disappeared since spring. The post calls these his observations, not an audit. ([[posts/intention-is-all-you-need]])
- Intention as a decision standard: an assistant needs a specific task and a way to detect when it makes the task worse; generated code still needs to be understood enough to assess and maintain. ([[posts/intention-is-all-you-need]])
- "The acceptance criterion needs to exist outside the model's confidence": reproduction and triage in Firefox, an evaluator in FunSearch, a control group in the trial, and human selection in creative work. See [[concepts/independent-test-oracle]]. ([[posts/intention-is-all-you-need]])

> Maintainer note: this is the wiki's first post that is mainly an opinion essay about AI-made work in general (games, art, clinical research, app stores), not coding agents. Its tags (ai-engineering, llm, engineering-practices, software-engineering) are broader than the content.

> Maintainer note: the References section is partial. It lists the title paper, the Pew topline, the 2025 Apple report, GamesChart, Valve, and author-supplied or mirrored copies of the FunSearch and Therabot papers. Most other sources (Mozilla, METR, curl, Stack Overflow, MoMA, game press) are linked only inline.

## Concepts and tools

- [[concepts/intention-in-ai-work]]
- [[concepts/ai-slop]]
- [[concepts/independent-test-oracle]]
- [[concepts/comprehension-debt]]
- [[tools/claude-mythos-preview]]
- [[tools/firefox]]
- [[tools/funsearch]]
- [[tools/therabot]]
- [[tools/curl]]

## External sources cited

- [[sources/vaswani-attention-is-all-you-need]]
- [[sources/pew-young-adults-wary-of-ai-2026]]
- [[sources/stack-overflow-developer-survey-2026-ai]]
- [[sources/apple-app-store-transparency-reports]]
- [[sources/gameschart-steam-ai-disclosures]]
- [[sources/valve-steam-content-survey]]
- [[sources/mozilla-hardening-firefox]]
- [[sources/funsearch-nature]]
- [[sources/therabot-nejm-ai]]
- [[sources/dartmouth-therabot-trial]]
- [[sources/moma-unsupervised]]
- [[sources/refik-anadol-unsupervised]]
- [[sources/lossin-eflux-unsupervised]]
- [[sources/gamesradar-arc-raiders-interview]]
- [[sources/pushsquare-arc-raiders-review]]
- [[sources/metacritic-arc-raiders]]
- [[sources/pcgamer-arc-raiders-rerecording]]
- [[sources/metr-early-2025-developer-study]]
- [[sources/metr-uplift-update-2026]]
- [[sources/stenberg-end-of-curl-bug-bounty]]
- [[sources/stenberg-ignore-the-slop]]

## Related posts

- [[posts/your-code-looks-professional-can-you-explain-it]] — linked as the place the author explored the gap between generated code and understanding it. ([[posts/intention-is-all-you-need]])
- [[posts/how-to-build-a-reliable-coding-agent-harness]] — its independent-oracle requirement is the coding version of this post's "acceptance criterion outside the model's confidence." (maintainer link; neither post links the other)
- [[posts/human-approval-agent-workflows-evidence]] — also an evidence-careful post that separates what studies measure from what they are used to argue. (maintainer link; neither post links the other)
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]] — cites the same two METR documents (the 2025 study via its arXiv preprint). (maintainer link; neither post links the other)
