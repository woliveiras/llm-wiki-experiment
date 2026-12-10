A delegation contract is the written set of scope, allowed actions, approval, evidence, limits, and stop conditions that the application enforces before an agent receives tools.

## Definition

The post's contract turns the team's choices about scope and oversight into rules the application can enforce. It has an owner who updates it when business rules change. ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## What the blog says

- The contract is written before the agent is given tools. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- The order-support example lists six items: scope (one order for the authenticated customer), allowed actions (read the order and tracking, prepare a refund proposal), approval (a reviewer with refund authority approves the exact order, amount, and currency), evidence (a carrier event and a payment record), limits, and stop conditions. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- Business limits and execution budgets are kept apart. A call cap bounds API usage, a time cap bounds active processing, and the refund policy still enforces who may move money and how much. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- The approval deadline is tracked separately from the run budget. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- Authorization is enforced in the service that reads the record or commits the action, using the authenticated identity and the actual resource. An order ID supplied in conversation carries no authority by itself. ([[posts/how-much-autonomy-should-an-ai-agent-have]], [[concepts/ambient-authority]])
- The approval must describe the effect, such as a refund of a stated amount to the original payment method, so the approver can compare it with the evidence. ([[posts/how-much-autonomy-should-an-ai-agent-have]], [[concepts/human-authorization-gate]])
- The approval point depends on who has information that could change the decision. An eligible standard refund can follow a clear rule, while a disputed delivery may need reconciliation by a person. ([[posts/how-much-autonomy-should-an-ai-agent-have]], [[concepts/risk-based-escalation]])
- Routing every tool call to the same reviewer makes the reviewer approve reads whose result is easy to verify. The post says to measure review time alongside the mistakes review catches. ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## Tensions and open questions

> Maintainer note: The example's numbers (six calls, 30 seconds, and the approval window) are described as "one starting point." The post gives no basis for them.

> Maintainer note: The post does not describe how the contract is versioned or approved, beyond naming an owner. Not determined.

> Maintainer note: The evidence rule ties the delivery explanation to a carrier event and the refund status to a payment record. That is the same idea as checking an outcome against the system of record, covered in [[concepts/independent-oracle]]. The post makes the link only through its τ-bench reference.

## Related

- [[concepts/agent-autonomy]]
- [[concepts/fixed-workflow-baseline]]
- [[concepts/unknown-outcome-reconciliation]]
- [[concepts/human-authorization-gate]]
- [[concepts/risk-based-escalation]]
- [[concepts/stop-conditions]]
- [[concepts/ambient-authority]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
