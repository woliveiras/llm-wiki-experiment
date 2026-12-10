Splitting an agent-driven automation into a deterministic control plane that selects work and an agentic execution plane that starts only after a human authorizes one task.

## Definition

The control plane is "intentionally plain": a versioned workflow queries structured data, applies hard gates, scores, deduplicates, and creates a triage record. The execution plane starts only after a person approves one candidate; the agent then reads the record, inspects one repository, gathers extra context, runs checks, and opens a draft pull request. A human gate sits between them. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])

## What the blog says

- Manual triage mixes four jobs (selection, diagnosis, implementation, governance); one prompt such as "find our worst Sentry issue and fix it" leaves all four to one non-deterministic run that is hard to reproduce, audit, budget, or stop at the right point. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- REST handles selection because eligibility and budgets belong in structured, testable rules; MCP gives the agent context only after approval. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- People still authorize the work and merge the result; passing CI "does not replace product judgment." ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- The selection contract stays separate from newer agent APIs, so the control plane can run in report-only mode while agent features are unavailable or in preview. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- The post's conclusion calls the cron expression and the Copilot prompt implementation details around the selection, authorization, and execution boundary. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- The software factory tutorial calls GitHub the control plane: Issues, labels, Actions, branches, pull requests, and a GitHub App; Codex proposes changes inside it, and "the workflow decides" what the agent may see, read, write, and publish. See [[concepts/software-factory]]. ([[posts/software-factory-with-github-actions]])

## Tensions and open questions

> Maintainer note: "control plane" here means the deterministic selection workflow inside one repository. [[concepts/control-plane-ownership]] uses the same term for a company-wide layer (client, identity, policy, routing, telemetry). The two usages are different scopes; do not merge them.

> Maintainer note: this resembles the distinction in [[concepts/agentic-workflow]] and [[concepts/closed-and-open-loops]]: the control plane is a fixed path with objective checks, and the agent works inside a bounded task. The post does not use that vocabulary.

> Maintainer note: in the factory post the label starts the agent directly, with no deterministic selection step; the control plane is event routing, file-path validation, and credential separation rather than candidate selection as in the Sentry post.

## Related

- [[concepts/deterministic-selection]]
- [[concepts/approval-policy]]
- [[concepts/progressive-rollout]]
- [[concepts/control-plane-ownership]]
- [[concepts/agentic-workflow]]
- [[tools/github-actions]]
- [[tools/sentry]]
- [[posts/automating-weekly-sentry-triage-github-actions-copilot]]
- [[concepts/software-factory]]
- [[posts/software-factory-with-github-actions]]
