A delegation contract is a written set of scope, allowed actions, approval rules, evidence requirements, limits, and stop conditions that the application enforces for an agent's run.

## Definition

- **Scope:** the goal, the resources, and the identity the run may act for ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- **Allowed actions and approval:** which operations the run may perform directly, and which need a named approver ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- **Evidence and limits:** what must be verified before a result is reported, and the budgets for tool calls, active processing time, and approval deadlines ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- **Stop conditions:** finish with verified evidence, wait for a specific fact or approval, or close the run with a reason when a budget expires or an action falls outside scope ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

## What the blog says

- Write the contract before giving the agent tools, and assign an owner who can update it when business rules change ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Keep business limits separate from execution budgets. The example allows six tool calls, including retries, and 30 seconds of active processing, with the approval deadline tracked separately ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Enforce authorization in the service that reads the record or commits the action. The check uses the authenticated identity and the actual resource. An order ID supplied in the conversation carries no authority by itself ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- An approval names the effect, such as a refund of a given amount to a given payment method for a given order. It is bound to that proposal and checked again on resume ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Choose the approval point by who holds information that could change the decision. The post says that sending every tool call to one reviewer makes the reviewer approve reads that are easy to verify ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- A standard eligible refund can run on a clear rule against known records. A disputed delivery may need a person to reconcile carrier and customer evidence ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

## Tensions and open questions

- The example limits (six calls, 30 seconds, the EUR 25 refund) are illustrative. The post gives no basis for those numbers ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- The post does not say how to decide which actions may be automatic, beyond the refund example ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- The post says the reviewer's time on easy reads should be measured against the errors the review catches. It does not give a method for that comparison ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

> Maintainer note: The post's approval-placement advice is a design judgment. The closest study in this wiki, Chen et al., found approval for every action and risk-based escalation had the same observed uncorrected-failure rate, 64.6%, in that experiment ([[sources/chen-2026-comparing-human-oversight-strategies]]). That result does not confirm or reject the post's placement rule. See [[concepts/human-oversight-strategies]].

## Related

- [[concepts/agent-autonomy]]
- [[concepts/approval-evidence]]
- [[concepts/least-privilege-boundary]]
- [[concepts/ambient-account-access]]
- [[concepts/idempotent-retry]]
- [[concepts/human-oversight-strategies]]
- [[concepts/verified-outcome-measurement]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
