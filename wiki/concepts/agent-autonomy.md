How much of a task an agent can decide and carry out without another human decision, set per decision rather than as one switch.

## Definition

For an LLM agent, autonomy is how much of a task the system can decide and carry out without another human decision, specified for a task, a set of actions, and an operating environment ([[posts/how-much-autonomy-should-an-ai-agent-have]]). It is separated from capability (what the system can do reliably under stated conditions) and authority (what the application and its credentials permit) ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

## What the blog says

- Choosing what to inspect next is a different decision from authorizing a change to a customer's account ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- A model upgrade changes capability, a broader credential changes authority, and changing when the application pauses changes autonomy; each needs its own evaluation ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- A scheduled job running entirely in code can have automation and operational authority without discretion over its path; a model-directed investigator has discretion over steps but narrower authority ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Autonomy is set per decision, adapting Parasuraman, Sheridan, and Wickens (2000): initiation, information acquisition, interpretation and planning, action, time and resources, completion and escalation ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Limits apply per operation and in aggregate; a per-order cap does not control many small actions across orders ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Sub-agents inherit the same boundaries: scoped assignment, service-checked identity and authorization, task bound to the original resource ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- A more capable model is a reason to test broader autonomy, not to grant it by default ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Before increasing action scope, ask how many records an error can affect, how fast it is detected, how costly it is to reverse, and whether the customer can intervene ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

## Tensions and open questions

> Maintainer note: [[concepts/execution-authority-accountability]] uses "authority" for who can decide, approve, or change boundaries — a person or team ([[posts/human-approval-agent-workflows-evidence]]). Here "authority" means what the application and credentials permit the system to do ([[posts/how-much-autonomy-should-an-ai-agent-have]]). Same word, different referent; I kept both pages and did not merge.

> Maintainer note: [[sources/anthropic-2026-measuring-agent-autonomy]] uses "autonomy" in telemetry about automatic approvals ([[posts/human-approval-agent-workflows-evidence]]). Whether its definition matches this post's is not stated in either post.

> Maintainer note: The post gives per-decision questions but no scale or levels for each one, unlike the "levels" in the Parasuraman title (my observation).

## Related

- [[concepts/delegation-contract]]
- [[concepts/fixed-workflow-baseline]]
- [[concepts/execution-authority-accountability]]
- [[concepts/task-scoped-access]]
- [[concepts/human-oversight-of-agents]]
- [[concepts/approval-policy]]
- [[concepts/permission-profile]]
- [[sources/parasuraman-2000-types-levels-human-interaction-automation]]
- [[sources/anthropic-2024-building-effective-agents]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
