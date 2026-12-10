Model-provider data flow is the path by which task inputs, tool output, and conversation excerpts leave a local agent for a remote model, independent of how well the execution environment is isolated.

## Definition

The post's point that "a correct answer does not necessarily keep the input private": a cloud model may receive rows, tool output, or conversation excerpts while producing the answer, and the desktop app, local database, or VM can each take part in that flow. ([[posts/running-a-bot-without-access-to-personal-files]])

## What the blog says

- Before using real data, check which provider receives the context and whether data may leave the machine. ([[posts/running-a-bot-without-access-to-personal-files]])
- OpenBot keeps conversation history on the host and sends selected context to its configured provider; the same applies to any agent interface connected to a remote model. See [[tools/openbot]]. ([[posts/running-a-bot-without-access-to-personal-files]])
- Mitigations in the tutorial: made-up data, a free test model or dedicated test credentials rather than a personal provider account, or running entirely offline with a local model for sensitive tasks. ([[posts/running-a-bot-without-access-to-personal-files]])
- Deleting the VM does not recall data already sent: it "remains subject to that provider's retention rules." ([[posts/running-a-bot-without-access-to-personal-files]])
- Even with the VM boundary verified, the post lists the provider receiving input as a remaining risk. ([[posts/running-a-bot-without-access-to-personal-files]])

## Tensions and open questions

> Maintainer note: the concept name is mine. Earlier posts discuss self-hosting inference mainly for cost and control ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]] notes self-hosting does not remove prompt-injection risk); this post is the first to frame the provider as a data-exposure boundary for a single task.

## Related

- [[concepts/isolation-boundaries]]
- [[concepts/virtual-machine-boundary]]
- [[concepts/prompt-injection]]
- [[tools/openbot]]
- [[posts/running-a-bot-without-access-to-personal-files]]
