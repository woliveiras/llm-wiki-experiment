The comprehension test is the post's five-question check and seven-level scale for judging whether you understand a system or merely possess its files.

## Definition

Five questions: can I explain it, modify it, diagnose it, justify it, and reconstruct it? Each has sub-questions, for example which invariants must stay true, which alternatives were rejected, and whether you could draw the architecture from memory. ([[posts/your-code-looks-professional-can-you-explain-it]])

The scale of command: 0 execution, 1 description, 2 explanation, 3 modification, 4 diagnosis, 5 justification, 6 reconstruction. ([[posts/your-code-looks-professional-can-you-explain-it]])

## What the blog says

- The author derived the questions with an LLM from the cited research and his own experience. They are a starting point, not a validated scale. ([[posts/your-code-looks-professional-can-you-explain-it]])
- No perfect score is needed. The warning pattern is being able to execute and describe a system but not justify or reconstruct it. ([[posts/your-code-looks-professional-can-you-explain-it]])
- AI makes it easy to sit at level 0 while holding an artifact that looks like level 6, so the artifact and the author's command become separate measurements. ([[posts/your-code-looks-professional-can-you-explain-it]])
- Explaining a system aloud or in writing is a cheap way to find the edge of your knowledge. See [[concepts/illusion-of-explanatory-depth]]. ([[posts/your-code-looks-professional-can-you-explain-it]])
- Asking the AI to explain does not count: access to an answer does not show you can use it under pressure or notice when it is wrong. ([[posts/your-code-looks-professional-can-you-explain-it]])
- Related practices: write a prediction before running generated code, and run reconstruction tests (draw the system without the code, change a rule, diagnose a simulated failure). ([[posts/your-code-looks-professional-can-you-explain-it]])

## Tensions and open questions

> Maintainer note: the name "comprehension test" is mine; the post says "the five questions" and "a scale of command". The questions resemble the review questions [[posts/hype-check-on-loop-engineering]] suggests for tracking comprehension debt (explain the change, failure mode, rejected alternatives, rollback path), but the hype check's list includes a rollback path and this post's does not.

> Maintainer note: the scale orders diagnosis (4) below justification (5), but the post does not argue that the levels are cumulative.

## Related

- [[concepts/comprehension-debt]]
- [[concepts/illusion-of-sophistication]]
- [[concepts/illusion-of-explanatory-depth]]
- [[concepts/architecture-decision-record]]
