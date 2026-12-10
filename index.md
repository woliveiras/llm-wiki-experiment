# Index

Catalog of every wiki page. Read this first.

## Posts

- [[posts/how-to-build-a-reliable-coding-agent-harness]] — Argues a reliable coding-agent harness must make the repository navigable for agents and move verification into executable, independent, measurable checks.
- [[posts/hype-check-on-loop-engineering]] — Hype check arguing loop engineering is a real but narrower practice than its coverage suggests.
- [[posts/what-happens-when-you-run-uv-run-fastapi-dev]] — Walkthrough of what `uv run fastapi dev` starts, from environment setup through ASGI, auto-reload, and the limits of the dev server.
- [[posts/writing-code-coding-agents-can-navigate]] — Argues navigable code cuts an agent's search and revisits without making it more correct, and turns naming, boundary, and dependency evidence into coding and review rules.
- [[posts/your-code-looks-professional-can-you-explain-it]] — Argues AI-assisted code can look sophisticated while its author lacks understanding, with five questions to test it.

## Concepts

- [[concepts/acceleration-and-exploration]] — Two modes of using a code model: speeding up a known solution, or helping define one.
- [[concepts/agent-navigation]] — How a coding agent finds the full set of files and dependencies a change touches, shaped by repository structure and names.
- [[concepts/agentic-loop]] — A repeated act, observe, and decide cycle that drives an agent toward a goal.
- [[concepts/asgi]] — Contract between an ASGI server and a Python web app: an async callable taking scope, receive, and send.
- [[concepts/auto-reload]] — Dev-server cycle that restarts the whole server process when a watched file changes.
- [[concepts/automation-bias]] — Tendency to lower scrutiny of polished automated output.
- [[concepts/closed-and-open-loops]] — Constrained loops versus exploratory loops, distinguished by verifiability.
- [[concepts/comprehension-debt]] — Gap between what a team knows about its codebase and what it needs to maintain it.
- [[concepts/dev-server-vs-production]] — Why a dev server optimized for fast feedback is not a production setup.
- [[concepts/executable-controls]] — Workflow requirements enforced by gates or state transitions, as opposed to instructions the model is asked to follow.
- [[concepts/harness-engineering]] — The operating environment that makes a coding agent useful, at project level or as the execution and verification system around the model.
- [[concepts/hidden-dependencies]] — Structural dependencies, such as imports, inheritance, instantiation, and registration, that a change needs but text search for the task's words does not reveal.
- [[concepts/illusion-of-explanatory-depth]] — Belief that one understands a mechanism better than one does, until asked to explain it.
- [[concepts/independent-oracle]] — Tests or evaluators that can contradict an implementation because they carry information not drawn from it.
- [[concepts/lifespan-events]] — Startup and shutdown hooks an ASGI app runs once per server process, re-run on every reload.
- [[concepts/longitudinal-erosion]] — Gradual loss of code structure across a sequence of agent changes, measured as complexity, duplication, and verbosity.
- [[concepts/loop-engineering]] — Designing the control system around a coding agent instead of prompting turn by turn.
- [[concepts/loop-failure-modes]] — Recurring ways agent loops fail even when each step looks reasonable.
- [[concepts/maker-checker-verifier]] — Role split for changing, judging, and objectively checking agent output.
- [[concepts/mutation-testing]] — Deliberate code alterations used to check whether a test suite rejects them; surviving alterations show suite gaps.
- [[concepts/proportional-verification]] — Matching verification depth to a change's risk, so routine and critical changes get different gates.
- [[concepts/run-variance]] — Spread in cost and outcome across repeated runs of the same agent task.
- [[concepts/safe-execution]] — Worktrees, sandboxing, and scoped credentials that bound what a loop can touch.
- [[concepts/scale-of-command]] — Seven-level scale from running code to reconstructing it from requirements.
- [[concepts/stop-conditions]] — Checkable rules that end an agent loop: success, failure, budget, or unclear progress.
- [[concepts/subagents]] — A specialized agent for a narrow role, treated as an optional loop component.
- [[concepts/trajectory-telemetry]] — Recorded actions of an agent run (reads, tools, gates, permissions) kept as evidence beyond the final diff.

