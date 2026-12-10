A post arguing that generative AI work can be good when its author intends good work, supported by public attitude data, app-store and Steam counts, and examples where the result was checked against an outside standard.

## Claim

Treating the presence of generative AI as enough to dismiss work is a mistake. Good work with generative AI depends on intention, which is visible in whether people define a purpose, build ways to evaluate output, involve experts, and change course when output falls short. Intention is necessary but not sufficient, and it has to be judged through the choices people make when the output disappoints them. ([[posts/intention-is-all-you-need]])

## Key points

- The author says he dislikes shoddy AI work: output made without concern for quality or usefulness, pushed onto other people. He notes such work existed before generative AI. ([[posts/intention-is-all-you-need]], [[concepts/ai-slop]])
- In Pew's 2026 survey, 52% of US adults said they were more concerned than excited about AI in daily life, and 9% more excited than concerned. The 2022 figures were 38% and 15%. The post says concern has stayed near half since 2023. ([[sources/pew-ai-attitudes-2026]], [[posts/intention-is-all-you-need]])
- The post says the Pew question measures attitudes toward AI generally, not generative AI or the quality of AI-assisted work. ([[posts/intention-is-all-you-need]], [[sources/pew-ai-attitudes-2026]])
- In the 2026 Stack Overflow survey, 62% of 14,428 people answering the AI sentiment question were favorable. The post warns against placing this beside Pew's figures as if they measured the same vote. ([[sources/stack-overflow-developer-survey-2026]], [[posts/intention-is-all-you-need]])
- Apple's reported App Store catalog grew from about 1.78 million apps in 2022 to 2.17 million in 2025, and submissions reviewed grew from 6.10 million to 9.10 million. The post says neither figure identifies AI authorship or quality. ([[sources/apple-app-store-transparency-reports]], [[posts/intention-is-all-you-need]])
- Based on SteamDB through GamesChart, 509 of 1,760 February 2026 releases (28.9%) and 1,319 of 2,877 September releases (45.8%) carried an AI disclosure. Disclosures can change after release, and absence does not prove no AI was used. ([[sources/gameschart-steam-ai-disclosure-count]], [[sources/steam-content-survey-guidance]], [[posts/intention-is-all-you-need]])
- The post says it cannot honestly count "the amount of AI slop," because no defensible count across app stores, software sites, and GitHub was found. ([[posts/intention-is-all-you-need]], [[concepts/ai-slop]])
- Mozilla reports 271 security bugs fixed in Firefox 150 that were identified with Claude Mythos Preview, inside a process that reproduced, deduplicated, triaged, and shipped fixes. ([[sources/mozilla-firefox-hardening-2026]], [[tools/firefox]], [[posts/intention-is-all-you-need]])
- FunSearch used an LLM to generate programs and an automated evaluator to test them. The post's point is that generation answered to evaluation, and the authors published code and constructions. ([[sources/funsearch-nature-2023]], [[posts/intention-is-all-you-need]])
- The Therabot trial randomized 210 adults to a specialized generative chatbot or a waiting list. In the subgroup with depressive symptoms, the post reports a larger four-week symptom reduction in the chatbot group. Specialists helped develop it, and responses were monitored. ([[sources/therabot-nejm-ai-2025]], [[sources/dartmouth-therabot-development-2025]], [[posts/intention-is-all-you-need]])
- Refik Anadol's *Unsupervised* at MoMA is presented as creative work in which the model was part of an artistic process, with decisions about model, data, space, and audience. A critic's objection is noted and left open. ([[sources/moma-unsupervised-anadol]], [[sources/refik-anadol-unsupervised-studio]], [[sources/lossin-e-flux-unsupervised]], [[posts/intention-is-all-you-need]])
- ARC Raiders combined actors' recordings with synthesized speech. The post cites a 9/10 Push Square review and a 7.3 user score on Metacritic as reception evidence. ([[sources/push-square-arc-raiders-review]], [[sources/metacritic-arc-raiders]], [[sources/gamesradar-arc-raiders-interview]], [[posts/intention-is-all-you-need]])
- In March 2026, Embark re-recorded some dialogue with actors because of a quality difference, while keeping synthesis for production experiments. The post reads this as intention made visible. ([[sources/pcgamer-arc-raiders-re-recording]], [[posts/intention-is-all-you-need]])
- METR's early-2025 randomized study found 19% longer completion times with AI allowed for 16 experienced developers on 246 tasks. Its February 2026 update points toward faster work, but the researchers considered that signal unreliable. ([[sources/metr-early-2025-developer-study]], [[sources/metr-uplift-update-2026]], [[posts/intention-is-all-you-need]])
- curl's maintainer ended the bug bounty in January 2026 after a flood of poor reports. In October 2026 he said fabricated reports had practically disappeared since spring, and the problem was now the volume of useful findings. ([[sources/stenberg-curl-bug-bounty-end-2026]], [[sources/stenberg-ignore-the-slop-2026]], [[posts/intention-is-all-you-need]])
- The post says intention becomes useful as a standard for decisions: a specific task, a way to see when the tool makes it worse, and enough understanding to maintain the code. ([[concepts/intention-as-necessary-condition]], [[posts/intention-is-all-you-need]])
- The acceptance criterion must exist outside the model's confidence: a suspected bug must reproduce, a program must pass an evaluator, and an apparent clinical benefit must be compared with a defined control. ([[concepts/independent-oracle]], [[posts/intention-is-all-you-need]])
- The post ends with the view that intention should be judged through what people do when output disappoints them. "I wanted to make something good" should be the reason to keep checking, not an excuse. ([[concepts/intention-as-necessary-condition]], [[posts/intention-is-all-you-need]])

