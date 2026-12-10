A hype check (2026-06-14) that treats loop engineering as a real but evolutionary shift toward designing control systems around coding agents.

## Claim

Loop engineering is a new name for a practice that matured through agentic loops, ReAct, Reflexion, hooks, skills, worktrees, and goal mode. It is neither prompt engineering renamed nor a revolution. The leverage moves to designing the system around the agent (context, tools, state, verification, permissions, budgets, stop conditions), and that larger blast radius calls for more care, not less. ([[posts/hype-check-on-loop-engineering]])

## Key points

- Working definition: designing the system that decides when, how, with what context, with which checks, and until what stopping condition an agent works. ([[posts/hype-check-on-loop-engineering]])
- Loops are not the same as subagents. A useful loop can have none. ([[posts/hype-check-on-loop-engineering]])
- Layers: prompt, agentic workflow, harness, subagent, loop. A harness is the agent's operating context, and a loop is the control flow around it. ([[posts/hype-check-on-loop-engineering]])
- Hype-check table: "replaces prompt engineering" is exaggerated, "cron job with AI" is incomplete, "next layer after harness engineering" is reasonable, "leave agents running overnight" holds only sometimes, "every task should be a loop" is wrong. ([[posts/hype-check-on-loop-engineering]])
- Loop anatomy: trigger, goal, context, action, observation, verifier, state, stop condition. ([[posts/hype-check-on-loop-engineering]])
- Closed loops are the production default. Open loops should produce options and evidence, not mergeable code. ([[posts/hype-check-on-loop-engineering]])
- Maker, checker, and verifier are separate roles so the maker does not grade its own homework. ([[posts/hype-check-on-loop-engineering]])
- Four stopping rules: success, failure, budget, ambiguous progress. ([[posts/hype-check-on-loop-engineering]])
- Three safety boundaries: worktrees, sandboxing of filesystem and network, scoped credentials. ([[posts/hype-check-on-loop-engineering]])
- Worked examples: failing test repair loop (with attempt log), dependency upgrade loop (narrow package set, release notes first, rollback report), and PR review loop (blockers vs suggestions, post one review per set of commits). ([[posts/hype-check-on-loop-engineering]])
- Six metrics and six failure modes. ([[posts/hype-check-on-loop-engineering]])
- Start where feedback is objective and blast radius is low. Keep tasks interactive if they lack a goal, verifier, budget, and stop condition. ([[posts/hype-check-on-loop-engineering]])

> Maintainer note: the post refers to the June 2026 loop engineering posts as of its own date. The claim that the term "suddenly appeared everywhere" is time-bound.

> Maintainer note: the post's References list arXiv papers with only a year, and several OpenAI/Anthropic/OWASP docs without dates. That falls short of the blog repository's own reference rules (version, editorial status), which may be worth a human look.

## Concepts and tools

- [[concepts/loop-engineering]]
- [[concepts/agent-harness]]
- [[concepts/agentic-workflow]]
- [[concepts/subagent]]
- [[concepts/maker-checker-verifier]]
- [[concepts/loop-stop-conditions]]
- [[concepts/closed-and-open-loops]]
- [[concepts/worktree-isolation]]
- [[concepts/process-sandbox]]
- [[concepts/least-privilege-credentials]]
- [[concepts/prompt-injection]]
- [[concepts/context-engineering]]
- [[concepts/loop-metrics]]
- [[concepts/comprehension-debt]]
- [[concepts/loop-failure-modes]]
- [[concepts/spec-driven-development]]
- [[tools/codex]]
- [[tools/claude-code]]
- [[tools/geremmyas]]

## External sources cited

- [[sources/osmani-loop-engineering]]
- [[sources/mindstudio-what-is-loop-engineering]]
- [[sources/firecrawl-loop-engineering]]
- [[sources/kilo-what-is-loop-engineering]]
- [[sources/willison-designing-agentic-loops]]
- [[sources/openai-codex-follow-a-goal]]
- [[sources/openai-codex-prompting-and-goal-mode]]
- [[sources/openai-codex-agent-skills]]
- [[sources/openai-codex-hooks]]
- [[sources/openai-codex-sandbox]]
- [[sources/claude-code-goal]]
- [[sources/claude-code-hooks-guide]]
- [[sources/anthropic-claude-code-sandboxing]]
- [[sources/owasp-top-10-agentic-2026]]
- [[sources/owasp-top-10-llm]]
- [[sources/yao-react]]
- [[sources/shinn-reflexion]]
- [[sources/zhou-language-agent-tree-search]]

## Related posts

- [[posts/your-code-looks-professional-can-you-explain-it]] — develops comprehension debt at the individual level, with five questions to test it. (maintainer link; neither post links the other)
- [[posts/how-to-build-a-reliable-coding-agent-harness]] — gives a broader, verification-centered definition of the harness and evidence for independent oracles and cost variance. (maintainer link; neither post links the other)
- Not ingested: the post links to code-review-in-the-ai-era-we-need-to-change (on review becoming the bottleneck) and to the Hands-on Coding Assistants book chapter on the spec-first workflow. ([[posts/hype-check-on-loop-engineering]])
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]] — shares the sandbox and scoped-credential boundaries. (maintainer link; neither post links the other)
- [[posts/why-git-worktrees-matter-coding-agents]] — narrows this post's worktree boundary: a worktree isolates source state, not execution, and a branch alone is not a separate directory. (maintainer link; neither post links the other)
- [[posts/coding-agent-execution-boundaries]] — splits this post's three safety boundaries into six and separates coordination from containment. (maintainer link; neither post links the other)
- [[posts/ai-agent-3d-printing-creality-k2]] — builds one Agent Skill end to end, for 3D printing rather than coding. (maintainer link; neither post links the other)
- [[posts/automating-weekly-sentry-triage-github-actions-copilot]] — a worked pilot with closed scope, budgets, stop conditions, metrics, and scoped credentials, without using loop vocabulary. (maintainer link; neither post links the other)
- [[posts/how-codex-sandboxes-local-commands]] — shows how one product implements filesystem and network sandboxing as separate profile decisions. (maintainer link; neither post links the other)
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]] — shows that filesystem and network exposure is decided per resource at each isolation layer. (maintainer link; neither post links the other)
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]] — turns this post's cost-per-completed-task idea into an explicit formula with human time and failed attempts. (maintainer link; neither post links the other)
- [[posts/running-a-bot-without-access-to-personal-files]] — applies the shell-plus-network exfiltration warning to a personal agent and closes routes in a Lima VM. (maintainer link; neither post links the other)
- [[posts/software-factory-with-github-actions]] — a worked GitHub Actions example with separate proposal, review, and verification roles and a one-attempt repair limit. (maintainer link; neither post links the other)
- [[posts/how-much-autonomy-should-an-ai-agent-have]] — a later post that separates business limits from execution budgets in its stop conditions. (maintainer link; neither post links the other)
