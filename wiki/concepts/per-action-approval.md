Oversight mode where the agent stops for a human decision before every action covered by the policy.

## Definition

With approval for every action, the agent waits for a person's decision before each action the policy covers ([[posts/human-approval-agent-workflows-evidence]]).

## What the blog says

- In Chen et al., per-action approval and risk-based escalation had the same observed uncorrected-failure rate, 64.6%; the post stresses this is one experiment, not proof of equivalence ([[posts/human-approval-agent-workflows-evidence]]).
- In Yan's study, per-action approval blocked more out-of-scope actions than user-authored rules (difference 20.1 percentage points, 95% CI −32.1 to −8.1) ([[posts/human-approval-agent-workflows-evidence]]).
- The post warns against judging any strategy by how often it calls in a person ([[posts/human-approval-agent-workflows-evidence]]).
- For sending data, an approval should show the recipient and attachment, not merely ask to approve the overall task ([[posts/running-a-bot-without-access-to-personal-files]]).
- Routing every tool call to one reviewer spends their time approving reads that are easy to verify; place approval where someone has information that could change the decision ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- An approval should bind to the exact proposal (order, amount, currency) and be rechecked against current permissions and state on resume ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

## Tensions and open questions

- The two studies point in somewhat different directions: no failure-rate advantage over escalation in Chen et al., but more blocking than user-written rules in Yan ([[posts/human-approval-agent-workflows-evidence]]).
- No direct comparison in real software development tasks was found by the author ([[posts/human-approval-agent-workflows-evidence]]).

> Maintainer note: The Chen and Yan results compare per-action approval against different alternatives (escalation vs. user-authored rules) with different populations and tasks, so they do not contradict each other; they should not be merged into one verdict.

## Related

- [[concepts/risk-based-escalation]]
- [[concepts/permission-policy]]
- [[concepts/approval-policy]]
- [[concepts/review-habituation]]
- [[concepts/human-oversight-of-agents]]
- [[sources/chen-2026-comparing-human-oversight-strategies]]
- [[sources/yan-2026-user-authored-permission-policies]]
- [[posts/human-approval-agent-workflows-evidence]]
- [[concepts/prompt-injection]]
- [[concepts/delegation-contract]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
