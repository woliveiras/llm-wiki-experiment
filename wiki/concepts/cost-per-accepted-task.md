A way to compare AI coding tools by total cost, including human time, divided by the tasks that end up accepted.

## Definition

Cost per accepted task = (S + U + I + rH) / A, where S is subscription cost for the period, U extra usage (API calls, overages), I infrastructure, r the hourly cost of human work, H time spent interacting, reviewing, reworking, and validating, and A the accepted tasks in the period ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).

## What the blog says

- Failed attempts stay in the cost: with ten tasks started and seven accepted, the denominator is seven but all ten consumed money and attention ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- The useful unit is a task that is accepted and remains maintainable, not a generated patch or a monthly invoice ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- Break-even for an upgrade: extra monthly cost divided by hourly rate; US$ 80 at US$ 50 per hour means 96 minutes of human work saved per month ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- In a hypothetical model, a US$ 100 plan had a lower cost per accepted task (US$ 22.50) than a US$ 20 plan (US$ 25.39) because of higher acceptance and less human time ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- The hourly rate should fit the work: a small team should not use a senior engineer's rate for work that only waits until after a deadline ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- The lowest monthly price is rarely the lowest cost per accepted task ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- A later post defines cost per verified resolution: model, tool, retry, and human review costs for all evaluated cases divided by cases independently verified as resolved; example USD 240 / 80 = USD 3 ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

> Maintainer note: Same shape as this formula, applied to support requests rather than coding tasks; see [[concepts/delegated-work-evaluation]].

## Tensions and open questions

- The post says a fast result can help a deadline without saving human hours, a benefit the formula does not capture ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- Maintenance cost after acceptance is named as a reason but has no term in the formula; the pilot handles it with a re-run after a new requirement ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).

> Maintainer note: This is the cost side of the "full cost" idea in [[concepts/human-oversight-of-agents]], where fewer approval requests may only move effort to after release ([[posts/human-approval-agent-workflows-evidence]]). The two posts use different outcome measures: accepted tasks here, unnoticed errors and recovery ability there.

## Related

- [[concepts/coding-agent-pilot]]
- [[concepts/agent-harness]]
- [[concepts/human-oversight-of-agents]]
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]
- [[concepts/delegated-work-evaluation]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
