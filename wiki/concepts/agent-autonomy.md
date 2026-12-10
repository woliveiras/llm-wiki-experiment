Agent autonomy is how much of a task an LLM agent can decide and carry out without another human decision, specified per decision rather than as one switch.

## Definition

"Autonomy is how much of a task the system can decide and carry out without another human decision", specified for a task, a set of actions, and an operating environment. It is distinct from capability (what the system can do reliably under stated conditions) and authority (what the application and its credentials permit). Autonomy is which decisions it may make under that authority and when a person must intervene. ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## What the blog says

- A model upgrade changes capability, a broader credential changes authority, and a changed confirmation point changes autonomy; each needs its own evaluation. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- A scheduled refund job running in code has automation and operational authority but a predetermined path; a model-directed investigator has discretion over steps and narrower external authority. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- Following Parasuraman, Sheridan, and Wickens (2000), who let automation vary by stage (acquisition, analysis, decision selection, action implementation), the post lists six decisions to settle: initiation, information acquisition, interpretation and planning, action, time and resources, completion and escalation. See [[sources/parasuraman-types-levels-automation]]. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- Limits are set per operation, with a task-level volume limit for cumulative impact. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- More autonomy helps when a task has context-dependent decisions a stable workflow handles badly; when sequence and rules are stable, a fixed workflow is the better baseline. See [[concepts/agentic-workflow]]. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- Evidence for one scope does not transfer: confidence on read-only investigations supports broader investigations, but automatic refunds need their own evidence on authorization, retries, reversibility, and mistakes at scale. ([[posts/how-much-autonomy-should-an-ai-agent-have]])
- "A more capable model is a reason to test broader autonomy, not to grant it by default." ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## Tensions and open questions

> Maintainer note: [[sources/anthropic-measuring-agent-autonomy]], cited by [[posts/human-approval-agent-workflows-evidence]], measures autonomy from telemetry (auto-approvals, interruptions). This post defines it as a design choice per decision. The two uses are compatible but not the same measure.

> Maintainer note: this post's "authority" (what credentials permit) matches [[posts/coding-agent-execution-boundaries]], not the decision-rights sense in [[concepts/execution-authority-accountability]].

## Related

- [[concepts/delegation-contract]]
- [[concepts/approval-policy]]
- [[concepts/human-oversight-strategies]]
- [[concepts/least-privilege-credentials]]
- [[concepts/execution-authority-accountability]]
- [[concepts/agentic-workflow]]
- [[concepts/progressive-rollout]]
- [[sources/parasuraman-types-levels-automation]]
- [[sources/owasp-llm06-excessive-agency]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