## Concepts and tools

- [[concepts/ai-slop]]
- [[concepts/intention-as-necessary-condition]]
- [[concepts/independent-oracle]]
- [[concepts/comprehension-debt]]
- [[tools/firefox]] (the product in the Mozilla example)

## External sources cited

- [[sources/vaswani-attention-is-all-you-need-2017]]
- [[sources/pew-ai-attitudes-2026]]
- [[sources/stack-overflow-developer-survey-2026]]
- [[sources/apple-app-store-transparency-reports]]
- [[sources/gameschart-steam-ai-disclosure-count]]
- [[sources/steam-content-survey-guidance]]
- [[sources/mozilla-firefox-hardening-2026]]
- [[sources/funsearch-nature-2023]]
- [[sources/therabot-nejm-ai-2025]]
- [[sources/dartmouth-therabot-development-2025]]
- [[sources/moma-unsupervised-anadol]]
- [[sources/refik-anadol-unsupervised-studio]]
- [[sources/lossin-e-flux-unsupervised]]
- [[sources/gamesradar-arc-raiders-interview]]
- [[sources/push-square-arc-raiders-review]]
- [[sources/metacritic-arc-raiders]]
- [[sources/pcgamer-arc-raiders-re-recording]]
- [[sources/metr-early-2025-developer-study]]
- [[sources/metr-uplift-update-2026]]
- [[sources/stenberg-curl-bug-bounty-end-2026]]
- [[sources/stenberg-ignore-the-slop-2026]]

## Related posts

- [[posts/your-code-looks-professional-can-you-explain-it]]. The post links to it for the gap between polished code and understanding. It supports the point that generated code still needs to be understood enough to maintain.
- [[posts/human-approval-agent-workflows-evidence]]. Also reads habituation and approval evidence as incomplete. The intention post does not cite it, and the link is this wiki's synthesis.
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]. Cites the same METR 2025 study as a slower result, and does not treat it as a verdict on tools.

> Maintainer note: The introduction says intention should be recognized "before starting to judge the result." The closing section says to judge intention "through the choices people make when the output disappoints them." The two are not contradictory, but the post does not reconcile them. Both are kept here as stated.

> Maintainer note: The Firefox figures (271 bugs, Firefox 150, more than 100 contributors, Claude Mythos Preview) are the post's reading of Mozilla's account. The wiki did not fetch the web, so they are not verified. Mozilla attributes the improvement to models and techniques together; the post does not separate the two.

> Maintainer note: Claude Mythos Preview is named as the model in the Mozilla example. The wiki has no page for it because it is a model name, not a product or tool page under the current schema. This is a schema question for the maintainer.

> Maintainer note: The Steam and App Store counts are recomputed from the post's own numbers and match: Apple growth of 21.8% (catalog) and 49.1% (submissions); Steam monthly shares for all eight months. This is arithmetic only. The source values were not checked against the reports.

> Maintainer note: The ARC Raiders "7.3 in users score" is a user score on Metacritic. The post sets it beside a critic's 9/10 score, and the parenthetical "(not bad, for me)" is the author's opinion.

> Maintainer note: The Pew 2026 margin of error in the chart note (±1.8 percentage points) is the post's statement of the published full-sample margin. It was not checked against the Pew topline.

> Maintainer note: The FunSearch, Therabot, and some other sources are listed in the post's References with mirrors (authors' PDF, a gwern.net copy). The post says these were used where publisher access was restricted. The wiki records the publisher identifiers and the mirror URLs as listed.

> Maintainer note: The Therabot trial result is an initial benefit in one trial, against a waiting list, in a subgroup with depressive symptoms. The post says so. The wiki keeps that scope.

> Maintainer note: The post's frontmatter gives pubDate 2026-10-24 and published true. Not changed.

