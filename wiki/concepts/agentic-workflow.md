An agentic workflow is a structured sequence of agent steps whose path is mostly known in advance.

## Definition

For example: read the issue, inspect the code, write a plan, implement, run tests, summarize the diff. The model fills in details inside each step. ([[posts/hype-check-on-loop-engineering]])

## What the blog says

- A loop usually calls workflows. The difference is that a loop observes feedback and decides whether to continue, while a workflow follows a known path. ([[posts/hype-check-on-loop-engineering]])

## Tensions and open questions

> Maintainer note: the post uses "agentic loops" (Willison) as a precursor and "agentic workflow" as a separate layer. These are easy to confuse.

## Related

- [[concepts/loop-engineering]]
- [[concepts/agent-harness]]
