A post arguing that AI-assisted coding breaks the link between how sophisticated code looks and how well its author understands it, with five questions and a scale to test your own command of a system.

## Claim

AI agents can produce the visible signs of engineering maturity (layers, passing tests, logs, typed inputs, documentation) before anyone builds a mental model of the system. Those signs do not show that the author understands the decisions, so the author should test whether they can explain, modify, diagnose, justify, and reconstruct the code. ([[posts/your-code-looks-professional-can-you-explain-it]])

## Key points

- AI weakens the old correlation between building an artifact and understanding it, because the result can now be acquired without the process that used to produce understanding. ([[posts/your-code-looks-professional-can-you-explain-it]])
- The post names this gap "comprehension debt" by citing Ahmad, and defines it as the difference between what a team knows about its codebase and what it needs to know. ([[posts/your-code-looks-professional-can-you-explain-it]])
- Polished signals (compiling code, passing tests, documentation, dashboards, typed inputs) do not prove that anyone understands the decisions or failure modes. ([[posts/your-code-looks-professional-can-you-explain-it]])
- Five questions: can I explain, modify, diagnose, justify, and reconstruct the system. The post says it derived them with an LLM from research and its own experience, and calls them a starting point, not a validated scale. ([[posts/your-code-looks-professional-can-you-explain-it]])
- A seven-level scale runs from execution (level 0) through description, explanation, modification, diagnosis, and justification to reconstruction (level 6). ([[posts/your-code-looks-professional-can-you-explain-it]])
- Tests, docs, and observability can carry the same blind spots as the code. Tests may confirm implementation details, generated docs may not be absorbed by the team, and telemetry helps only when it answers operational questions. ([[posts/your-code-looks-professional-can-you-explain-it]])
- Practices the post uses: ask for justifications instead of descriptions, write a prediction before running generated code, run reconstruction tests, and record decisions in short architecture decision records. ([[posts/your-code-looks-professional-can-you-explain-it]])
- Acceleration (the developer already knows the solution) is easier to absorb than exploration (the model helps define it). ([[posts/your-code-looks-professional-can-you-explain-it]])

> Maintainer note: The post treats the five questions and the seven-level scale as its own heuristic. The levels are not from a cited source, and the post says they are not validated. Cite them as the post's framework.

> Maintainer note: The post says "Explaining code is easy for a model" and that asking the AI to explain does not close the gap. It cites nothing for either claim. Treat both as the author's synthesis.

> Maintainer note: The body names only Ahmad, Barke, and GitHub Copilot. It does not name Al Madi, Ferdowsi, Kruchten, Perry, Qiao, Risko, Rozenblit, Skitka, Tang, or Vaithilingam. Their source pages record each match to a claim as inferred.

> Maintainer note: The post says the 2026 comprehension-debt study relies on student reflective diaries and does not establish the same pattern for professional teams. Keep that caveat when citing Ahmad.

## Concepts and tools

- [[concepts/comprehension-debt]]
- [[concepts/scale-of-command]]
- [[concepts/illusion-of-explanatory-depth]]
- [[concepts/automation-bias]]
- [[concepts/acceleration-and-exploration]]
- [[tools/github-copilot]] (the tool named in the two Copilot studies the post cites)

## External sources cited

- [[sources/ahmad-comprehension-debt-2026]]
- [[sources/al-madi-copilot-readability-2022]]
- [[sources/barke-grounded-copilot-2023]]
- [[sources/ferdowsi-live-programming-2024]]
- [[sources/kruchten-technical-debt-2012]]
- [[sources/perry-insecure-code-ai-assistants-2023]]
- [[sources/qiao-genai-code-comprehension-review-2025]]
- [[sources/risko-cognitive-offloading-2016]]
- [[sources/rozenblit-keil-explanatory-depth-2002]]
- [[sources/skitka-automation-bias-1999]]
- [[sources/tang-eye-tracking-llm-code-2024]]
- [[sources/vaithilingam-expectation-vs-experience-2022]]

## Related posts

- [[posts/hype-check-on-loop-engineering]]. Lists comprehension debt as one of six proposed loop metrics, and the same AI-engineering practice question applies. The post does not cite this post.
- The post links to `/posts/code-review-in-the-ai-era-we-need-to-change/` as its team-level counterpart. That post is not in the wiki and was not ingested.
- [[posts/how-to-build-a-reliable-coding-agent-harness]]. Links to this post for the gap between polished code and real understanding. Its point that tests can match the implementation rather than the requirement is the verification side of the same concern.
- [[posts/turning-unknown-duplication-into-solid-architecture]]. Describes a team that recorded a decision for each duplicate group, so the reason for each choice survives the change. That is one practical answer to the gap this post describes.
- [[posts/intention-is-all-you-need]]. Makes the same point about generated code: the author still has to understand enough of it to assess and maintain it.

> Maintainer note: The overlap with [[concepts/loop-failure-modes]] (verification theater) is close. This post's point that tests can confirm implementation rather than requirements is the same concern, stated for a single developer.
