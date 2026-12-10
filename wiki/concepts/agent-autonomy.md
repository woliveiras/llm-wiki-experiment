Agent autonomy is how much of a task an LLM agent can decide and carry out without another human decision, specified for a task, a set of actions, and an operating environment.

## Definition

- **Autonomy:** the decisions the system may make under its authority, and the points where a person must intervene ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- **Capability:** what the system does reliably under stated conditions ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- **Authority:** what the application and its credentials permit the system to do ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- The six decisions to settle per task: initiation, information acquisition, interpretation and planning, action, time and resources, and completion and escalation ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

## What the blog says

- A model upgrade changes capability. A broader credential changes authority. A changed confirmation point changes autonomy. Each change needs a different evaluation ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- A tool-using agent chooses its next step from the goal and observations. A workflow can use the same model and tools with a path fixed in code, and the two can be combined in one system ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Autonomy applies per operation and cumulatively. A per-order cap does not limit the total effect of many small actions across orders, so the post also sets a volume limit for the task ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- A second agent that the first one delegates to needs the same scope limits, identity checks, and binding to the original customer and order ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Before widening action scope, the post asks how many records one error can affect, how fast an error is detected, what reversal costs, and whether the customer can intervene ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Parasuraman et al. describe a related idea for automation in 2000: the degree of automation can differ at each stage of information acquisition, analysis, decision selection, and action implementation ([[sources/parasuraman-2000-types-and-levels-automation]], [[posts/how-much-autonomy-should-an-ai-agent-have]]).

## Tensions and open questions

- The six-decision breakdown is the post's own framework. It adds initiation and ending to Parasuraman's stages. The post does not show that the breakdown captures the decisions that matter most in other domains ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- The post asks for evaluation of capability on each decision but gives no reliability threshold for granting autonomy ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

> Maintainer note: "Authority" has a second meaning in this wiki. In [[concepts/execution-authority-accountability]], authority means who may decide or interrupt a workflow. Here it means what the system is permitted to do. Label the sense when citing either page.

> Maintainer note: The post's "autonomy" is the decision-level view. [[concepts/approval-policy]] and [[concepts/permission-profile]] answer narrower questions about a single process and approval. The post does not link these.

## Related

- [[concepts/delegation-contract]]
- [[concepts/verified-outcome-measurement]]
- [[concepts/human-oversight-strategies]]
- [[concepts/least-privilege-boundary]]
- [[concepts/execution-authority-accountability]]
- [[sources/parasuraman-2000-types-and-levels-automation]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
