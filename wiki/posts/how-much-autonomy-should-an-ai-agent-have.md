Blog post (2026-12-10) that defines an LLM agent's autonomy by decision, proposes a delegation contract enforced by the application, and argues for comparing a bounded agent with a fixed workflow on verified outcomes before widening its scope.

## Claim

Autonomy is a set of decisions an agent may make within authority that the application enforces, not a single permission ([[posts/how-much-autonomy-should-an-ai-agent-have]]). Write the limits as a delegation contract before giving the agent tools, enforce authorization in the service that owns the data or action, and verify results against that service's state ([[posts/how-much-autonomy-should-an-ai-agent-have]]). Start from a fixed workflow and widen the agent's scope only when verified outcomes and costs justify the added risk ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

## Key points

- The post separates capability (what the system can do reliably), authority (what the application and its credentials permit), and autonomy (which decisions it may make without a person) ([[posts/how-much-autonomy-should-an-ai-agent-have]]). See [[concepts/agent-autonomy]].
- It breaks autonomy into six decisions: initiation, information acquisition, interpretation and planning, action, time and resources, and completion and escalation ([[posts/how-much-autonomy-should-an-ai-agent-have]]). The post adapts Parasuraman et al.'s 2000 stages and adds initiation and ending ([[sources/parasuraman-2000-types-and-levels-automation]], [[posts/how-much-autonomy-should-an-ai-agent-have]]).
- A delegation contract covers scope, allowed actions, approval, evidence, limits, and stop conditions ([[posts/how-much-autonomy-should-an-ai-agent-have]]). See [[concepts/delegation-contract]].
- Business limits (who may move money, how much) are kept separate from execution budgets (tool calls, active processing time) ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- An approval should name the exact effect, and the runtime checks it again against current permissions and payment state when the run resumes ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- The runtime enforces budgets, checks each tool proposal against policy, persists pending approvals outside the active run, and records state so a restarted process can recover pending work ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- An unknown payment outcome is recorded as unknown and passed to reconciliation. Retries reuse the original operation's identity through the provider's idempotency mechanism ([[posts/how-much-autonomy-should-an-ai-agent-have]]). See [[concepts/idempotent-retry]].
- Evaluation covers five measures over all in-scope requests: verified completion without human intervention, all verified resolutions, unsafe attempts versus unauthorized effects, review load and completion time, and cost per verified resolution ([[posts/how-much-autonomy-should-an-ai-agent-have]]). See [[concepts/verified-outcome-measurement]].
- Rollout runs first on historical or synthetic cases, then beside the live workflow, then on a small live share, with an independent switch that disables only the new action ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

> Maintainer note: The order-support case, the USD 240 cost example, and the policy limits (six tool calls, 30 seconds, a EUR 25 refund) are hypothetical. The post presents none of them as measured results. The cost example's arithmetic is internally consistent: 62 + 18 = 80 verified resolutions, USD 240 / 80 = USD 3.

> Maintainer note: The post's autonomy taxonomy and its design rules are the author's framework. The only cited work that bears on them directly is Parasuraman et al. (2000), which the post uses for the staged view. The post does not test its approval-placement rule against data.

## Concepts and tools

- [[concepts/agent-autonomy]] (capability, authority, and autonomy by decision)
- [[concepts/delegation-contract]] (the written limits and the enforcement points)
- [[concepts/verified-outcome-measurement]] (what counts as a result, and how to count it)
- [[concepts/idempotent-retry]] (retries after an unknown outcome)
- [[concepts/agent-harness]] (the runtime the post describes)
- [[concepts/human-oversight-strategies]] (approval placement)
- [[concepts/approval-evidence]] (approval bound to the exact proposal)
- [[concepts/least-privilege-boundary]] (authorization in the owning service)
- [[concepts/ambient-account-access]] (credentials that carry authority)
- [[concepts/cost-per-accepted-task]] (a related cost measure)
- [[concepts/review-habituation]] (review load on easy-to-verify reads)

The post names no specific product, so no tool page is linked.

## External sources cited

- [[sources/parasuraman-2000-types-and-levels-automation]] (stages of automation)
- [[sources/anthropic-building-effective-agents]] (workflow and agent distinction; inferred mapping)
- [[sources/owasp-llm06-excessive-agency]] (authority beyond task scope; inferred mapping)
- [[sources/featonby-2021-idempotent-apis]] (retries with idempotent APIs; inferred mapping)
- [[sources/anthropic-demystifying-evals-2026]] (evaluation design; inferred mapping)
- [[sources/yao-2025-tau-bench]] (grading the outcome and the authorization path)

> Maintainer note: None of the six references is linked in the body. Each mapping above is my inference from topic, except the tau-bench sentence, which names the benchmark. I did not fetch any of them, because web access was not permitted in this operation.

## Related posts

- [[posts/human-approval-agent-workflows-evidence]]. Both posts ask what an approval shows and where it sits in a workflow. The approval post reviews studies. This post gives design rules without new data. (Maintainer note: my synthesis.)
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]. Both posts count human review and failed attempts in cost. They define success differently: accepted tasks in the cost post, independently verified resolutions here. (Maintainer note: my synthesis. Figures from the two posts are not comparable.)
- [[posts/running-a-bot-without-access-to-personal-files]]. Both posts tie what an agent can do to the accounts and credentials it holds, and both route outbound actions through approval. (Maintainer note: my synthesis.)
- [[posts/how-codex-sandboxes-local-commands]]. Both posts separate what a process is permitted to do from what it can do after approval. This post's "authority" is a different term from the Codex post's. (Maintainer note: my synthesis.)