## Tools

- [[tools/claude-code]] — Anthropic's coding agent, named as the environment for two cited studies.
- [[tools/fastapi]] — Python web framework built on Starlette and Pydantic, with the `fastapi` CLI used for dev and run.
- [[tools/geremmyas]] — The author's GitHub repository named as the planned home for example loops.
- [[tools/github-copilot]] — GitHub's AI coding assistant, the subject of two studies cited by the code-understanding post.
- [[tools/mini-swe-agent]] — Lightweight agent setup named for a SWE-bench agent-generated-tests study.
- [[tools/openhands]] — Agent framework named for a SWE-bench token-consumption study.
- [[tools/pydantic]] — Data validation and serialization library used by FastAPI.
- [[tools/sonarqube]] — Code-quality analysis platform whose violation counts served as clean-code proxies in one study.
- [[tools/starlette]] — Lightweight ASGI web toolkit that FastAPI builds on.
- [[tools/uv]] — Python package and project manager; `uv run` prepares the project environment and runs a command in it.
- [[tools/uvicorn]] — ASGI server that opens the port, parses HTTP, and runs the app.
- [[tools/watchfiles]] — Filesystem change-notification library used for auto-reload.

## Sources

- [[sources/addy-osmani-loop-engineering]] — Osmani, _Loop Engineering_ (June 2026, as listed).
- [[sources/ahmad-comprehension-debt-2026]] — Ahmad, _Comprehension Debt in GenAI-Assisted Software Engineering Projects_ (arXiv 2604.13277, 2026).
- [[sources/al-madi-copilot-readability-2022]] — Al Madi, readability and visual inspection of GitHub Copilot code (ASE 2022).
- [[sources/anthropic-claude-code-goal]] — Anthropic docs on keeping Claude Code working toward a goal.
- [[sources/anthropic-claude-code-hooks]] — Anthropic docs on automating actions with hooks.
- [[sources/anthropic-claude-code-sandboxing]] — Anthropic article on secure, autonomous Claude Code (October 2025, as listed).
- [[sources/asgi-spec]] — ASGI specification, the server and application interface (undated, as listed).
- [[sources/bai-token-consumption-agentic-coding-2026]] — Bai et al., _How Do AI Agents Spend Your Money?_ (arXiv 2604.22750, 2026, as listed).
- [[sources/barke-grounded-copilot-2023]] — Barke et al., _Grounded Copilot_ (OOPSLA 2023).
- [[sources/chen-agent-generated-tests-2026]] — Chen et al., _Rethinking the Value of Agent-Generated Tests_ (arXiv 2602.07900, 2026, as listed).
- [[sources/dipongkor-agentic-pr-coverage-2026]] — Dipongkor et al., _Test Coverage Analysis of Agentic Pull Requests_ (arXiv 2607.18057; to appear at ICSME 2026, as listed).
- [[sources/fastapi-async-docs]] — FastAPI docs on concurrency and async/await.
- [[sources/fastapi-cli-docs]] — FastAPI docs on the FastAPI CLI, `fastapi dev`, and `fastapi run`.
- [[sources/fastapi-deployment-docs]] — FastAPI docs on deployment.
- [[sources/fastapi-lifespan-events]] — FastAPI docs on lifespan startup and shutdown events.
- [[sources/fastapi-source-applications]] — FastAPI source file `applications.py` on GitHub (master branch, as listed).
- [[sources/ferdowsi-live-programming-2024]] — Ferdowsi et al., validating AI-generated code with live programming (CHI 2024).
- [[sources/firecrawl-loop-engineering]] — Firecrawl article on prompting agents versus designing loops (June 2026, as listed).
- [[sources/kilo-what-is-loop-engineering]] — Kilo article on loop engineering and AI feedback loops (June 2026, as listed).
- [[sources/konstantinou-coding-before-testing-2026]] — Konstantinou et al., _On the Risk of Coding Before Testing_ (arXiv 2607.05139, 2026, as listed).
- [[sources/kruchten-technical-debt-2012]] — Kruchten et al., _Technical Debt: From Metaphor to Theory and Practice_ (IEEE Software 2012).
- [[sources/le-when-names-disappear-2025]] — Le et al., _When Names Disappear_ (arXiv 2510.03178, 2025, as listed).
- [[sources/li-regression-suite-mutation-2026]] — Li et al., _Are Benchmark Tests Strong Enough?_ (arXiv 2604.01518, 2026, as listed; the post calls it STING).
- [[sources/mindstudio-what-is-loop-engineering]] — MindStudio article on loop engineering for AI coding agents (June 2026, as listed).
- [[sources/openai-codex-follow-goals]] — OpenAI Codex docs on following a goal.
- [[sources/openai-codex-hooks]] — OpenAI Codex docs on hooks.
- [[sources/openai-codex-prompting]] — OpenAI Codex docs on prompting and goal mode.
- [[sources/openai-codex-sandboxing]] — OpenAI Codex docs on the sandbox.
- [[sources/openai-codex-skills]] — OpenAI Codex docs on Agent Skills.
- [[sources/orlanski-slopcodebench-2026]] — Orlanski et al., _SlopCodeBench_ (arXiv 2603.24755, version 2, 2026, as listed).
- [[sources/owasp-top-10-agentic-applications-2026]] — OWASP Top 10 for Agentic Applications for 2026 (December 2025, as listed).
- [[sources/owasp-top-10-llm-applications]] — OWASP Top 10 for Large Language Model Applications.
- [[sources/paipuru-codecompass-2026]] — Paipuru, _CodeCompass_ (arXiv 2602.20048, 2026, as listed).
- [[sources/perry-insecure-code-ai-assistants-2023]] — Perry et al., _Do Users Write More Insecure Code with AI Assistants?_ (CCS 2023).
- [[sources/pydantic-docs]] — Pydantic documentation for data validation and serialization.
- [[sources/qiao-genai-code-comprehension-review-2025]] — Qiao et al., systematic review of GenAI assistants for code comprehension (TOCE 2025).
- [[sources/risko-cognitive-offloading-2016]] — Risko and Gilbert, _Cognitive Offloading_ (Trends in Cognitive Sciences 2016).
- [[sources/rozenblit-keil-explanatory-depth-2002]] — Rozenblit and Keil, illusion of explanatory depth (Cognitive Science 2002).
- [[sources/shinn-reflexion-2023]] — Shinn et al., Reflexion (arXiv 2303.11366, 2023).
- [[sources/simon-willison-designing-agentic-loops]] — Simon Willison, _Designing agentic loops_ (September 2025, as listed).
- [[sources/skitka-automation-bias-1999]] — Skitka et al., _Does Automation Bias Decision-Making?_ (IJHCS 1999).
- [[sources/starlette-source-applications]] — Starlette source file `applications.py` on GitHub (master branch, as listed).
- [[sources/starlette-website]] — Starlette project website.
- [[sources/tang-eye-tracking-llm-code-2024]] — Tang et al., eye tracking of developers validating LLM-generated code (arXiv 2405.16081, 2024).
- [[sources/trivedi-code-cleanliness-2026]] — Trivedi and Schmitt, _Does Code Cleanliness Affect Coding Agents?_ (arXiv 2605.20049, 2026, as listed).
- [[sources/uv-projects-guide]] — uv guide on working on projects, `pyproject.toml`, and the lockfile.
- [[sources/uv-run-docs]] — uv docs on running commands in projects.
- [[sources/uvicorn-docs]] — Uvicorn documentation.
- [[sources/vaithilingam-expectation-vs-experience-2022]] — Vaithilingam et al., usability of LLM code generation tools (CHI EA 2022).
- [[sources/watchfiles-docs]] — watchfiles project documentation.
- [[sources/yao-react-2022]] — Yao et al., ReAct (arXiv 2210.03629, 2022).
- [[sources/zhou-lats-2023]] — Zhou et al., Language Agent Tree Search (arXiv 2310.04406, 2023).
