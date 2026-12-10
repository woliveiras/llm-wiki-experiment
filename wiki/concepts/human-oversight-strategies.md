The ways a workflow brings a person into an agent's actions: approving every action, escalating only risky ones, or approving a plan before execution.

## Definition

- **Approval for every action:** the agent stops before each action the policy covers and waits for a decision ([[posts/human-approval-agent-workflows-evidence]]).
- **Risk-based escalation:** the agent continues within defined boundaries, and a mechanism calls a person for a higher-risk or out-of-scope action ([[posts/human-approval-agent-workflows-evidence]]).
- **Plan approval:** the person reviews the proposed sequence before the agent starts, instead of confirming each action ([[posts/human-approval-agent-workflows-evidence]]).
- **Permission policy:** a rule that allows, blocks, or asks for confirmation. The post notes that a policy alone does not explain how a system decides which actions need approval ([[posts/human-approval-agent-workflows-evidence]]).

## What the blog says

- In Chen et al., approval for every action and risk-based escalation had the same observed uncorrected-failure rate, 64.6%. The post stresses that this is one experiment, not proof of equivalence ([[sources/chen-2026-comparing-human-oversight-strategies]], [[posts/human-approval-agent-workflows-evidence]]).
- In Chen et al., conditions that involved planning showed fewer problematic actions. The approved plan also became part of the agent's instructions, so the difference cannot be attributed only to closer human oversight ([[sources/chen-2026-comparing-human-oversight-strategies]], [[posts/human-approval-agent-workflows-evidence]]).
- Chen et al. had no fully autonomous condition, so the absolute benefit of oversight over none is unknown ([[sources/chen-2026-comparing-human-oversight-strategies]], [[posts/human-approval-agent-workflows-evidence]]).
- In Yan, user-defined rules reduced approval requests from 18 to 10.9 on average, without a reliable drop in total intervention time once rule setup was counted ([[sources/yan-2026-user-authored-permission-policies]], [[posts/human-approval-agent-workflows-evidence]]).
- In Yan, 81.4% of user-defined rules chose "ask", which suggests many participants preferred to be consulted ([[sources/yan-2026-user-authored-permission-policies]], [[posts/human-approval-agent-workflows-evidence]]).
- The post frames the studies' tasks (navigation, simulated personal tasks, pull requests) as differing from software development approvals, so the results should not be assumed to transfer to coding agents ([[posts/human-approval-agent-workflows-evidence]]).
- Anthropic telemetry associates more experience using agents with more automatic approvals and more interruptions. The post says this does not show which policy yields better outcomes ([[sources/mccain-2026-measuring-agent-autonomy]], [[posts/human-approval-agent-workflows-evidence]]).
- The autonomy post advises placing approval where the approver's information can change the decision, and not on reads that are easy to verify. It gives no measured comparison for that rule, so it is a design judgment ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

> Maintainer note: The autonomy post's placement rule is not one of the studies above. The closest result is Chen et al.'s tie between approval for every action and escalation, which neither supports nor rejects that rule. See [[concepts/delegation-contract]].

## Tensions and open questions

- The post found no direct comparison of approval for every action and risk-based escalation in real software development tasks ([[posts/human-approval-agent-workflows-evidence]]).
- Whether a planning benefit observed in computer-use tasks applies to coding agents is unknown ([[posts/human-approval-agent-workflows-evidence]]).

> Maintainer note: Chen's planning result and Yan's "ask" preference point in different directions about how much people want to be consulted. The post does not reconcile them; they come from different designs and populations.

## Related

- [[concepts/risk-based-escalation]]
- [[concepts/approval-evidence]]
- [[concepts/review-habituation]]
- [[concepts/developer-intervention-points]]
- [[posts/human-approval-agent-workflows-evidence]]
- [[concepts/agent-autonomy]]
- [[concepts/delegation-contract]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
