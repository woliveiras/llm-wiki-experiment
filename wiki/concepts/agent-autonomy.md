Agent autonomy is how much of a task an agent system can decide and carry out without another human decision, specified for a task, a set of actions, and an operating environment.

## Definition

The post's definition: autonomy is how much of a task the system can decide and carry out without another human decision. It is distinct from capability (what the system can do reliably) and authority (what the application and its credentials permit). ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## What the blog says

- A support agent may choose to check a carrier scan, but that freedom does not authorize a refund. Autonomy is specified per decision and action, not as one permission. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- Capability, authority, and autonomy need separate evaluations. A model upgrade changes capability, a broader credential changes authority, and moving a confirmation point changes autonomy. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- The post lists six decisions to settle: initiation, information acquisition, interpretation and planning, action, time and resources, and completion and escalation. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- The decision list applies stages from Parasuraman, Sheridan, and Wickens (2000), who let automation vary across information acquisition, analysis, decision selection, and action implementation. ([[posts/how-much-autonomy-should-an-ai-agent-have]], [[sources/parasuraman-sheridan-wickens-2000]])
- Limits apply per operation and to the cumulative effect. A per-order cap does not limit the total impact of many small actions, so a task-level volume limit is also needed. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- Before increasing action scope, the post asks how many records one error can affect, how quickly it would be detected, what reversal costs, and whether the customer can intervene. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- The rollout path the post describes runs from historical or synthetic cases to shadow runs, then a small live share. An independent switch should disable the new action while allowing safe work to continue. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- Confirm how that switch interacts with pending work before relying on it. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- A more capable model is a reason to test broader autonomy, not a reason to grant it by default. ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## Tensions and open questions

> Maintainer note: The post gives no measured relationship between autonomy level and outcome. Its worked example is hypothetical, and its only benchmark reference (τ-bench) is cited for grading, not for autonomy levels. See [[concepts/cost-per-accepted-task]] and [[concepts/fixed-workflow-baseline]].

> Maintainer note: "Autonomy" as the post uses it is a decision-level property, while [[concepts/execution-authority-accountability]] splits execution, authority, and accountability. Both are kept because they answer different questions. The post does not reconcile them.

> Maintainer note: The post says the same model and tools can run as a fixed workflow or an agent. Whether that split holds in practice is not tested in the post.

## Related

- [[concepts/delegation-contract]]
- [[concepts/fixed-workflow-baseline]]
- [[concepts/unknown-outcome-reconciliation]]
- [[concepts/human-authorization-gate]]
- [[concepts/risk-based-escalation]]
- [[concepts/permission-versus-sandbox]]
- [[concepts/execution-authority-accountability]]
- [[concepts/ambient-authority]]
- [[concepts/stop-conditions]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
- [[posts/human-approval-agent-workflows-evidence]]
