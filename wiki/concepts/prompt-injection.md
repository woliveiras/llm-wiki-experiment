Text in content an agent reads that the model treats as an instruction; indirect prompt injection arrives through pages or documents during an otherwise legitimate task.

## Definition

A page or document may contain text instructing the agent to send data, change a file, or take another action. A person may recognize the document has no authority to issue new work; a model receiving it as input can treat it as an instruction. This is **indirect prompt injection** ([[posts/running-a-bot-without-access-to-personal-files]]).

## What the blog says

- It can occur alongside an otherwise legitimate task ([[posts/running-a-bot-without-access-to-personal-files]]).
- It is more serious when data access and transmission access exist together ([[posts/running-a-bot-without-access-to-personal-files]]).
- Removing an email connector closes one route, but an unrestricted shell or outbound network can provide another ([[posts/running-a-bot-without-access-to-personal-files]]).
- Sensitive tasks benefit from controlling outbound destinations, or running entirely offline with a local model ([[posts/running-a-bot-without-access-to-personal-files]]).
- In the CSV example, the task needs neither email nor unrestricted network access ([[posts/running-a-bot-without-access-to-personal-files]]).
- If sending is needed, approval should show the recipient and attachment, not merely the high-level task ([[posts/running-a-bot-without-access-to-personal-files]]).
- Isolation does not remove this risk: an agent can still be influenced by content it reads ([[posts/running-a-bot-without-access-to-personal-files]]).

## Tensions and open questions

- The tutorial keeps outbound internet access on in the VM (the GitHub check is expected to succeed), so the outbound-destination control the post recommends for sensitive tasks is not shown ([[posts/running-a-bot-without-access-to-personal-files]]).

> Maintainer note: The approval advice connects to [[concepts/per-action-approval]] and [[concepts/review-habituation]]: a reviewable approval names the concrete effect. The post does not cite the approval studies; synthesis.

## Related

- [[concepts/task-scoped-access]]
- [[concepts/authenticated-session]]
- [[concepts/per-action-approval]]
- [[sources/owasp-2025-llm01-prompt-injection]]
- [[posts/running-a-bot-without-access-to-personal-files]]
