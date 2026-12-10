Human oversight strategies are the ways a person is brought into an agent's work: approval for every action, risk-based escalation, plan approval, or user-authored rules.

## Definition

With approval for every action, the agent waits for a decision before every action the policy covers. With risk-based escalation, the agent continues within defined boundaries and a mechanism must call in a person for higher-risk or out-of-scope actions. With plan approval, the person reviews the proposed sequence before the agent starts. ([[posts/human-approval-agent-workflows-evidence]])

## What the blog says

- The escalation mechanism is a key part of the workflow: if it misses an action, no one is asked; if it flags almost everything, the person is interrupted constantly. ([[posts/human-approval-agent-workflows-evidence]])
- Escalation is not the same as a permission policy. A policy can allow, block, or ask, but that alone does not explain how the system decides which actions require approval. See [[concepts/approval-policy]]. ([[posts/human-approval-agent-workflows-evidence]])
- In Chen et al.'s computer-use experiment, per-action approval and risk-based escalation had the same uncorrected-failure rate (64.6%). Plan conditions had fewer problematic actions, but the plan also became agent instructions, so the difference cannot be attributed only to closer oversight. ([[posts/human-approval-agent-workflows-evidence]])
- In Yan's study, user-authored rules cut approval requests (18 to 10.9) but not reliably total intervention time, and blocked fewer out-of-scope actions than per-action approval. The automated routing there was preconfigured and escalated all seven out-of-scope actions; it was not a real-time detector. ([[posts/human-approval-agent-workflows-evidence]])
- The author found no evidence that risk-based escalation solves the problem: its value depends on what identifies an exception. ([[posts/human-approval-agent-workflows-evidence]])
- OpenAI's auto-review evaluation tests one model that decides when to escalate, in tests the company chose; it does not measure delivered software quality. ([[posts/human-approval-agent-workflows-evidence]])
- "The number of requests shows how many times the system asks", not whether the person can find a problem or change the outcome. ([[posts/human-approval-agent-workflows-evidence]])
- The autonomy post treats when to pause for confirmation as the autonomy setting itself, placed per decision rather than per tool call, and says to measure reviewer time against the mistakes review catches. See [[concepts/agent-autonomy]]. ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## Tensions and open questions

- No cited study directly compares per-action approval and risk-based escalation on real software development tasks. ([[posts/human-approval-agent-workflows-evidence]])
- Chen et al. had no fully autonomous condition, so the absolute benefit of oversight is unknown. ([[posts/human-approval-agent-workflows-evidence]])

> Maintainer note: [[concepts/proportional-verification]] (harness post) and [[concepts/loop-stop-conditions]] (hype check) both propose risk-triggered human review or pauses as engineering mechanisms. This post is the first to look for evidence that such escalation works, and finds none either way for software tasks. The posts do not contradict each other, since the harness post also says its risk taxonomy is untested.

> Maintainer note: the Sentry triage post's task-level approval before delegation resembles plan approval, but the evidence post does not discuss it.

## Related

- [[concepts/approval-policy]]
- [[concepts/approval-habituation]]
- [[concepts/intervention-points]]
- [[concepts/proportional-verification]]
- [[concepts/loop-stop-conditions]]
- [[sources/chen-human-oversight-computer-use-agents]]
- [[sources/yan-user-authored-permission-policies]]
- [[sources/openai-auto-review-agent-actions]]
- [[sources/anthropic-measuring-agent-autonomy]]
- [[posts/human-approval-agent-workflows-evidence]]
- [[concepts/agent-autonomy]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
