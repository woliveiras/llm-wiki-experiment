Cost per accepted task is the total cost of a coding-agent workflow divided by the number of tasks accepted, so failed attempts and human review count toward the cost of each success.

## Definition

- The post's formula is C_a = (S + U + I + rH) / A. S is the subscription cost for the period, U is extra usage such as API calls or overages, I is infrastructure, r is the hourly cost of human work, H is the time spent interacting, reviewing, reworking, and validating, and A is the number of accepted tasks ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- Failed attempts count in the cost but not in the denominator. If ten tasks start and seven are accepted, the denominator is seven, and the ten attempts still consume money and attention ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- An accepted task is one that ends up accepted and remains maintainable, not only a generated patch or a monthly invoice ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).

## What the blog says

- A subscription's monthly price describes the purchase, not its value. The post proposes cost per accepted task as the better measure ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- The post gives four reasons the human side matters: review is real work even when it overlaps with waiting, retries use inference and context, a fast result can help a deadline without saving hours, and a passing patch can create later maintenance ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- Break-even: US$ 80 more per month at US$ 50 per hour equals 1.6 hours, or 96 minutes of human work that the upgrade must save ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- Hypothetical scenario across 40 attempts: US$ 25.39 for a US$ 20 subscription (34 accepted, 25 human minutes per attempt), US$ 22.50 for a US$ 100 subscription (36 accepted, 21 minutes), and US$ 28.67 for a lower-cost API route (33 accepted, 28 minutes). The post states these are illustrative inputs, not measurements ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- The post's pilot method fixes the starting state, acceptance criteria, and budget, keeps hidden tests in a separate runner, and re-runs a subset with a new requirement after the first delivery ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- If the team cannot log everything, the post suggests exporting invoices, metering each task family, and marking interrupted or abandoned sessions ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- The autonomy post uses the same cost structure, with all costs including failed and human-assisted cases in the numerator, but counts verified resolutions in the denominator instead of accepted tasks ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

> Maintainer note: The two posts define success differently, so their per-unit figures are not comparable. The autonomy post's USD 3 per verified resolution is a hypothetical example. See [[concepts/verified-outcome-measurement]].

## Tensions and open questions

- The formula needs a value for the hourly cost of human work, and the post says a small team should not use a senior engineer's rate for work that is only done after a deadline ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- The example depends on acceptance rates and human minutes that the post assumes. It does not show that a premium plan lowers the cost for a real team ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- The post does not say how to define acceptance when a patch passes tests but later needs rework ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).

> Maintainer note: The formula counts human time at a rate r, so the metric depends on the hourly figure chosen. A cost per accepted task computed with different rates is not comparable. [[concepts/approval-evidence]] makes a related point: an accepted pull request or merge time does not show that the review was thorough.

> Maintainer note: The API route's total cost in the post cannot be reproduced from its stated inputs. See the maintainer note in [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]].

## Related

- [[concepts/productivity-evidence]]
- [[concepts/agent-harness]]
- [[concepts/developer-intervention-points]]
- [[concepts/approval-evidence]]
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]
- [[concepts/verified-outcome-measurement]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
