Intervention points are the moments in an agent workflow where a developer's decision can change the outcome, from before implementation to after release.

## Definition

Building on Park et al.'s description of the work around delegation (planning, monitoring, reviewing, manual correction, updating agent resources), the post maps developer decisions to five workflow points. ([[posts/human-approval-agent-workflows-evidence]])

## What the blog says

- Before implementation: the problem, success criteria, and limits of autonomy. ([[posts/human-approval-agent-workflows-evidence]])
- During the work: the plan, architecture, scope changes, and hard-to-reverse decisions. ([[posts/human-approval-agent-workflows-evidence]])
- Before integration: the code, tests, evidence of correctness, and remaining risks. ([[posts/human-approval-agent-workflows-evidence]])
- Before release: release conditions, gradual rollout scope, rollback, and failure detection. ([[posts/human-approval-agent-workflows-evidence]])
- After release: actual behavior, incidents, and whether agent autonomy needs adjusting. ([[posts/human-approval-agent-workflows-evidence]])
- Reading the code is "only one way" to investigate risk; in the double-charge example, a conversation before implementation and a rollout decision before release may matter more. ([[posts/human-approval-agent-workflows-evidence]])
- Start with the decision: "Check whether two simultaneous requests can still produce two charges" is better than "Review this change"; then choose the evidence (a concurrent test, code inspection, observation). ([[posts/human-approval-agent-workflows-evidence]])
- Earlier decisions may already be covered by tests, permissions, or team practice; reopening them every run adds work. The harder question is whether they still hold (task changed, new access, new risk). ([[posts/human-approval-agent-workflows-evidence]])
- Proposed interrupt criteria: scope change, data outside the task, a request for more permission, or inability to verify an important condition. The author presents these for teams to evaluate, not as a demonstrated checklist. ([[posts/human-approval-agent-workflows-evidence]])

## Tensions and open questions

> Maintainer note: the five-point table is the author's mapping; Park et al. supply the activities, not the table.

> Maintainer note: the interrupt criteria overlap the pause triggers in [[concepts/loop-stop-conditions]] (credentials outside the sandbox, out-of-scope contract changes). The "before release" point matches [[concepts/progressive-rollout]].

## Related

- [[concepts/human-oversight-strategies]]
- [[concepts/execution-authority-accountability]]
- [[concepts/loop-stop-conditions]]
- [[concepts/progressive-rollout]]
- [[concepts/proportional-verification]]
- [[sources/park-work-behind-delegation]]
- [[posts/human-approval-agent-workflows-evidence]]
