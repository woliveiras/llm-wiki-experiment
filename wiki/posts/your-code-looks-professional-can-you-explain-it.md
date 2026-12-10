A post (2026-07-21) arguing that AI-generated code can look mature while its author cannot explain it, with five questions to test your own command of a system.

## Claim

AI-assisted programming weakens the old correlation between building a sophisticated artifact and understanding it, so polished code, tests, docs, and observability no longer show that anyone understands the system. The post offers five questions and a scale of command to find that gap in your own work, and argues that unexplained polish conceals comprehension debt instead of removing it. ([[posts/your-code-looks-professional-can-you-explain-it]])

## Key points

- Framed as the individual counterpart to the post on code review in the AI era, which covers teams and process. ([[posts/your-code-looks-professional-can-you-explain-it]])
- Building a system used to produce understanding as a byproduct. Agents let you acquire the result without that process; Stack Overflow, libraries, and outsourcing did this before, but agents increase the scale and speed. ([[posts/your-code-looks-professional-can-you-explain-it]])
- Cites research that Copilot users liked the tool but struggled to understand, edit, and debug its output, and a systematic review saying AI shifts effort from writing code to understanding, verifying, and integrating it. ([[posts/your-code-looks-professional-can-you-explain-it]])
- Adopts Ahmad's term comprehension debt, while noting the 2026 study relies on student reflective diaries and is used here as a diagnostic, not a validated professional measure. ([[posts/your-code-looks-professional-can-you-explain-it]])
- A table of observable signals (passing tests, organized architecture, docs, dashboards, working deploys, typed inputs) and what each does not prove. See [[concepts/illusion-of-sophistication]]. ([[posts/your-code-looks-professional-can-you-explain-it]])
- Model-generated code was rated about as readable as human code but got less visual attention; AI-assisted participants wrote less secure code while feeling more confident. The post ties this to automation bias. ([[posts/your-code-looks-professional-can-you-explain-it]])
- Five questions: can I explain, modify, diagnose, justify, and reconstruct it? The author says he derived them with an LLM from research and his own experience; they are a starting point, not a validated scale. ([[posts/your-code-looks-professional-can-you-explain-it]])
- A seven-level scale of command, from 0 (execution) to 6 (reconstruction). AI makes it easy to sit at level 0 with an artifact that looks like level 6. ([[posts/your-code-looks-professional-can-you-explain-it]])
- Tests, docs, and observability can share the implementation's blind spots. Asking the AI to explain the system does not close the gap. ([[posts/your-code-looks-professional-can-you-explain-it]])
- Practices: ask for justifications instead of descriptions, write a prediction before running generated code, do reconstruction tests, and record decisions in short architecture decision records. ([[posts/your-code-looks-professional-can-you-explain-it]])
- Distinguishes Barke's acceleration mode from exploration mode; acceleration is easier to absorb. ([[posts/your-code-looks-professional-can-you-explain-it]])

> Maintainer note: like the loop engineering hype check, this post lists its references only under References and does not link them next to claims. It names Ahmad and Barke in the body; every other claim-to-source mapping on the source pages is my inference.

## Concepts and tools

- [[concepts/comprehension-debt]]
- [[concepts/illusion-of-sophistication]]
- [[concepts/comprehension-test]]
- [[concepts/automation-bias]]
- [[concepts/illusion-of-explanatory-depth]]
- [[concepts/acceleration-and-exploration-modes]]
- [[concepts/architecture-decision-record]]
- [[concepts/maker-checker-verifier]]
- [[tools/github-copilot]]
- [[tools/claude-code]]

## External sources cited

- [[sources/ahmad-comprehension-debt]]
- [[sources/al-madi-readability-copilot]]
- [[sources/barke-grounded-copilot]]
- [[sources/ferdowsi-live-programming]]
- [[sources/kruchten-technical-debt]]
- [[sources/perry-insecure-code-ai-assistants]]
- [[sources/qiao-genai-code-comprehension-review]]
- [[sources/risko-cognitive-offloading]]
- [[sources/rozenblit-illusion-of-explanatory-depth]]
- [[sources/skitka-automation-bias]]
- [[sources/tang-validating-llm-code-eye-tracking]]
- [[sources/vaithilingam-expectation-vs-experience]]

## Related posts

- [[posts/hype-check-on-loop-engineering]] — also treats comprehension debt, there as a loop metric. ([[posts/your-code-looks-professional-can-you-explain-it]])
- [[posts/how-to-build-a-reliable-coding-agent-harness]] — links back to this post as its counterpart on polished code vs understanding. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Not ingested: code-review-in-the-ai-era-we-need-to-change, linked as the team-level counterpart. ([[posts/your-code-looks-professional-can-you-explain-it]])
- [[posts/human-approval-agent-workflows-evidence]] — cites a habituation study of agent-PR reviewers, close to this post's automation-bias point. (maintainer link; neither post links the other)
- [[posts/intention-is-all-you-need]] — links to this post for the gap between generating code and understanding it. ([[posts/intention-is-all-you-need]])
