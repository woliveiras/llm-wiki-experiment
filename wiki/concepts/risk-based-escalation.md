An oversight mechanism in which an agent proceeds within set boundaries and a person is called only for actions identified as higher-risk or out of scope.

## Definition

- The agent continues on its own until a mechanism identifies a higher-risk or out-of-scope action, then asks a person ([[posts/human-approval-agent-workflows-evidence]]).
- The mechanism is part of the workflow itself. If it misses an action, no one is asked. If it flags almost everything, interruptions continue ([[posts/human-approval-agent-workflows-evidence]]).

## What the blog says

- Its effectiveness depends on what identifies an exception. A missed change in scope or a risky action means no escalation, and over-flagging returns the workflow to frequent interruptions ([[posts/human-approval-agent-workflows-evidence]]).
- In Chen et al., risk-based escalation had the same observed uncorrected-failure rate as approval for every action, 64.6%, in that experiment ([[sources/chen-2026-comparing-human-oversight-strategies]], [[posts/human-approval-agent-workflows-evidence]]).
- In Yan, the automated routing was configured before the sessions and escalated all seven out-of-scope actions to a person. It was not a real-time detector that could miss an out-of-scope action ([[sources/yan-2026-user-authored-permission-policies]], [[posts/human-approval-agent-workflows-evidence]]).
- OpenAI's internal evaluation of automated review examines a model that decides when to escalate. The post treats it as evidence about one control, using tests the company selected, not about delivered software quality ([[sources/trebacz-2026-auto-review-agent-actions]], [[posts/human-approval-agent-workflows-evidence]]).
- The post finds no evidence in this search that risk-based escalation solves the problem ([[posts/human-approval-agent-workflows-evidence]]).
- The autonomy post's stop conditions close a run with a stated reason when a budget expires or an action falls outside scope. It does not route those cases to a person, so they are stops rather than escalations ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

## Tensions and open questions

- How does a team discover that its escalation mechanism misses the cases it should catch? The post lists this as open ([[posts/human-approval-agent-workflows-evidence]]).
- The post calls automated routing in Yan an exception-based mechanism, but its routing was fixed before the sessions. That differs from the real-time detection that the definition above implies ([[sources/yan-2026-user-authored-permission-policies]], [[posts/human-approval-agent-workflows-evidence]]).

> Maintainer note: The post uses "exception-based oversight" for Yan's routing and "risk-based escalation" for Chen's mechanism. Those are not the same kind of trigger (preconfigured rule versus identified risk). The post does not separate them explicitly. Treat the two results as different designs.

## Related

- [[concepts/human-oversight-strategies]]
- [[concepts/automated-review]]
- [[posts/human-approval-agent-workflows-evidence]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
- [[concepts/delegation-contract]]
