Cost per accepted task is total cost, including failed attempts and human review, divided by the number of tasks that are accepted and remain maintainable.

## Definition

The post's formula: C_a = (S + U + I + rH) / A. S is the subscription cost allocated to the period, U is extra usage such as API calls or overages, I is infrastructure, r is the hourly cost of human work, H is human time spent interacting, reviewing, reworking, and validating, and A is the number of accepted tasks. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])

## What the blog says

- Failed attempts count in the cost, not only in the denominator. If ten tasks start and seven are accepted, the divisor is seven, but all ten attempts consumed money and attention. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Review time is real work even when it overlaps with an agent's waiting. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Retries use inference and context, not only calendar time. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- A fast result can help a deadline without saving billable hours. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- A patch that passes today can create later maintenance work, so accepted should include maintainability. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Upgrading from US$ 20 to US$ 100 per month adds US$ 80. At US$ 50 per hour, the upgrade must save at least 96 minutes of human work per month to break even on labor alone. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- In the post's hypothetical scenario, the cost per accepted task is US$ 25.39 for a basic plan, US$ 22.50 for a premium plan, and US$ 28.67 for an API route. The post labels the inputs illustrative. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- The post says the lowest monthly price is rarely the lowest cost per accepted task. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- The delegation post uses the same rule for autonomy: cost is divided by verified resolutions across all in-scope requests, failed cases stay in the numerator, and human-assisted resolutions are counted apart from unaided ones. Its hypothetical example is USD 240 over 80 verified resolutions, or USD 3 each. ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## Tensions and open questions

> Maintainer note: The basic and premium figures in the post reproduce with US$ 10 per month of infrastructure, as the chart note states. The API figure does not reproduce from the stated inputs (US$ 28.28 without infrastructure, US$ 28.59 with it). The post gives no API usage cost. Not reconciled.

> Maintainer note: The formula uses H as total human time, but the scenario gives minutes per attempt. The wiki reads the scenario as applying that figure to all 40 attempts. The post does not say this.

> Maintainer note: The post gives no method for choosing r. It warns that a small team should not use a senior engineer's rate for work that is only done after a deadline. The post's example uses US$ 50 per hour without justification.

> Maintainer note: The post does not define "maintainable" beyond a check after a later change. The measurement is left to the pilot.

## Related

- [[concepts/run-variance]]. Cost spread across repeated runs of the same task.
- [[concepts/capacity-pool-economics]]. The same break-even logic for per-seat subscriptions versus shared capacity.
- [[concepts/independent-oracle]]. Acceptance checks that the implementation agent does not control.
- [[concepts/model-harness-plan-separation]]. Which layer a cost comparison is measuring.
- [[posts/human-approval-agent-workflows-evidence]]. Measures oversight and review cost in agent workflows.
- [[posts/how-much-autonomy-should-an-ai-agent-have]]. Uses the same denominator rule and adds a verified-completion measure for delegated work.
