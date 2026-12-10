Cost per accepted task divides everything spent on AI-assisted work, including human review and failed attempts, by the number of tasks that end up accepted.

## Definition

`C_a = (S + U + I + rH) / A`, where S is the subscription cost for the period, U extra usage (API calls, overages), I infrastructure, r the hourly cost of human work, H the time spent interacting, reviewing, reworking, and validating, and A the number of accepted tasks. Failed attempts count in the numerator but not in A: if ten tasks start and seven are accepted, divide by seven. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])

## What the blog says

- The post's "useful unit" is a task that ends up accepted and remains maintainable, not the generated patch or the monthly invoice. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Review is real work even when it overlaps agent waiting; retries consume inference and context; a fast result can help a deadline without saving hours; a patch that passes today can create maintenance later. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Break-even on labor alone: an extra US$ 80/month at US$ 50/hour needs 96 saved minutes per month. The threshold moves with the hourly cost, and a small team should not price deadline-bound work at a senior engineer's rate. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- In a hypothetical 40-attempt model, a US$ 100 plan came out cheapest per accepted task (US$ 22.50) because of higher acceptance and less human time, ahead of a US$ 20 plan (US$ 25.39) and a cheaper API route (US$ 28.67). The inputs are illustrative. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Measuring it needs a pilot: fixed starting state and prompt, acceptance defined outside the implementation environment (hidden tests in a separate checkout or runner), logged tokens, retries, and human times, and a re-run with a new requirement to test maintainability. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- "The product with the lowest monthly price is rarely" the one with the lowest cost per accepted task. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- The autonomy post's cost per verified resolution divides model, tool, retry, and human review costs for all evaluated cases (failures included) by cases independently verified as resolved; its example is USD 240 over 80 verified resolutions, USD 3 each. ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## Tensions and open questions

- Public studies measure different things (task time vs pull-request counts), so none yields a productivity percentage to plug into the formula. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Acceptance is not uniform: discovery, architecture, mobile, embedded, SQL migrations, production behavior, and incident recovery need different criteria and cannot share one benchmark. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])

> Maintainer note: [[concepts/loop-metrics]] (hype check) has a "cost per completed task" metric that also includes human review time, and the Sentry triage pilot asks for a cost baseline per approved candidate. This post gives the most explicit formula; none of the three posts references the others on this point.

> Maintainer note: the formula has no term for later maintenance cost, which the post names as a reason the metric matters; it handles maintenance through the pilot's re-run step instead.

## Related

- [[concepts/loop-metrics]]
- [[concepts/harness-evaluation]]
- [[concepts/inference-capacity-economics]]
- [[concepts/independent-test-oracle]]
- [[concepts/agent-harness]]
- [[sources/metr-early-2025-developer-study]]
- [[sources/cui-generative-ai-high-skilled-work]]
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
