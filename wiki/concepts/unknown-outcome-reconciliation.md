Unknown-outcome reconciliation is the handling of an external effect whose result the agent cannot confirm, such as a payment request that timed out: the run records the outcome as unknown and hands the operation to a reconciliation process instead of retrying blindly or assuming success.

## Definition

The post's rule for a timed-out refund: record the outcome as unknown and hand the operation to the payment service for reconciliation. The model can still explain the order status while that check runs. ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## What the blog says

- A refund request can time out after the provider has already processed the payment. The post records the outcome as unknown instead of treating the request as failed. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- A retry reuses the identity of the original operation through the provider's idempotency mechanism, so a supported retry cannot create a second effect. ([[posts/how-much-autonomy-should-an-ai-agent-have]], [[concepts/idempotent-task-creation]])
- The runtime should persist the pending proposal and its identifiers. A new process after a restart should recover the proposal and tell it apart from a refund that actually moved money. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- Discarding the input and rerunning a completed tool call to rebuild state can duplicate work. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- A handoff must say which state the case reached: the carrier attempted delivery, the refund awaits approval, or the payment provider has not confirmed the outcome. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- Stopping a run, revoking a permission, and reversing an effect are three operations with different outcomes. A request the external service has already accepted may still need reconciliation or a separate compensating action. ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## Tensions and open questions

> Maintainer note: The post does not name the payment provider's idempotency mechanism or describe the reconciliation process. It does not say how long an unknown outcome may wait before someone is asked to resolve it. Not determined.

> Maintainer note: [[concepts/idempotent-task-creation]] covers duplicate-free creation of internal tasks and issues. This concept covers an external effect that may already have happened. The two rules are related, but the post does not link them directly.

## Related

- [[concepts/idempotent-task-creation]]
- [[concepts/stop-conditions]]
- [[concepts/agent-autonomy]]
- [[concepts/delegation-contract]]
- [[concepts/agentic-loop]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
- [[sources/featonby-making-retries-safe-idempotent-apis]]
