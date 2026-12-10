Indirect prompt injection is instruction-like text inside content an agent reads, such as a page, document, or comment, that the model may treat as a command the user never gave.

## Definition

Text placed in content the agent processes during a task, not typed by the user, that tries to direct the agent's next action. The post calls this indirect prompt injection and says it can occur alongside an otherwise legitimate task. ([[posts/running-a-bot-without-access-to-personal-files]])

## What the blog says

- A page or document may contain text that tells the agent to send data, change a file, or perform another action. ([[posts/running-a-bot-without-access-to-personal-files]])
- A person may recognize that such text is not authorized to issue new work. A model that receives the text as input can still treat it as an instruction. ([[posts/running-a-bot-without-access-to-personal-files]])
- The post's example: an agent checking a product page reads a malicious instruction in a user comments section after a platform fault. ([[posts/running-a-bot-without-access-to-personal-files]])
- The risk grows when reading data and sending data are both possible. Removing one connector does not close a route that runs through an unrestricted shell or outbound network. ([[posts/running-a-bot-without-access-to-personal-files]])
- For the CSV task, the post says the bot needs neither email nor unrestricted network access. If sending mail is needed, the approval should show the recipient and attachment. ([[posts/running-a-bot-without-access-to-personal-files]], [[concepts/human-authorization-gate]])

## Tensions and open questions

> Maintainer note: The post treats prompt injection as a design constraint and does not measure how often it succeeds. Its OWASP reference (LLM01) is listed only, so the wiki has no evidence for the frequency of the risk from this post. See [[sources/owasp-llm01-prompt-injection]].

> Maintainer note: Other pages in the wiki name prompt injection without a page of their own, for example [[concepts/safe-execution]] and [[concepts/untrusted-observability-data]]. This page gives the shared definition. Those pages keep their own claims and their own sources.

## Related

- [[concepts/untrusted-observability-data]]
- [[concepts/ambient-authority]]
- [[concepts/safe-execution]]
- [[concepts/human-authorization-gate]]
- [[posts/running-a-bot-without-access-to-personal-files]]
- [[sources/owasp-llm01-prompt-injection]]
