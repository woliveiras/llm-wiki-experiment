# Index

Catalog of every wiki page. Read this first.

## Posts

- [[posts/how-to-build-a-reliable-coding-agent-harness]] — A research synthesis (2026-08-04) proposing a coding-agent harness architecture built on navigation maps, executable controls, independent oracles, telemetry, and longitudinal evaluation.
- [[posts/hype-check-on-loop-engineering]] — A hype check (2026-06-14) that treats loop engineering as a real but evolutionary shift toward designing control systems around coding agents.
- [[posts/what-happens-when-you-run-uv-run-fastapi-dev]] — A guided tour (2026-07-23) of the layers behind `uv run fastapi dev`: uv, the FastAPI CLI, Uvicorn, ASGI, and auto-reload.
- [[posts/writing-code-coding-agents-can-navigate]] — A guide (2026-08-05) arguing navigable code lowers agent tokens and revisits but not correctness, with rules for names, boundaries, wiring, and review.
- [[posts/your-code-looks-professional-can-you-explain-it]] — A post (2026-07-21) arguing AI-generated code can look mature while its author cannot explain it, with five questions to test your command of a system.

## Concepts

- [[concepts/acceleration-and-exploration-modes]] — Acceleration and exploration are two modes of using a code-generating model, which differ in how easily the output is absorbed.
- [[concepts/agent-harness]] — An agent harness is the operating context that makes a coding agent useful inside a specific repository.
- [[concepts/agentic-workflow]] — An agentic workflow is a structured sequence of agent steps whose path is mostly known in advance.
- [[concepts/architecture-decision-record]] — An architecture decision record is a short document that keeps the reasoning behind a design choice.
- [[concepts/asgi]] — ASGI is the contract that defines how a Python server and a web application talk to each other.
- [[concepts/async-endpoints]] — FastAPI endpoints can use `def` or `async def`, and the choice changes how they interact with the event loop.
- [[concepts/auto-reload]] — Auto-reload restarts a development server when a watched file changes, discarding in-process state.
- [[concepts/automation-bias]] — Automation bias is the tendency for automated or polished output to lower human scrutiny.
- [[concepts/closed-and-open-loops]] — Closed loops have a constrained path and objective checks, while open loops explore a wider space and need human interpretation.
- [[concepts/comprehension-debt]] — Comprehension debt is the gap between what a team or developer understands about code and what they need to understand to maintain and change it.
- [[concepts/comprehension-test]] — The five-question check and seven-level scale of command for judging whether you understand a system.
- [[concepts/context-engineering]] — Context engineering is choosing what information an agent receives on each step.
- [[concepts/development-vs-production-server]] — The dev server optimizes for fast feedback; production optimizes for stability and predictable operation.
- [[concepts/diff-coverage]] — Diff coverage measures whether tests execute the lines a patch changed; it reveals unexercised changes but cannot judge assertions.
- [[concepts/discoverable-boundary]] — A discoverable boundary is an extracted unit that owns a searchable concept, not a split made only to shorten code.
- [[concepts/executable-controls]] — Executable controls enforce critical workflow steps through the harness instead of relying on written instructions.
- [[concepts/harness-evaluation]] — Harness evaluation measures each harness component with ablations, stratified metrics, and repeated runs.
- [[concepts/hidden-dependency]] — A hidden dependency is a structural relationship a change must follow that shares no vocabulary with the task (the Navigation Paradox).
- [[concepts/illusion-of-explanatory-depth]] — Believing you understand a mechanism in more depth than you do, until you try to explain it.
- [[concepts/illusion-of-sophistication]] — Reading the signals of engineering maturity in AI-generated code as evidence that someone understands it.
- [[concepts/import-string]] — An import string such as `main:app` tells an ASGI server which module and object to load.
- [[concepts/independent-test-oracle]] — An independent test oracle carries information that did not come from the implementation it judges.
- [[concepts/least-privilege-credentials]] — Least-privilege credentials give an agent loop only the access its task needs.
- [[concepts/lifespan-events]] — Lifespan events are an ASGI app's startup and shutdown phases, modeled in FastAPI with a context manager.
- [[concepts/loop-engineering]] — Loop engineering is designing the control system that drives a coding agent toward a goal, instead of prompting it turn by turn.
- [[concepts/loop-failure-modes]] — Loop failure modes are the recurring ways agent loops go wrong.
- [[concepts/loop-metrics]] — Loop metrics measure whether an agent loop is worth running.
- [[concepts/loop-stop-conditions]] — Stop conditions and budget limits define when an agent loop must halt, pause, or escalate.
- [[concepts/maker-checker-verifier]] — Maker, checker, and verifier are three roles in an agent loop that keep the agent from grading its own work.
- [[concepts/process-sandbox]] — A process sandbox restricts what an agent's commands can reach on the filesystem and the network.
- [[concepts/prompt-injection]] — Prompt injection is an attack in which untrusted content steers an agent into actions its user did not intend.
- [[concepts/proportional-verification]] — Proportional verification scales verification layers to a change's risk.
- [[concepts/repository-navigation]] — Repository navigation is how an agent discovers the change surface through names, search, retrieval, and structural tools.
- [[concepts/smallest-coherent-change]] — The smallest coherent change puts required behavior behind the right existing boundary without adjacent cleanup or speculative abstraction.
- [[concepts/spec-driven-development]] — Spec Driven Development is the spec-first workflow from the author's book Hands-on Coding Assistants.
- [[concepts/structural-erosion]] — Structural erosion is complexity accumulating in already-complex code across successive agent patches.
- [[concepts/subagent]] — A subagent is a specialized agent used for a narrow role inside a larger task.
- [[concepts/trajectory-observability]] — Trajectory observability records what an agent did during a run so failures can be attributed.
- [[concepts/virtual-environment]] — A virtual environment gives each Python project its own isolated set of packages.
- [[concepts/worktree-isolation]] — Worktree isolation means running each agent loop in its own branch or Git worktree.

