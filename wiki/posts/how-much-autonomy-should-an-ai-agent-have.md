A post that defines AI agent autonomy decision by decision, and argues for a written delegation contract, approvals bound to exact proposals, a fixed-workflow baseline, and verified-outcome metrics before any broader delegation.

## Claim

Autonomy is how much of a task an agent system can decide and carry out without another human decision. It should be specified per decision, action set, and operating environment, and kept separate from capability (what the system can do reliably) and authority (what the application and its credentials permit). Limits belong in the application and in the service that owns the data or performs the action, and broader autonomy is justified only when verified outcomes against a fixed-workflow baseline improve. ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## Key points

- The post's support-agent example separates freedom to investigate from authority to act: the agent may check a carrier scan, but "does not, by itself, authorize a payment." ([[posts/how-much-autonomy-should-an-ai-agent-have]], [[concepts/agent-autonomy]])
- Capability, authority, and autonomy need different evaluations. A model upgrade changes capability, a broader credential changes authority, and a moved confirmation point changes autonomy. ([[posts/how-much-autonomy-should-an-ai-agent-have]], [[concepts/agent-autonomy]])
- The decision table covers initiation, information acquisition, interpretation and planning, action, time and resources, and completion and escalation. The post links these to Parasuraman, Sheridan, and Wickens (2000), whose stages it applies and extends. ([[posts/how-much-autonomy-should-an-ai-agent-have]], [[sources/parasuraman-sheridan-wickens-2000]])
- Limits apply per operation and also cumulatively. A per-order cap does not control many small actions across orders, so the post adds a task-level volume limit. ([[posts/how-much-autonomy-should-an-ai-agent-have]], [[concepts/agent-autonomy]])
- A second agent does not widen scope. Its assignment is scoped, the service checks its identity and authorization, and the task stays bound to the original customer and order. ([[posts/how-much-autonomy-should-an-ai-agent-have]], [[concepts/subagents]])
- The delegation contract is written before tools are given. Its example covers scope, allowed actions, approval, evidence, limits, and stop conditions. ([[posts/how-much-autonomy-should-an-ai-agent-have]], [[concepts/delegation-contract]])
- Business limits and execution budgets are separate. Six tool calls bound API usage, 30 seconds caps active processing, and a refund policy still enforces who may move money and how much. ([[posts/how-much-autonomy-should-an-ai-agent-have]], [[concepts/delegation-contract]])
- Authorization belongs in the service that reads the record or commits the action. An order ID typed into the conversation carries no authority on its own. ([[posts/how-much-autonomy-should-an-ai-agent-have]], [[concepts/ambient-authority]])
- An approval should name the effect, for example a refund of a stated amount to the original payment method for one order. The approval is bound to that proposal and checked again against current permissions and payment state when the run resumes. ([[posts/how-much-autonomy-should-an-ai-agent-have]], [[concepts/human-authorization-gate]])
- The approval point should follow who holds information that could change the decision. A standard eligible refund can run on a clear rule, while a disputed delivery may need a person. Approving reads whose outcome is easy to verify wastes reviewer time. ([[posts/how-much-autonomy-should-an-ai-agent-have]], [[concepts/risk-based-escalation]])
- The runtime (the application around the model) checks limits before each model call, verifies completion against evidence, and applies policy to each tool proposal. It persists pending approvals outside the active run. ([[posts/how-much-autonomy-should-an-ai-agent-have]], [[concepts/agentic-loop]])
- A timed-out refund is recorded as unknown and handed to payment reconciliation. A retry reuses the original operation's identity through the provider's idempotency mechanism. ([[posts/how-much-autonomy-should-an-ai-agent-have]], [[concepts/unknown-outcome-reconciliation]])
- Budget exhaustion should keep the last verified facts and the open question, so a handoff distinguishes the states of the case. Stopping a run, revoking a permission, and reversing an effect are three different operations. ([[posts/how-much-autonomy-should-an-ai-agent-have]], [[concepts/unknown-outcome-reconciliation]])
- Start from a fixed workflow and find the cases it handles badly, such as a cancelled label or a split shipment. Compare both systems on the same cases, and keep the extra discretion only if verified outcomes improve. ([[posts/how-much-autonomy-should-an-ai-agent-have]], [[concepts/fixed-workflow-baseline]])
- Before widening action scope, ask how many records an error can affect, how fast it is detected, what reversal costs, and whether the customer can intervene. Roll out through historical or synthetic cases, shadow runs, and a small live share, with an independent switch that disables the new action. ([[posts/how-much-autonomy-should-an-ai-agent-have]], [[concepts/agent-autonomy]])
- The unit of measurement is one in-scope goal that ends in verified success, a correct handoff, or failure. Grade the outcome against the system of record and the authorization path, because a final state can look right after a skipped confirmation. ([[posts/how-much-autonomy-should-an-ai-agent-have]], [[sources/yao-tau-bench-2025]], [[concepts/independent-oracle]])
- The denominator is all in-scope requests, not only attempted ones. The post's five measures are verified completion without human help, all verified resolutions, unsafe attempts and unauthorized effects counted separately, review load and completion time at median and 95th percentile, and cost per verified resolution. ([[posts/how-much-autonomy-should-an-ai-agent-have]], [[concepts/cost-per-accepted-task]])
- In the post's worked example, 100 requests cost USD 240, 62 were resolved correctly without help, 18 with help, and 20 were not verified. That gives 62% and 80% verified resolution and USD 3 per verified resolution, which the post presents as a hypothetical. ([[posts/how-much-autonomy-should-an-ai-agent-have]], [[concepts/cost-per-accepted-task]])
- A pilot with zero observed policy violations is evidence about the cases it tested, not proof that risk is zero. ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## Concepts and tools

