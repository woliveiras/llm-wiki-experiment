An idempotent retry repeats an external action under the identity of the original operation, so a repeated request cannot create a second effect.

## Definition

- **Idempotent retry:** a retry that the provider can recognize as the same operation, through its idempotency mechanism, so the effect happens at most once ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- **Unknown outcome:** a request that timed out after the provider may have acted. The post's rule is to record the outcome as unknown, not as failed ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

## What the blog says

- A transient read failure can usually be retried within the run's budget ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- A refund request can time out after the payment provider has processed it. The system records the outcome as unknown and gives the operation to the payment service for reconciliation ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- A retried refund must reuse the original operation's identity through the provider's idempotency mechanism ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Rerunning a completed tool call to rebuild state can duplicate work. The post says to keep the state needed to resume instead ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

## Tensions and open questions

- The post names the idempotency mechanism without naming a provider's mechanism or its key format ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- The post does not say how long a provider keeps idempotency records, or what happens when the key is reused after that window.

> Maintainer note: The post cites Featonby's AWS article on idempotent APIs in its references, but does not link it in the body. The link between that article and this section is my inference from topic. See [[sources/featonby-2021-idempotent-apis]].

## Related

- [[concepts/delegation-contract]]
- [[concepts/verified-outcome-measurement]]
- [[concepts/agent-harness]]
- [[sources/featonby-2021-idempotent-apis]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
