Retrying an operation under the identity of the original so a supported retry cannot create a second effect, with unknown outcomes reconciled rather than re-run.

## Definition

If a service retries an action such as a refund, it reuses the identity of the original operation through the provider's idempotency mechanism, which prevents a supported retry from creating a second effect ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

## What the blog says

- A transient read failure can usually be retried within budget ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- A refund request can time out after the provider processed it; record the outcome as unknown and hand the existing operation to the payment service for reconciliation ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- The model can still explain the order status while payment is being checked ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- A restarted process should recover a pending proposal and distinguish it from a refund that actually moved money ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Rerunning a completed tool call to reconstruct state can duplicate work ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Cancellation stops future tool calls; an action an external service already accepted may still need reconciliation or a compensating action ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Revoking a permission, stopping a run, and reversing an effect are three operations with different outcomes ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

> Maintainer note: The idempotency guidance likely draws on [[sources/featonby-2021-making-retries-safe-idempotent-apis]], listed only under References. Inferred.

## Tensions and open questions

> Maintainer note: [[concepts/task-scoped-access]] makes a related point that deleting a VM does not undo effects that already left it ([[posts/running-a-bot-without-access-to-personal-files]]). Both posts separate stopping an agent from reversing its effects. Synthesis.

## Related

- [[concepts/delegation-contract]]
- [[concepts/agent-harness]]
- [[concepts/task-scoped-access]]
- [[sources/featonby-2021-making-retries-safe-idempotent-apis]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
