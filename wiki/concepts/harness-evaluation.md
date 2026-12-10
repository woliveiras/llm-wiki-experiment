Harness evaluation treats the agent harness as a software system whose components must justify their cost through controlled, repeated measurement.

## Definition

A harness should not accumulate prompts, agents, tools, and gates without measurement. Each component should justify its cost through controlled evaluation. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

## What the blog says

- Use ablations: start with a baseline model and standard repository tools, then add semantic localization, structural mapping, independent oracles, deterministic gates, evaluation, and review one step at a time. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Measure correctness, navigation, oracle strength, exercise, efficiency, evolution, and operational reliability, not pass rate alone. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Stratify by dependency type, change topology, risk category, and single-patch vs long-horizon work. Include calibration tasks where a mechanism should have little effect; improvement there may indicate prompt overhead, benchmark artifacts, or noise. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Agentic coding used about 1,000 times more tokens than code reasoning and chat per the cited abstract (the body reports about 3,500x and 1,200x against two baselines). Runs on the same task differed by up to 30 times. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- More tokens did not reliably improve accuracy, which peaked at intermediate cost. Models predicted their own consumption poorly (best Pearson correlation 0.39). ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- In the cleanliness study, the most expensive of ten repeated runs typically used about 2.5 times the input tokens of the cheapest. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Evaluate repeated runs, report distributions, pair comparisons by task, report cost with correctness, and define outlier handling in advance. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Tokens are a resource measure, not money; financial cost also depends on pricing, caching, model, queueing, and infrastructure. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- A companion post cites the same token study to argue avoidable navigation is worth removing, while noting it does not show navigable code removes variance. ([[posts/writing-code-coding-agents-can-navigate]])
- The platform post asks for representative evaluations built from internal repositories (real languages, frameworks, build tools, incidents, with secrets and personal data removed), measuring correct tests, unauthorized files, tool trajectory, latency, and review effort, not only compilation. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Public benchmarks can screen models, but internal tasks test the company's build systems and failure modes. Separate evaluation from serving so cost alone cannot promote a model. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Model upgrades, quantization, and prompt-template changes can shift tool behavior, quality, or evaluation baselines, so the evaluation and update burden becomes internal. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- The buying guide proposes a pilot to compare tools: two or three task families, acceptance defined outside the implementation environment, a fixed snapshot, packages, network policy, seed, and prompt, logged model, provider, harness, tokens, cache state, retries, and human times, and a re-run with a new requirement. Compare cost per accepted task, not per attempt or PR. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Benchmarks such as CursorBench are a starting point; a good score on a benchmark's own tests does not show lower cost per accepted task in your repository. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Context files and generic retrieval can raise inference cost; a short verified specification is cheaper to reason about than a large set of maps that may not help. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])

## Tensions and open questions

- The post's reference architecture has not been validated as a complete system; its tools and gates can add regressions, latency, and false positives. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

> Maintainer note: [[concepts/loop-metrics]] from [[posts/hype-check-on-loop-engineering]] measures whether a loop is worth running (completion rate, halt quality, cost per task, review burden). This post's metrics target the harness and add navigation, oracle strength, and variance. Both include cost per outcome; neither post references the other.

> Maintainer note: the buying guide's claim that large context maps may not help sits in tension with the harness and navigable-code posts' emphasis on navigation maps; it gives no source, and the harness post itself says maps must be measured. I read them as compatible but differently weighted.

## Related

- [[concepts/loop-metrics]]
- [[concepts/agent-harness]]
- [[concepts/trajectory-observability]]
- [[concepts/structural-erosion]]
- [[concepts/repository-navigation]]
- [[sources/bai-ai-agents-spend-money]]
- [[sources/trivedi-code-cleanliness]]
- [[posts/writing-code-coding-agents-can-navigate]]
- [[concepts/model-routing]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
- [[concepts/cost-per-accepted-task]]
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]
