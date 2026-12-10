Prompt injection is an attack in which untrusted content steers an agent into actions its user did not intend.

## Definition

The post does not define the term. It names prompt injection as one way an agent with shell access could end up exfiltrating data. ([[posts/hype-check-on-loop-engineering]])

## What the blog says

- Prompt injection or tool misuse can turn shell access into data exfiltration, which is why sandboxing must cover both filesystem and network. ([[posts/hype-check-on-loop-engineering]])
- Excess permissions make prompt injection, tool misuse, secret exposure, and destructive operations real operational risks. ([[posts/hype-check-on-loop-engineering]])
- After inference, an agent can retrieve poisoned instructions, execute untrusted scripts, expose secrets through tool output, or modify CI; self-hosting the model does not remove that risk. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Observability data is untrusted input: exception messages, request URLs, breadcrumbs, tags, and custom context may contain user-controlled text, which Copilot must treat as data even though it came through Sentry. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Controls: never concatenate a complete event into the prompt, keep only identifiers, links, aggregates, and sanitized reasons in the GitHub Issue, let the agent fetch details through read-only allowlisted tools, keep the network firewall on, and treat every AI output as a proposal. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Indirect prompt injection: a page or document supplied during a legitimate task can contain text the model treats as an instruction (for example, a malicious comment on a product page). ([[posts/running-a-bot-without-access-to-personal-files]])
- It becomes more serious when data access and transmission access exist together; removing an email connector closes one route, but an unrestricted shell or outbound network can provide another. Control outbound destinations or run offline with a local model. ([[posts/running-a-bot-without-access-to-personal-files]])

## Tensions and open questions

> Maintainer note: the definition above is my own wording. The post only mentions the term in passing.

> Maintainer note: the Sentry triage post does not use the term "prompt injection"; I filed its untrusted-telemetry guidance here because it addresses the same risk through a new channel (observability data rather than repository content or web pages).

> Maintainer note: the laptop-agent post is the first to name the term and distinguish the indirect form; it agrees with the hype check that shell plus network is the exfiltration route.

## Related

- [[concepts/process-sandbox]]
- [[concepts/least-privilege-credentials]]
- [[sources/owasp-top-10-agentic-2026]]
- [[sources/owasp-top-10-llm]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
- [[tools/sentry]]
- [[posts/automating-weekly-sentry-triage-github-actions-copilot]]
- [[sources/owasp-llm01-prompt-injection]]
- [[concepts/model-provider-data-flow]]
- [[posts/running-a-bot-without-access-to-personal-files]]
