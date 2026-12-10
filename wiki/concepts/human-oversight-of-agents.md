Umbrella concept for where and how a person takes part in workflows where agents implement, review, release, and monitor changes.

## Definition

The arrangements by which people check, approve, interrupt, or redirect agent work. The blog treats it as a set of decisions at different points in a workflow, not a single approval step ([[posts/human-approval-agent-workflows-evidence]]).

## What the blog says

- A finished workflow (tests, CI, agent approval) can still leave open whether the outcome is safe ([[posts/human-approval-agent-workflows-evidence]]).
- An approval button records a decision but not what was checked or what evidence supported it ([[posts/human-approval-agent-workflows-evidence]]).
- Intervention points: before implementation (problem, success criteria, autonomy limits), during the work (plan, architecture, scope, hard-to-reverse decisions), before integration (code, tests, evidence), before release (release conditions, gradual rollout, rollback, detection), after release (behavior, incidents, adjusting autonomy) ([[posts/human-approval-agent-workflows-evidence]]).
- Reading code is only one way to investigate risk; others include examining tests and deciding on a gradual rollout ([[posts/human-approval-agent-workflows-evidence]]).
- Start from the decision to be made, then ask which evidence would be convincing for that claim ([[posts/human-approval-agent-workflows-evidence]]).
- Full cost includes configuring permissions, reviewing plans, investigating failures, and recovery; fewer requests may just move effort to after release ([[posts/human-approval-agent-workflows-evidence]]).
- Suggested team measures: active work time, unnoticed errors, rework, recovery ability ([[posts/human-approval-agent-workflows-evidence]]).
- When buying a tool, review, rework, and validation time belong in the cost; the time an agent saves can move to the person reviewing it ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- A successful interaction, a completed pull request, and a change that remains safe in production are different outcomes ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- For high-risk work, prioritize permission scope and recovery requirements over monthly price ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- Autonomy can be set per decision (initiation, information acquisition, interpretation and planning, action, time and resources, completion and escalation) ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Verify results against the system of record, not the agent's report ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- A handoff should state which verified state the system reached, what evidence it has, and which decision remains open ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

## Tensions and open questions

- The post leaves open how a team discovers that its escalation mechanism misses the cases it should catch ([[posts/human-approval-agent-workflows-evidence]]).
- It also asks which earlier decisions can be reused without losing their context, and how participation keeps developers learning the system ([[posts/human-approval-agent-workflows-evidence]]).
- Neither keeping a human step by habit nor removing it because an agent can perform it is treated as sufficient reason ([[posts/human-approval-agent-workflows-evidence]]).

## Related

- [[concepts/per-action-approval]]
- [[concepts/risk-based-escalation]]
- [[concepts/plan-approval]]
- [[concepts/permission-policy]]
- [[concepts/review-habituation]]
- [[concepts/execution-authority-accountability]]
- [[sources/park-2026-work-behind-delegation]]
- [[posts/human-approval-agent-workflows-evidence]]
- [[concepts/cost-per-accepted-task]]
- [[concepts/coding-agent-pilot]]
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]
- [[concepts/agent-autonomy]]
- [[concepts/delegation-contract]]
- [[concepts/delegated-work-evaluation]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
