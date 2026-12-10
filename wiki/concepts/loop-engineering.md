Loop engineering is designing the control system that drives a coding agent toward a goal, instead of prompting it turn by turn.

## Definition

The blog's working definition, which it says it synthesized from its sources: designing the system that decides when, how, with what context, with which checks, and until what stopping condition an agent should work. ([[posts/hype-check-on-loop-engineering]])

A loop needs an input source (trigger), a goal, a way to act, an observation channel, a verifier, state, limits, and a stop condition. ([[posts/hype-check-on-loop-engineering]])

## What the blog says

- Loop engineering is a new term for a practice that matured through agentic loops, ReAct, Reflexion, hooks, skills, worktrees, and goal mode. It is neither prompt engineering renamed nor a revolution. ([[posts/hype-check-on-loop-engineering]])
- Several June 2026 posts framed it as the step after prompt engineering. ([[posts/hype-check-on-loop-engineering]])
- The engineering work moves from the model to its environment: feedback, permissions, memory, verifier, and halting condition. ([[posts/hype-check-on-loop-engineering]])
- Interaction shifts from "human prompts, agent responds, human corrects" to "trigger, act, environment responds, verifier evaluates, state updates, continue or stop". In a chat workflow, the human is the control system. ([[posts/hype-check-on-loop-engineering]])
- Layering: a prompt is one instruction, an [[concepts/agentic-workflow]] is a mostly fixed sequence, a [[concepts/agent-harness]] is the agent's operating context, and a loop is the control flow around that context. The layers are not competitors. ([[posts/hype-check-on-loop-engineering]])
- Loop engineering is not the same as using [[concepts/subagent]]s. A useful loop can have none. ([[posts/hype-check-on-loop-engineering]])
- Hype-check verdicts: "replaces prompt engineering" is exaggerated; "a cron job with AI" is incomplete; "the next layer after harness engineering" is reasonable and the strongest signal; "run agents while you sleep" holds only sometimes; "every task should become a loop" is wrong. ([[posts/hype-check-on-loop-engineering]])
- Loops pay off for work that is repetitive, valuable, and objectively reviewable. If a task cannot be expressed with a goal, verifier, budget, and stop condition, keep it interactive. ([[posts/hype-check-on-loop-engineering]])
- A loop's blast radius is larger than a single prompt's. The post calls the worst version "unattended agent work wrapped in a fashionable term". ([[posts/hype-check-on-loop-engineering]])
- Coding loop anatomy, in order: trigger, goal, context, action, observation, verifier, state. See [[concepts/loop-stop-conditions]], [[concepts/maker-checker-verifier]], [[concepts/closed-and-open-loops]]. ([[posts/hype-check-on-loop-engineering]])
- Suggested first loops: failing test repair, documentation freshness, a narrow dependency upgrade, and checklist-based PR review. Avoid open-ended loops for architecture, production operations, auth, data migrations, billing, or broad credentials. ([[posts/hype-check-on-loop-engineering]])

## Tensions and open questions

> Maintainer note: the post relates loop engineering to Spec Driven Development from the author's book ([[concepts/spec-driven-development]]) but does not define the boundary between a spec-first workflow and a loop.

> Maintainer note: the post says its practical loops will be published in [[tools/geremmyas]] "as soon as possible". A future post may confirm or revise these designs.

## Related

- [[concepts/agent-harness]]
- [[concepts/agentic-workflow]]
- [[concepts/subagent]]
- [[concepts/maker-checker-verifier]]
- [[concepts/loop-stop-conditions]]
- [[concepts/closed-and-open-loops]]
- [[concepts/loop-metrics]]
- [[concepts/loop-failure-modes]]
- [[concepts/context-engineering]]
- [[sources/osmani-loop-engineering]]
- [[sources/mindstudio-what-is-loop-engineering]]
- [[sources/firecrawl-loop-engineering]]
- [[sources/kilo-what-is-loop-engineering]]
- [[sources/willison-designing-agentic-loops]]
- [[sources/yao-react]]
- [[sources/shinn-reflexion]]
- [[sources/zhou-language-agent-tree-search]]
- [[sources/openai-codex-follow-a-goal]]
- [[sources/openai-codex-prompting-and-goal-mode]]
- [[sources/claude-code-goal]]
