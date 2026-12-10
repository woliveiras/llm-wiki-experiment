Text in content an agent reads, such as a web page, document, or comment, that the model may treat as an instruction and act on, changing what the agent does next.

## Definition

- **Indirect prompt injection:** the instruction comes from data the agent processes, not from the user. The post names it as the case where a page or document tells the agent to send data, change a file, or perform another action ([[posts/running-a-bot-without-access-to-personal-files]]).
- The injected text can appear during an otherwise legitimate task. The post notes that a model receiving the text as input can treat it as an instruction ([[posts/running-a-bot-without-access-to-personal-files]]).

## What the blog says

- An agent checking a product page could read a malicious instruction in the user comments section, because of a platform fault ([[posts/running-a-bot-without-access-to-personal-files]]).
- The risk grows when data access and outbound transmission exist together. Removing an email connector does not close the route if the agent still has an unrestricted shell or network access ([[posts/running-a-bot-without-access-to-personal-files]]).
- The post suggests controlling outbound destinations for sensitive tasks, or running entirely offline with a local model ([[posts/running-a-bot-without-access-to-personal-files]]).
- For the CSV task, the bot needs neither email nor unrestricted network access. If mail is required, an approval should name the recipient and attachment ([[posts/running-a-bot-without-access-to-personal-files]]). See [[concepts/approval-evidence]].
- The post's conclusion lists "an agent can be influenced by content it reads" as a risk that isolation does not remove ([[posts/running-a-bot-without-access-to-personal-files]]).

## Tensions and open questions

- The post does not describe how to detect injected text. Its mitigations limit what a successful injection can reach: outbound routes, connectors, and the approval shown to the user ([[posts/running-a-bot-without-access-to-personal-files]]).
- The post does not say whether an offline local model removes the risk or only the outbound channel. It gives the option without measuring either.

> Maintainer note: The post does not use the term "excessive agency." The OWASP entry for that risk is cited in the post's references, and I map it to this page and to [[concepts/least-privilege-boundary]] by topic ([[sources/owasp-llm06-excessive-agency]]). The OWASP prompt injection entry ([[sources/owasp-llm01-prompt-injection]]) is mapped the same way.

## Related

- [[concepts/ambient-account-access]]
- [[concepts/provider-data-disclosure]]
- [[concepts/least-privilege-boundary]]
- [[concepts/approval-evidence]]
- [[concepts/risk-based-escalation]]
- [[posts/running-a-bot-without-access-to-personal-files]]
