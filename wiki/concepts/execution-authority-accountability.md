Execution, authority, and accountability are three separate things that the post says get mixed together when people discuss responsibility for agent work.

## Definition

- Execution: who performs the task.
- Authority: who can decide, approve, interrupt, or change the boundaries.
- Accountability: who explains the decisions and answers for their consequences within the organization. ([[posts/human-approval-agent-workflows-evidence]])

## What the blog says

- An agent can implement a fix while the team sets the conditions for releasing it. ([[posts/human-approval-agent-workflows-evidence]])
- A person can approve a change without the authority to narrow its scope or delay delivery. ([[posts/human-approval-agent-workflows-evidence]])
- Two workflows can both include human approval and still give the person different information and different power to affect the outcome. ([[posts/human-approval-agent-workflows-evidence]])
- Assigning responsibility without considering what the person knows, how much time they have, or which decisions they can change leaves out part of the problem. ([[posts/human-approval-agent-workflows-evidence]])
- Keeping or removing a human step should depend on the expected outcome, how the team will check that the step helps, and what happens when it fails. ([[posts/human-approval-agent-workflows-evidence]])
- The agent-autonomy post places authority in the service that owns the resource. It checks the authenticated identity and the actual record there, and binds an approval to the exact proposal. ([[posts/how-much-autonomy-should-an-ai-agent-have]], [[concepts/delegation-contract]])
- In the software-factory tutorial, the agent performs the work, the maintainer who applies the labels and merges holds the decisions, and the maintainer answers for the merge. The post says GitHub records the issue, branch, commits, checks, and pull request as one chain. ([[posts/software-factory-with-github-actions]])

## Tensions and open questions

> Maintainer note: This three-way split is the post's framing. It is not a result of the studies the post cites, and the post does not test it.

> Maintainer note: [[concepts/maker-checker-verifier]] defines roles by activity (make, judge, check), while this split is about authority and accountability. The two can be combined, but the post does not combine them.

> Maintainer note: Applying the three-way split to the factory tutorial is this wiki's synthesis. The post says only that the maintainer remains accountable for the merge. See [[posts/software-factory-with-github-actions]].

## Related

- [[concepts/maker-checker-verifier]]
- [[concepts/human-authorization-gate]]
- [[concepts/risk-based-escalation]]
- [[posts/human-approval-agent-workflows-evidence]]
- [[posts/software-factory-with-github-actions]]
- [[concepts/agent-autonomy]]
