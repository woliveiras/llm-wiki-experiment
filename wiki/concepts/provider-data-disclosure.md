The point that an agent's correct output does not show its input stayed private, because a model provider or local application in the data flow may receive the rows, tool output, or conversation context.

## Definition

- A cloud model may receive rows, tool output, or conversation excerpts while it produces an answer. The post's warning is that a correct answer does not necessarily keep the input private ([[posts/running-a-bot-without-access-to-personal-files]]).
- Desktop apps, local databases, and VMs can each take part in that data flow ([[posts/running-a-bot-without-access-to-personal-files]]).

## What the blog says

- Before using real data, check which provider receives the context and whether the data may leave the machine ([[posts/running-a-bot-without-access-to-personal-files]]).
- OpenBot keeps conversation history on the host and sends selected context to the configured provider ([[posts/running-a-bot-without-access-to-personal-files]]). See [[tools/openbot]].
- The walkthrough uses made-up expenses to avoid this exposure ([[posts/running-a-bot-without-access-to-personal-files]]).
- The walkthrough asks the reader to pick a model marked "Free." If none is available, it says to configure a provider with dedicated test credentials, and not a personal provider account ([[posts/running-a-bot-without-access-to-personal-files]]).
- Deleting the VM does not change the retention rules that apply to data already sent to a model provider ([[posts/running-a-bot-without-access-to-personal-files]]).
- "Local-first" does not mean offline. The browser interface, account sign-in, and model provider may use external services ([[posts/running-a-bot-without-access-to-personal-files]]).

## Tensions and open questions

- The post does not say what the "Free" model's provider does with prompts or outputs. A reader cannot decide from the post whether the free route is acceptable for real data.
- The post's own boundary is "the VM and its guest data," not "no network traffic." The two statements need to be read together.

> Maintainer note: This page is my synthesis. The post makes the points separately, in the sections on model context and the setup. Grouping them under one question lets the setups be compared on the same terms. See [[concepts/resource-exposure]] for the network side.

## Related

- [[concepts/indirect-prompt-injection]]
- [[concepts/ambient-account-access]]
- [[concepts/resource-exposure]]
- [[tools/openbot]]
- [[posts/running-a-bot-without-access-to-personal-files]]
