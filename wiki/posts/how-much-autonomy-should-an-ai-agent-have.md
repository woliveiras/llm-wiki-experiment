A design guide (2026-12-10) that breaks LLM-agent autonomy into separate decisions, encodes their limits in a delegation contract, follows them through the runtime, and measures whether broader delegation pays off.

## Claim

Autonomy is not a single permission but a set of decisions an agent may make within authority the application enforces, specified per task, action set, and environment. Each action should be bounded, authorized in the service that owns the data or effect, and verified against that service's state rather than the agent's report. Start from a fixed workflow, delegate only the decision it handles badly, and broaden scope only when verified outcomes justify the added risk; a more capable model is a reason to test broader autonomy, not to grant it. ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## Key points

- Running example (hypothetical): an order-support agent investigates a late delivery from conflicting order and carrier records; freedom to investigate does not authorize the refund the customer then asks for. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- Defines autonomy as how much of a task the system can decide and carry out "without another human decision." ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- Separates capability (what the system can do reliably), authority (what the application and credentials permit), and autonomy (which decisions it makes without a person). A model upgrade, a broader credential, and a changed confirmation point each need a different evaluation. See [[concepts/agent-autonomy]]. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- Contrasts a model-directed agent with a workflow whose path is selected in code; a scheduled refund job has automation and authority but no discretion over its path. Both can be combined in one system. See [[concepts/agentic-workflow]]. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- Adapts Parasuraman, Sheridan, and Wickens (2000) into six decisions: initiation, information acquisition, interpretation and planning, action, time and resources, completion and escalation. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- Set limits per operation and account for cumulative impact: a per-order cap does not bound many small actions, so add a task-level volume limit. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- When delegating to a second agent, scope its assignment, have the service check its identity and authorization, and keep it bound to the original customer and order. See [[concepts/subagent]]. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- A delegation contract (scope, allowed actions, approval, evidence, limits, stop conditions) turns scope and oversight choices into enforceable rules and needs an owner. See [[concepts/delegation-contract]]. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- Keep business limits (who may move how much money) separate from execution budgets (six tool calls, 30 seconds of active processing). An order ID in the conversation "carries no authority on its own." ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- Approvals should show the concrete effect ("Refund €25 ... for order 3142"), be bound to that proposal, and be rechecked against current permissions and state on resume. See [[concepts/approval-policy]]. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- The runtime (agent harness) checks budgets, applies policy to each proposal, persists proposals awaiting approval outside the active run, and verifies completion against evidence. See [[concepts/agent-harness]]. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- Persist goal, owner, scope, verified facts, pending action, and identifiers so a restarted process can tell a pending refund from one that moved money; record a timed-out payment as unknown and reconcile through the provider's idempotency mechanism. See [[concepts/durable-run-state]]. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- Revoking a permission, stopping a run, and reversing an effect "are three operations with different outcomes." ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- Build the fixed-workflow baseline first, find the cases it fails (cancelled labels, split shipments), and keep agent discretion only if it improves verified outcomes. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- Before widening action scope, ask how many records an error can affect, how fast it is detected, what reversal costs, and whether the customer can intervene. Roll out from historical or synthetic cases to shadow mode to a small live share, with an independent switch for the new action. See [[concepts/progressive-rollout]]. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- Evaluation unit: one in-scope user goal ending in independently verified success, correct handoff, or failure. Grade both the outcome and the authorization path; τ-bench shows a correct final state can hide a skipped confirmation. See [[tools/tau-bench]]. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- Compute metrics over all in-scope requests so declining hard cases cannot inflate success. Worked example: 100 requests, USD 240, 62 resolved alone, 18 with help, giving 62%, 80%, and USD 3 per verified resolution. See [[concepts/cost-per-accepted-task]]. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- Zero observed policy violations in a pilot is evidence about the cases tested, "not proof that the risk is zero." ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## Concepts and tools

- [[concepts/agent-autonomy]]
- [[concepts/delegation-contract]]
- [[concepts/durable-run-state]]
- [[concepts/agentic-workflow]]
- [[concepts/approval-policy]]
- [[concepts/human-oversight-strategies]]
- [[concepts/agent-harness]]
- [[concepts/loop-stop-conditions]]
- [[concepts/least-privilege-credentials]]
- [[concepts/execution-authority-accountability]]
- [[concepts/subagent]]
- [[concepts/progressive-rollout]]
- [[concepts/trajectory-observability]]
- [[concepts/independent-test-oracle]]
- [[concepts/cost-per-accepted-task]]
- [[concepts/loop-metrics]]
- [[tools/tau-bench]]

## External sources cited

- [[sources/anthropic-building-effective-agents]]
- [[sources/parasuraman-types-levels-automation]]
- [[sources/owasp-llm06-excessive-agency]]
- [[sources/featonby-idempotent-retries]]
- [[sources/anthropic-demystifying-evals]]
- [[sources/yao-tau-bench]]

> Maintainer note: the body has no hyperlinks. Parasuraman et al. and τ-bench are named in the body next to their claims; the other four references appear only under References, so their claim mappings are my inference.

## Related posts

- [[posts/human-approval-agent-workflows-evidence]] — the evidence review on approval and escalation; this post takes the same "start from the decision and its evidence" line and turns it into a contract and runtime design. (maintainer link; neither post links the other)
- [[posts/hype-check-on-loop-engineering]] — stop conditions, budgets, and least-privilege credentials for loops; this post separates business limits from execution budgets. (maintainer link; neither post links the other)
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]] — cost per accepted task, close to this post's cost per verified resolution. (maintainer link; neither post links the other)
- [[posts/automating-weekly-sentry-triage-github-actions-copilot]] — a deterministic selector, human approval before delegation, staged rollout, and idempotency keys; a concrete case of the fixed-workflow-plus-bounded-agent mix. (maintainer link; neither post links the other)
- [[posts/software-factory-with-github-actions]] — workflow-enforced boundaries around agent judgment steps and a maintainer accountable for the merge. (maintainer link; neither post links the other)
- [[posts/coding-agent-execution-boundaries]] — uses "authority" for credentials and permissions, matching this post's definition. (maintainer link; neither post links the other)

> Maintainer note: first post with a non-coding running example (customer support and payments) used to discuss agent design in general; earlier agent posts are about coding agents or a personal laptop bot.
