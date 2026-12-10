Private inference runs model endpoints inside an approved data boundary, such as an on-premises facility, a segregated cloud account, or dedicated capacity.

## Definition

The post's second level of replacement: the model endpoint and its data boundary move into an approved environment. Licenses, support, and some fallback may still come from a vendor. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## What the blog says

- Level 2 keeps prompts and source code inside an approved boundary, but the company may still pay for model licenses, an enterprise add-on, support, updates, and infrastructure. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- The post separates on-device, shared local server, on-premises, private-cloud, company-operated distributed, hybrid, and self-hosted deployments, and says these terms are not synonyms. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- "Self-hosted" alone does not say where hardware sits, who owns the model, how it is licensed, or what fallback exists. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Mistral reported that ABANCA runs core banking code on-premises in a hybrid setup. Mistral described Capgemini's on-premises deployment for more than 1,500 developers as planned, not completed. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]], [[tools/mistral-code]])
- GitLab lets customers host the gateway and models, but its configuration requires a Duo add-on and an enterprise, usage-based, or seat-based billing arrangement. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]], [[sources/gitlab-duo-self-hosted-docs]])
- Shared serving pools bursty demand, batches work, centralizes upgrades, and enforces one policy boundary. Laptop inference suits low-latency completion and offline work, but fragments capacity and governance. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- A cloud model may receive rows, tool output, or conversation excerpts, and a desktop app, local database, or VM can each take part in that data flow. For sensitive data, the post suggests controlling outbound destinations or running entirely offline with a local model. ([[posts/running-a-bot-without-access-to-personal-files]])

## Tensions and open questions

> Maintainer note: "Private" does not mean the company owns the software. The Mistral example is a vendor product on customer infrastructure, and the post's evidence for it comes from the vendor.

> Maintainer note: The post's two sub-cases, a licensed on-premises product and a company-operated cluster, have different cost and staffing profiles. The post discusses them together.

## Related

- [[concepts/control-plane-replacement]]
- [[concepts/capacity-pool-economics]]
- [[concepts/model-routing]]
- [[tools/vllm]]
- [[tools/ollama]]
- [[tools/mistral-code]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
- [[posts/running-a-bot-without-access-to-personal-files]]
