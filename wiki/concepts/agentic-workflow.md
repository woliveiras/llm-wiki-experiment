An agentic workflow is a structured sequence of agent steps whose path is mostly known in advance.

## Definition

For example: read the issue, inspect the code, write a plan, implement, run tests, summarize the diff. The model fills in details inside each step. ([[posts/hype-check-on-loop-engineering]])

## What the blog says

- A loop usually calls workflows. The difference is that a loop observes feedback and decides whether to continue, while a workflow follows a known path. ([[posts/hype-check-on-loop-engineering]])
- The Sentry triage post compares "GitHub Agentic Workflows," a GitHub preview product combining repository events, MCP, controlled tools, and safe outputs, and prefers a traditional Action for the first rollout. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- The software factory tutorial chains role-specific agent steps (Issue to Code, Code Review, QA, Repair, Documentation, Incident Response) along GitHub events, with a known path from labeled issue to merge. See [[concepts/software-factory]]. ([[posts/software-factory-with-github-actions]])
- The autonomy post contrasts a workflow whose path is selected in code with a model-directed agent, says both can be combined (an agent gathers evidence, then a fixed workflow handles the refund), and makes a fixed workflow the baseline: keep agent discretion only where it improves verified outcomes on the cases the workflow fails. ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## Tensions and open questions

> Maintainer note: the post uses "agentic loops" (Willison) as a precursor and "agentic workflow" as a separate layer. These are easy to confuse.

> Maintainer note: "GitHub Agentic Workflow" is a product name, not the hype check's general concept. The Sentry triage design as a whole (fixed selection path, then a bounded agent task) fits the hype check's definition, but the post does not frame it that way.

> Maintainer note: the factory post never says "agentic workflow"; classifying it here is my synthesis. Its single repair attempt is the only step that reacts to feedback, so it is mostly a workflow with one bounded loop.

## Related

- [[concepts/loop-engineering]]
- [[concepts/agent-harness]]
- [[tools/github-actions]]
- [[concepts/control-and-execution-planes]]
- [[posts/automating-weekly-sentry-triage-github-actions-copilot]]
- [[concepts/software-factory]]
- [[posts/software-factory-with-github-actions]]
- [[concepts/agent-autonomy]]
- [[sources/anthropic-building-effective-agents]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
