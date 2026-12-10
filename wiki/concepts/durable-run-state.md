Durable run state is what an agent runtime persists so a paused, interrupted, or timed-out run can resume, be handed off, or be reconciled without repeating effects.

## Definition

Store the goal and its owner, scope and limits, what the agent has verified, the pending action, and relevant authorization or execution identifiers, plus enough context to explain an interruption. Approval and completion are ordinary application states that can be inspected later. ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## What the blog says

- A proposal awaiting approval is persisted and waits outside the active run; approval returns it to the policy check with current authorization, limits, and business state. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- After a browser close or worker restart, a new process should distinguish a pending refund from one that moved money. Rerunning a completed tool call to rebuild state can duplicate work. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- A run should be able to ask for a missing fact and resume with the answer. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- A refund can time out after the provider processed it: record the outcome as unknown, hand the operation to the payment service for reconciliation, and reuse the original operation identity through the provider's idempotency mechanism on retry. See [[sources/featonby-idempotent-retries]]. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- When the budget runs out, keep the last verified facts and the open question; a handoff should say which state was reached, what evidence exists, and which decision remains. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- Stopping a run from outside the model prevents future tool calls, but an action already accepted externally may need reconciliation or a compensating action. ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## Tensions and open questions

> Maintainer note: [[concepts/deterministic-selection]] (Sentry post) uses idempotency keys to stop duplicate task creation; this post uses provider idempotency to stop duplicate side effects on retry. Same mechanism, different layer.

> Maintainer note: the page name is mine; the post has no single term for this.

## Related

- [[concepts/delegation-contract]]
- [[concepts/agent-harness]]
- [[concepts/loop-stop-conditions]]
- [[concepts/trajectory-observability]]
- [[concepts/deterministic-selection]]
- [[sources/featonby-idempotent-retries]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
