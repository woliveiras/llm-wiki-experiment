The point that an approval records a decision but not what the approver checked or which evidence supported it, so a finished workflow may not justify trust in the outcome.

## Definition

- An approval records a decision. By itself, it does not show what the person checked or what evidence supported the decision ([[posts/human-approval-agent-workflows-evidence]]).
- A workflow can finish without giving enough reason to trust the outcome ([[posts/human-approval-agent-workflows-evidence]]).

## What the blog says

- For a duplicate-charge fix approved by another agent, the post asks whether the test reproduces the failure, whether the fix handles simultaneous requests, and whether a business rule was changed to pass the test ([[posts/human-approval-agent-workflows-evidence]]).
- The evidence needed depends on the claim being verified: a test with simultaneous requests, a code inspection, or observing the system ([[posts/human-approval-agent-workflows-evidence]]).
- Approved pull requests and time to integration do not answer questions about quality or effort ([[posts/human-approval-agent-workflows-evidence]]).
- Approval by another agent does not by itself show that a fix is safe ([[posts/human-approval-agent-workflows-evidence]]).
- For sending mail from an agent, the post says an approval should show the recipient and the attachment. A general prompt to approve "finish reconciling expenses" does not show either ([[posts/running-a-bot-without-access-to-personal-files]]). See [[concepts/indirect-prompt-injection]].
- The autonomy post binds an approval to the exact proposal (order, amount, currency) and checks it again against current permissions and payment state when the run resumes ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

> Maintainer note: The autonomy post's requirement covers what an approval names and how it is rechecked. It does not say what else an approver should check. See [[concepts/delegation-contract]].

## Tensions and open questions

- Which parts of an earlier decision can be reused without losing the context that made it useful? ([[posts/human-approval-agent-workflows-evidence]])
- The bot-access post asks for specific details in an approval for an outbound action. It does not say what evidence the approver should check beyond those details ([[posts/running-a-bot-without-access-to-personal-files]]).

> Maintainer note: The post does not connect this to the habituation result in Yu et al. A rising approval rate tells us about approval behavior, not about the evidence behind each approval. Keep the two concepts separate when citing them. See [[concepts/review-habituation]].

## Related

- [[concepts/review-habituation]]
- [[concepts/developer-intervention-points]]
- [[concepts/automated-review]]
- [[concepts/cost-per-accepted-task]]. Maintainer note: my synthesis. The cost post defines an accepted task as one that remains maintainable, which depends on the evidence behind each acceptance.
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
- [[concepts/verified-outcome-measurement]]
