Comprehension debt is the gap between what a team or developer understands about code and what they need to understand to maintain and change it.

## Definition

[[posts/hype-check-on-loop-engineering]] treats it as a loop metric that is hard to quantify but important: the risk created when code lands that nobody can explain. ([[posts/hype-check-on-loop-engineering]])

[[posts/your-code-looks-professional-can-you-explain-it]] adopts Ahmad's definition: the difference between what a team knows about its codebase and what it needs to know to maintain and change it. ([[posts/your-code-looks-professional-can-you-explain-it]])

## What the blog says

- Track it through review questions: can the owner explain the change, the failure mode, rejected alternatives, and the rollback path? ([[posts/hype-check-on-loop-engineering]])
- AI weakens the correlation between building a sophisticated artifact and understanding it; you can acquire the result without the process that produced understanding. ([[posts/your-code-looks-professional-can-you-explain-it]])
- It "trades future understanding for present speed". Polish conceals the debt instead of removing it. ([[posts/your-code-looks-professional-can-you-explain-it]])
- The post applies the concept to individuals and offers five questions and a scale of command to find it; see [[concepts/comprehension-test]]. ([[posts/your-code-looks-professional-can-you-explain-it]])
- Ahmad's 2026 study relies on student reflective diaries, so the post uses the concept as a practical diagnostic, not a validated professional measure. ([[posts/your-code-looks-professional-can-you-explain-it]])
- The clone-review post repeats that "we can produce code faster than we can understand it," linking the not-yet-ingested code-review post, and uses a versioned inventory and small commits to leave evidence for each decision. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- The intention essay states as a decision standard that generated code still needs to be understood enough to assess and maintain, linking back to the professional-code post. ([[posts/intention-is-all-you-need]])

## Tensions and open questions

> Maintainer note: the two posts frame the concept differently. The hype check lists it as a loop metric; the later post calls it a diagnostic and explicitly not a validated measure. The definitions also differ in scope (code nobody can explain vs a team's knowledge gap, applied by the later post to individuals). They are compatible, but neither post reconciles them.

## Related

- [[concepts/loop-metrics]]
- [[concepts/comprehension-test]]
- [[concepts/illusion-of-sophistication]]
- [[concepts/acceleration-and-exploration-modes]]
- [[concepts/architecture-decision-record]]
- [[sources/ahmad-comprehension-debt]]
- [[sources/kruchten-technical-debt]]
- [[sources/qiao-genai-code-comprehension-review]]
- [[concepts/structural-erosion]]
- [[posts/turning-unknown-duplication-into-solid-architecture]]
- [[concepts/intention-in-ai-work]]
