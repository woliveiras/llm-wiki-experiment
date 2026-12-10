The data flow from an agent to the remote model that produces its answers, which can disclose task input even when the result is correct.

## Definition

A correct answer does not necessarily keep the input private: a cloud model may receive rows, tool output, or conversation excerpts while producing it ([[posts/running-a-bot-without-access-to-personal-files]]).

## What the blog says

- A desktop application, local database, or virtual machine can each participate in that data flow ([[posts/running-a-bot-without-access-to-personal-files]]).
- Before using real data, check which provider receives the context and whether the data may leave the machine ([[posts/running-a-bot-without-access-to-personal-files]]).
- OpenBot keeps conversation history on the host and sends selected context to its configured provider; the same applies to any interface with a remote model ([[posts/running-a-bot-without-access-to-personal-files]]).
- The tutorial avoids exposure by using made-up expenses and a free model or dedicated test credentials, never a personal provider account ([[posts/running-a-bot-without-access-to-personal-files]]).
- "Local-first" does not mean offline: the browser interface, sign-in, and model provider may use external services; the boundary is the VM and its guest data ([[posts/running-a-bot-without-access-to-personal-files]]).
- Data sent to a provider remains subject to its retention rules after the VM is deleted ([[posts/running-a-bot-without-access-to-personal-files]]).

## Tensions and open questions

- Running offline with a local model is suggested for sensitive tasks but not demonstrated ([[posts/running-a-bot-without-access-to-personal-files]]).

## Related

- [[concepts/task-scoped-access]]
- [[concepts/prompt-injection]]
- [[tools/openbot]]
- [[tools/opencode]]
- [[sources/nightly-labs-openbot-policies-v0-81-0]]
- [[posts/running-a-bot-without-access-to-personal-files]]