## Tools

- [[tools/claude-code]] — Claude Code is Anthropic's coding agent, cited for goal mode, hooks, and sandboxing, and mentioned as an agent a developer may depend on.
- [[tools/codex]] — Codex is OpenAI's coding agent, cited for goal mode, skills, hooks, and sandboxing.
- [[tools/fastapi]] — FastAPI is a Python web framework built on Starlette and Pydantic.
- [[tools/fastapi-cli]] — The FastAPI CLI provides `fastapi dev` and `fastapi run`, discovering the app and starting Uvicorn.
- [[tools/geremmyas]] — Geremmyas is the author's GitHub repository where the post says its example loops will be published.
- [[tools/github-copilot]] — GitHub Copilot is a code-generating assistant that several studies cited by the blog examine.
- [[tools/pydantic]] — Pydantic is the data validation and serialization library FastAPI uses.
- [[tools/starlette]] — Starlette is the ASGI framework and toolkit FastAPI builds on for its web layer.
- [[tools/swe-bench-verified]] — SWE-bench Verified is a 500-task benchmark used by three studies the harness post cites.
- [[tools/uv]] — uv is a Python package and project manager that prepares the environment and runs commands in it.
- [[tools/uvicorn]] — Uvicorn is the ASGI server that opens the port, speaks HTTP, and runs the FastAPI app.
- [[tools/watchfiles]] — watchfiles provides OS-level filesystem change notifications that Uvicorn can use for reload.

## Sources

