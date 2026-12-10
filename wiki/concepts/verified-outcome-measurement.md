Verified outcome measurement grades delegated agent work by checking its final state against the system of record and its authorization path, counted over all in-scope requests.

## Definition

- **Unit of evaluation:** one in-scope user goal that ends in independently verified success, a correct handoff, or a failure ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- **Denominator:** all in-scope requests, including the hard cases the agent declined or handed off. Counting only attempted cases makes declining look like success ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- **Traces:** the decisions, tool calls, approvals, and handoffs that produced the outcome, used to diagnose it ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

## What the blog says

- Verify the result against the system of record, not the agent's report ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Grade the outcome and the authorization path together. The post cites tau-bench for a case where a final state looks correct although a required confirmation was skipped ([[sources/yao-2025-tau-bench]], [[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Five measures: verified completion without human intervention; all verified resolutions, with human help counted separately from correct handoffs; unsafe attempts counted apart from unauthorized effects; review load and completion time at the median and the 95th percentile, with approval wait broken out; and cost per verified resolution, with failed cases in the numerator ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Compare a fixed workflow, a bounded agent, and a human-assisted option on the same tasks and initial states. Include ambiguity, policy boundaries, dependency failures, and cases where a handoff is correct. Repeat trials when behavior varies, and record the model, policy, tool versions, and success criteria ([[posts/how-much-autonomy-should-an-ai-agent-have]], [[sources/anthropic-demystifying-evals-2026]]).
- A hypothetical 100-request run with USD 240 of cost gives 62% verified completion without intervention, 80% overall verified resolution, and USD 3 per verified resolution. The post says to report the counts and task mix with the percentages ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- A pilot with zero observed policy violations is evidence about the cases it tested, not proof that the risk is zero ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

## Tensions and open questions

- The post gives no thresholds for an acceptable rate of unsafe attempts, and no method for sizing the test set ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- The post's cost measure depends on the hourly rate for human review. The same rate caveat applies here as in [[concepts/cost-per-accepted-task]] ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

> Maintainer note: The tau-bench description is the post's account. I did not verify it against the paper, because web access was not permitted in this operation.

## Related

- [[concepts/cost-per-accepted-task]]
- [[concepts/approval-evidence]]
- [[concepts/delegation-contract]]
- [[concepts/agent-autonomy]]
- [[sources/yao-2025-tau-bench]]
- [[sources/anthropic-demystifying-evals-2026]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
