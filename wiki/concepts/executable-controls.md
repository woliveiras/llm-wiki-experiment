Executable controls enforce critical workflow steps through the harness's state machine or external checks, instead of relying on the agent to follow written instructions.

## Definition

The post's principle: "a prompt can describe a workflow; it cannot prove that the workflow occurred." An instruction such as "inspect all consumers" is an expectation; a control blocks the implementation phase until an impact map exists. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

## What the blog says

- In CodeCompass, the agent used the graph tool in 42% of graph-enabled trials and ignored it in 58%; mean ACS was 99.5% when used and 80.2% when skipped. Adoption was 0% on structural tasks despite an explicit instruction. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- The CodeCompass authors suggest the model chose a cheaper built-in search when the task looked easy. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Prompt structure still mattered: moving a mandatory checklist to the end of the prompt raised hidden-dependency adoption from 85.7% to 100%. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Style, optional exploration, naming preferences, and response structure can stay advisory. Steps whose omission can invalidate the result need controls: impact analysis, test and build commands, protected tests, migration checks, schema validation, static analysis, secret scanning, approvals, evidence completeness. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- "The more important the constraint, the less enforcement should depend on model memory." ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Operational reliability metrics include skipped mandatory steps, ignored tools, bypassed gates, and protected artifacts modified. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- "A prompt saying 'do not push' is not an authorization control"; execution sandboxes should constrain egress, secrets, and repository tokens instead. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- The execution-boundaries post's `AGENTS.md` isolation policy "can require the decision and make the agent stop," while the harness or runtime still has to provision and enforce the selected boundaries. ([[posts/coding-agent-execution-boundaries]])
- "Instructions do not enforce permissions": Copilot repository instructions describe the remediation rules, but read-only credentials, protected branches, limited tools, and human review do the enforcing. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Selection policy is code with tests that the workflow runs before selecting, so eligibility and budgets are reviewable like any other change. See [[concepts/deterministic-selection]]. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- The software factory enforces its boundaries in workflow jobs rather than prompts: path validation before publish, a network-disabled test container, a separate App-token job, author-login checks, and a repair scope that excludes tests and workflows. ([[posts/software-factory-with-github-actions]])

## Tensions and open questions

- CodeCompass measured tool adoption under prompts, not this control architecture; the control design is the post's engineering response, not a tested result. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

> Maintainer note: [[posts/hype-check-on-loop-engineering]] names hooks and deterministic verifiers as loop machinery, which look like concrete mechanisms for the controls this post describes. Neither post makes that connection.

## Related

- [[concepts/agent-harness]]
- [[concepts/repository-navigation]]
- [[concepts/proportional-verification]]
- [[concepts/maker-checker-verifier]]
- [[concepts/loop-stop-conditions]]
- [[sources/paipuru-codecompass]]
- [[sources/claude-code-hooks-guide]]
- [[sources/openai-codex-hooks]]
- [[concepts/hidden-dependency]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
- [[concepts/approval-policy]]
- [[posts/coding-agent-execution-boundaries]]
- [[concepts/deterministic-selection]]
- [[posts/automating-weekly-sentry-triage-github-actions-copilot]]
- [[concepts/software-factory]]
- [[posts/software-factory-with-github-actions]]
