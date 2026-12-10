An agentic workflow is a structured sequence of agent steps whose path is mostly known in advance.

## Definition

For example: read the issue, inspect the code, write a plan, implement, run tests, summarize the diff. The model fills in details inside each step. ([[posts/hype-check-on-loop-engineering]])

## What the blog says

- A loop usually calls workflows. The difference is that a loop observes feedback and decides whether to continue, while a workflow follows a known path. ([[posts/hype-check-on-loop-engineering]])
- The Sentry triage post compares "GitHub Agentic Workflows," a GitHub preview product combining repository events, MCP, controlled tools, and safe outputs, and prefers a traditional Action for the first rollout. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])

## Tensions and open questions

> Maintainer note: the post uses "agentic loops" (Willison) as a precursor and "agentic workflow" as a separate layer. These are easy to confuse.

> Maintainer note: "GitHub Agentic Workflow" is a product name, not the hype check's general concept. The Sentry triage design as a whole (fixed selection path, then a bounded agent task) fits the hype check's definition, but the post does not frame it that way.

## Related

- [[concepts/loop-engineering]]
- [[concepts/agent-harness]]
- [[tools/github-actions]]
- [[concepts/control-and-execution-planes]]
- [[posts/automating-weekly-sentry-triage-github-actions-copilot]]
