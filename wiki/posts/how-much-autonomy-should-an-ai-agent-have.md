Post (2026-12-10) that breaks agent autonomy down by decision, encodes its limits in a delegation contract enforced by the runtime and services, and measures broader delegation against a fixed-workflow baseline.

## Claim

Autonomy is not a single permission but the set of decisions an agent may make within authority the application enforces; it is distinct from capability and from authority. Limits should be written as an enforceable delegation contract, authorization checked in the service that owns the data or action, and broader autonomy granted only when it improves independently verified outcomes over a fixed workflow at acceptable cost and risk ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

## Key points

- Metadata: title "How Much Autonomy Should an AI Agent Have?", published 2026-12-10, tags ai-agents, ai-engineering, architecture, engineering-practices, software-engineering ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Running example: an order-support agent investigating a late delivery with conflicting order-service and carrier records; freedom to investigate does not authorize a refund ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Defines autonomy for an LLM agent as how much of a task it can decide and carry out without another human decision, specified per task, action set, and environment ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Separates capability (what it can do reliably), authority (what the application and credentials permit), and autonomy (which decisions it makes under that authority); a model upgrade, a broader credential, and changed confirmation points each need a different evaluation ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Contrasts model-directed agents with workflows whose path is selected in code; a scheduled refund job has automation and authority but no discretion over its path ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Adapts Parasuraman, Sheridan, and Wickens (2000) stages of automation into six decisions: initiation, information acquisition, interpretation and planning, action, time and resources, completion and escalation ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Limits apply per operation and cumulatively: a per-order cap does not bound many small actions, so add a task-level volume limit ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Delegating to a second agent keeps the same boundaries: scoped assignment, service-checked identity, task bound to the original customer and order ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Delegation contract example: scope, allowed actions, approval of exact order/amount/currency, evidence, six tool calls and 30 seconds of active processing, stop conditions ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Business limits differ from execution budgets; an order ID in the conversation carries no authority on its own ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Approvals bind to a concrete proposal and are rechecked against current permissions and state on resume ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- The runtime ("sometimes called the agent harness") persists pending proposals so a restarted process can tell a pending refund from one that moved money ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- A timed-out payment is recorded as unknown and reconciled; retries reuse the original operation identity via the provider's idempotency mechanism ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Revoking a permission, stopping a run, and reversing an effect are three different operations ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Build a fixed workflow first; give the agent discretion only for the specific decisions where the workflow fails, and keep it only if verified outcomes improve ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Rollout: historical or synthetic cases, shadow mode beside the live workflow, then a small live slice, with an independent switch for the new action ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Measures are computed over all in-scope requests; τ-bench is used to show a correct final state can hide a skipped confirmation ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Worked example: 100 requests, USD 240, 62 resolved autonomously, 18 with human help: 62%, 80%, USD 3 per verified resolution ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Zero observed violations in a pilot is evidence about tested cases, not proof of zero risk ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

> Maintainer note: The contract section opens with two near-duplicate lead-in sentences ("For the order case, you could start..." / "For the order-support case, one starting point is:"), which looks like an editing leftover in the post. The phrase "The diagram, actually, shows" also reads like a revision artifact. Not a factual issue; flagged for the author.

## Concepts and tools

- [[concepts/agent-autonomy]]
- [[concepts/delegation-contract]]
- [[concepts/fixed-workflow-baseline]]
- [[concepts/idempotent-retry]]
- [[concepts/delegated-work-evaluation]]
- [[concepts/agent-harness]]
- [[concepts/execution-authority-accountability]]
- [[concepts/task-scoped-access]]
- [[concepts/per-action-approval]]
- [[concepts/risk-based-escalation]]
- [[concepts/human-oversight-of-agents]]
- [[concepts/cost-per-accepted-task]]

No tool pages: the post names no product.

## External sources cited

- [[sources/anthropic-2024-building-effective-agents]]
- [[sources/parasuraman-2000-types-levels-human-interaction-automation]]
- [[sources/owasp-2025-llm06-excessive-agency]]
- [[sources/featonby-2021-making-retries-safe-idempotent-apis]]
- [[sources/anthropic-2026-demystifying-evals-ai-agents]]
- [[sources/yao-2025-tau-bench]]

> Maintainer note: Only Parasuraman et al. and τ-bench are named in the body. The other four appear only under References; their "Used to support" mappings are inferred by topic.

## Related posts

> Maintainer note: The post links no other blog post. The links below are my synthesis.

- [[posts/human-approval-agent-workflows-evidence]] — same oversight problem; this post adds concrete approval binding and proposes escalation criteria in contract form, where the earlier post found no validated policy.
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]] — cost per verified resolution here has the same shape as cost per accepted task there.
- [[posts/running-a-bot-without-access-to-personal-files]] — also cites OWASP LLM06 and frames access per task.
- [[posts/how-codex-sandboxes-local-commands]] — Codex's split of approval policy and permission profile is one product's version of the autonomy/authority split.
