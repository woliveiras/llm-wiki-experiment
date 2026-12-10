Diff coverage measures whether tests execute the lines a patch changed, which reveals unexercised changes but cannot judge assertions.

## Definition

The post's "exercise" question: did tests execute the changed behavior? Candidate evidence is diff, branch, and failure-path coverage. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

## What the blog says

- Of 4,387 agent-generated PRs that modified code under test, 50.4% contained no test changes. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Existing tests covered 61.5% of changed executable lines in Java and 27.0% in Python; 64.8% of Python PRs executed none of the changed lines. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Agent-added tests increased diff coverage in only 35.9% of Java and 22.5% of Python code-plus-tests cases. Lines inside try/catch had miss rates above 80% in both languages. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- A harness can use changed-code and branch coverage, explicit error scenarios, checks that new tests increase exercised behavior, and integration validation where unit tests cannot reach. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

## Tensions and open questions

- Coverage cannot prove expectations are correct, and high coverage does not imply a strong oracle. The code-before-test study saw 95% to 99% line coverage with very different fault detection. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- The PR coverage study instrumented only a subset of collected repositories and PRs. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

> Maintainer note: [[posts/your-code-looks-professional-can-you-explain-it]] says tests can cover lines without protecting behavior; this post gives the same caveat with data.

## Related

- [[concepts/independent-test-oracle]]
- [[concepts/proportional-verification]]
- [[concepts/harness-evaluation]]
- [[sources/dipongkor-test-coverage-agentic-prs]]
- [[sources/konstantinou-coding-before-testing]]