- [[concepts/agent-autonomy]]
- [[concepts/delegation-contract]]
- [[concepts/fixed-workflow-baseline]]
- [[concepts/unknown-outcome-reconciliation]]
- [[concepts/human-authorization-gate]]
- [[concepts/risk-based-escalation]]
- [[concepts/execution-authority-accountability]]
- [[concepts/ambient-authority]]
- [[concepts/stop-conditions]]
- [[concepts/idempotent-task-creation]]
- [[concepts/independent-oracle]]
- [[concepts/cost-per-accepted-task]]
- [[concepts/agentic-loop]]
- [[concepts/harness-engineering]]
- [[concepts/subagents]]
- [[concepts/trajectory-telemetry]]

## External sources cited

Papers and standards:
- [[sources/parasuraman-sheridan-wickens-2000]]
- [[sources/yao-tau-bench-2025]]
- [[sources/owasp-llm06-excessive-agency]]

Industry and engineering:
- [[sources/anthropic-building-effective-agents]]
- [[sources/anthropic-demystifying-evals-for-agents]]
- [[sources/featonby-making-retries-safe-idempotent-apis]]

## Related posts

- [[posts/human-approval-agent-workflows-evidence]]. Reviews studies on approval and escalation and finds no general recommendation. This post gives a per-decision framework for the same question.
- [[posts/how-to-build-a-reliable-coding-agent-harness]]. Argues for executable, independent checks over instructions and approvals, the same stance this post takes toward authorization in the service.
- [[posts/automating-weekly-sentry-triage-github-actions-copilot]]. Uses a start gate and fixed selection rules before any agent runs, an example of a narrow initial delegation.
- [[posts/software-factory-with-github-actions]]. Keeps the merge with a maintainer and stops repair after one attempt, a concrete case of bounded completion.
- [[posts/running-a-bot-without-access-to-personal-files]]. Covers outbound actions and credential scope, the authority side of the same boundary.
- [[posts/coding-agent-execution-boundaries]]. Separates credentials, approvals, and isolation, which matches this post's split between authority and autonomy.
- [[posts/hype-check-on-loop-engineering]]. Gives stop conditions and budgets for loops, which this post applies to business authority.
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]. Counts failed attempts and review time in cost per accepted task, the same denominator rule.

> Maintainer note: The post's numeric limits (six tool calls, 30 seconds, the "one starting point" contract) are illustrative. The post gives no basis for them. The hype-check post's sample contract uses different numbers, and neither is validated.

> Maintainer note: The post's decision list is its own framing of Parasuraman, Sheridan, and Wickens as the post describes it. The 2000 paper was not checked here. The wiki's execution, authority, and accountability split in [[concepts/execution-authority-accountability]] is a different triad.

> Maintainer note: The post recommends approving money movements per action, and does not decide between this and a start gate. Its advice to avoid approving easy reads is a synthesis-level point close to [[concepts/habituation-in-review]]; the post does not cite that study.

> Maintainer note: The body contains no inline links to the References list. Anthropic's two articles, Featonby, and the OWASP entry are recorded only as listed in References. The post names Parasuraman et al. and τ-bench in the text.

> Maintainer note: The τ-bench point (a final state can look correct after a skipped confirmation) is the post's reading. The benchmark was not checked here.

> Maintainer note: Frontmatter pubDate is 2026-12-10, published true. Not changed.
