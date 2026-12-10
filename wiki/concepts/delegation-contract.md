A delegation contract writes a team's choices about an agent's scope and oversight as rules the application can enforce, before the agent gets tools.

## Definition

A policy with an owner who updates it when business rules change, covering scope, allowed actions, approval, evidence, limits, and stop conditions. ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## What the blog says

- Order-support example: investigate one order for the authenticated customer; read the order and tracking, prepare a refund proposal; a reviewer with refund authority approves exact order, amount, and currency; carrier and payment records as evidence; six tool calls (including retries) and 30 seconds of active processing; finish, wait, or close with a reason. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- Business limits (who may move how much money) are separate from execution budgets (API calls, active time); the approval deadline is tracked separately. See [[concepts/loop-stop-conditions]]. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- Authorization belongs in the service that reads the record or commits the action, using the authenticated identity and the actual resource. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- The approval should name the effect, be bound to that proposal, and be rechecked against current permissions and payment state on resume. See [[concepts/approval-policy]]. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- Place approval where someone has information that could change the decision: a rule can handle an eligible standard refund, while a disputed delivery may need a person. Routing every tool call to one reviewer spends time on easily verified reads; measure that time against the mistakes review catches. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- A sub-agent gets a scoped assignment checked by the service and stays bound to the original customer and order. See [[concepts/subagent]]. ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## Tensions and open questions

> Maintainer note: the contract's shape (scope, actions, approvals, evidence, budgets, stop conditions) overlaps with the "operational contract" of stop conditions in [[posts/hype-check-on-loop-engineering]] and with the Sentry post's task contract. The term "delegation contract" is this post's; the limits are an illustrative starting point, not measured values.

## Related

- [[concepts/agent-autonomy]]
- [[concepts/approval-policy]]
- [[concepts/loop-stop-conditions]]
- [[concepts/least-privilege-credentials]]
- [[concepts/executable-controls]]
- [[concepts/durable-run-state]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