- [[sources/ahmad-comprehension-debt]] — Ahmad's 2026 arXiv paper on comprehension debt in GenAI-assisted software projects.
- [[sources/al-madi-readability-copilot]] — Al Madi's 2022 ASE paper on readability and visual inspection of Copilot code.
- [[sources/anthropic-claude-code-sandboxing]] — Anthropic engineering post from October 2025 on sandboxing Claude Code beyond permission prompts.
- [[sources/asgi-specification]] — The ASGI specification documentation, cited for the server/application interface.
- [[sources/bai-ai-agents-spend-money]] — Bai et al.'s 2026 arXiv preprint (v2) on token consumption in agentic coding.
- [[sources/barke-grounded-copilot]] — Barke et al.'s 2023 OOPSLA paper on how programmers interact with code-generating models.
- [[sources/chen-agent-generated-tests]] — Chen et al.'s 2026 arXiv preprint (v2) on the value of agent-generated tests.
- [[sources/claude-code-goal]] — Anthropic's Claude Code documentation page on keeping Claude working toward a goal.
- [[sources/claude-code-hooks-guide]] — Anthropic's Claude Code guide to automating actions with hooks.
- [[sources/dipongkor-test-coverage-agentic-prs]] — Dipongkor et al.'s 2026 paper on test coverage of agentic PRs, listed as to appear at ICSME.
- [[sources/fastapi-async-docs]] — FastAPI documentation page on concurrency and async / await.
- [[sources/fastapi-cli-docs]] — FastAPI documentation page on the FastAPI CLI.
- [[sources/fastapi-deployment-docs]] — FastAPI documentation section on deployment.
- [[sources/fastapi-lifespan-events-docs]] — FastAPI documentation page on lifespan events.
- [[sources/fastapi-source-applications]] — FastAPI source file `applications.py` on GitHub (master branch).
- [[sources/ferdowsi-live-programming]] — Ferdowsi et al.'s 2024 CHI paper on validating AI-generated code with live programming.
- [[sources/firecrawl-loop-engineering]] — Firecrawl's June 2026 post asking whether to stop prompting agents and start designing loops.
- [[sources/kilo-what-is-loop-engineering]] — Kilo's June 2026 article on loop engineering and AI feedback loops.
- [[sources/konstantinou-coding-before-testing]] — Konstantinou et al.'s 2026 arXiv preprint on the risk of coding before testing.
- [[sources/kruchten-technical-debt]] — Kruchten et al.'s 2012 IEEE Software article on technical debt.
- [[sources/le-when-names-disappear]] — Le et al.'s 2025 arXiv preprint on identifier obfuscation and LLM code understanding.
- [[sources/li-sting-mutation-regression-suites]] — Li et al.'s 2026 arXiv preprint (STING) on mutation-guided augmentation of regression suites.
- [[sources/mindstudio-what-is-loop-engineering]] — MindStudio's June 2026 explainer on loop engineering for AI coding agents.
- [[sources/openai-codex-agent-skills]] — OpenAI Codex documentation page on Agent Skills.
- [[sources/openai-codex-follow-a-goal]] — OpenAI Codex documentation page on following a goal.
- [[sources/openai-codex-hooks]] — OpenAI Codex documentation page on hooks.
- [[sources/openai-codex-prompting-and-goal-mode]] — OpenAI Codex documentation page on prompting and Goal mode.
- [[sources/openai-codex-sandbox]] — OpenAI Codex documentation page on sandboxing.
- [[sources/orlanski-slopcodebench]] — Orlanski et al.'s 2026 arXiv preprint (v2) introducing SlopCodeBench.
- [[sources/osmani-loop-engineering]] — Addy Osmani's June 2026 post on loop engineering, cited by the blog's loop engineering hype check.
- [[sources/owasp-top-10-agentic-2026]] — OWASP's Top 10 for Agentic Applications for 2026, listed as December 2025.
- [[sources/owasp-top-10-llm]] — OWASP's Top 10 for Large Language Model Applications.
- [[sources/paipuru-codecompass]] — Paipuru's 2026 arXiv preprint CodeCompass on semantic vs structural navigation.
- [[sources/perry-insecure-code-ai-assistants]] — Perry et al.'s 2023 CCS paper on insecure code written with AI assistants.
- [[sources/pydantic-docs]] — The Pydantic documentation site.
- [[sources/qiao-genai-code-comprehension-review]] — Qiao et al.'s 2025 systematic review of GenAI assistants for code comprehension.
- [[sources/risko-cognitive-offloading]] — Risko and Gilbert's 2016 article on cognitive offloading.
- [[sources/rozenblit-illusion-of-explanatory-depth]] — Rozenblit and Keil's 2002 paper on the illusion of explanatory depth.
- [[sources/shinn-reflexion]] — Reflexion paper by Shinn et al., listed as 2023, on language agents with verbal reinforcement learning.
- [[sources/skitka-automation-bias]] — Skitka et al.'s 1999 paper on automation bias in decision-making.
- [[sources/starlette-docs]] — The Starlette documentation site.
- [[sources/starlette-source-applications]] — Starlette source file `applications.py` on GitHub (master branch).
- [[sources/tang-validating-llm-code-eye-tracking]] — Tang et al.'s 2024 VL/HCC eye-tracking study of validating LLM-generated code.
- [[sources/trivedi-code-cleanliness]] — Trivedi and Schmitt's 2026 arXiv preprint on code cleanliness and coding agents.
- [[sources/uv-running-commands-docs]] — uv documentation page on running commands in projects.
- [[sources/uv-working-on-projects-docs]] — uv guide on working on projects.
- [[sources/uvicorn-docs]] — The Uvicorn documentation site.
- [[sources/vaithilingam-expectation-vs-experience]] — Vaithilingam et al.'s 2022 CHI EA paper on the usability of LLM code generation tools.
- [[sources/watchfiles-docs]] — The watchfiles documentation site.
- [[sources/willison-designing-agentic-loops]] — Simon Willison's September 2025 post on designing agentic loops.
- [[sources/yao-react]] — ReAct paper by Yao et al., listed as 2022, on combining reasoning and acting in language models.
- [[sources/zhou-language-agent-tree-search]] — Language Agent Tree Search paper by Zhou et al., listed as 2023.
