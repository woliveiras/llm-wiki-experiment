An owned, enforceable policy that states an agent's scope, allowed actions, approvals, evidence, limits, and stop conditions before it gets tools.

## Definition

A delegation contract turns a team's choices about scope and oversight into rules the application can enforce, with an owner who updates it when business rules change ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

## What the blog says

- Example items for order support: scope (one order for the authenticated customer), allowed actions (read order and tracking, prepare refund proposal), approval (a reviewer with refund authority approves exact order, amount, currency), evidence (carrier event, payment record), limits (six tool calls including retries, 30 seconds of active processing, separate approval deadline), stop conditions ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Business limits (who may move money, how much) differ from execution budgets (calls, time) ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Authorization belongs in the service that reads the record or commits the action, using the authenticated identity and the actual resource; an order ID supplied in conversation carries no authority by itself ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- An approver should see the concrete effect, for example "Refund €25 to the original payment method for order 3142" ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Approval binds to that exact proposal and is rechecked against current permissions and payment state when the run resumes ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Approval belongs where someone has information that could change the decision; routing every tool call to one reviewer spends time on easily verified reads ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Measure reviewer time alongside the mistakes review actually catches ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Keep an independent switch that disables a newly granted action while safe work continues, and check how it interacts with pending work ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

> Maintainer note: The "approval shows the concrete effect" rule matches [[concepts/per-action-approval]], where an approval should show recipient and attachment ([[posts/running-a-bot-without-access-to-personal-files]]). The stop conditions resemble the unvalidated interrupt criteria in [[concepts/risk-based-escalation]] ([[posts/human-approval-agent-workflows-evidence]]). Connections are mine.

## Tensions and open questions

- The post offers the contract as "one starting point" ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

> Maintainer note: It does not report testing the contract (my observation).

## Related

- [[concepts/agent-autonomy]]
- [[concepts/per-action-approval]]
- [[concepts/risk-based-escalation]]
- [[concepts/permission-policy]]
- [[concepts/task-scoped-access]]
- [[concepts/agent-harness]]
- [[concepts/idempotent-retry]]
- [[sources/owasp-2025-llm06-excessive-agency]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
