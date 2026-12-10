Codex is OpenAI's coding agent, cited for goal mode, skills, hooks, sandboxing, managed worktrees, and cloud containers.

## What it is

The post does not describe Codex directly. It cites OpenAI documentation pages on following a goal, prompting and Goal mode, Agent Skills, Hooks, and Sandbox. ([[posts/hype-check-on-loop-engineering]])

## What the blog says

- Goal mode, skills, and hooks appear among the practices loop engineering matured through. The post names these features generically and does not attribute them to one product in the body. ([[posts/hype-check-on-loop-engineering]])
- Named alongside Claude, Pi, and OpenCode as systems that add internal architecture and failure modes, while the harness determines what they can see and do. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Named among subscriptions companies are said to replace; CodeCompose is contrasted with Claude Code and Codex because it cannot run tests or open patches autonomously. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- In the ChatGPT desktop app, parallel Codex chats can run in managed worktrees, start in detached `HEAD` by default under `$CODEX_HOME/worktrees`, and can later create a branch or hand work back to the local checkout. ([[posts/why-git-worktrees-matter-coding-agents]])
- Codex cloud instead creates a container, checks out the selected revision, runs setup, and executes the agent there, so one product uses different boundaries across interfaces. ([[posts/why-git-worktrees-matter-coding-agents]])
- Codex documentation warns that per-checkout dependencies and caches can consume substantial disk space. ([[posts/why-git-worktrees-matter-coding-agents]])
- Codex local tasks run commands locally by default under platform-specific OS sandbox controls, with a separate approval policy; both are configurable and can be deliberately bypassed, and a local sandbox is not a container or VM. ([[posts/coding-agent-execution-boundaries]])
- Codex cloud uses an OpenAI-managed isolated container with setup, network, secret, and caching policies; setup and agent phases have different access, and "container does not mean absolute containment." ([[posts/coding-agent-execution-boundaries]])
- Outside coding: the author kept 3D printing conversations in a Codex project, whose memory accumulated his setup; he then had Codex interview him about requirements and turned the method into an Agent Skill. See [[concepts/agent-skill]]. ([[posts/ai-agent-3d-printing-creality-k2]])
- Local commands are bounded by a [[concepts/permission-profile]] (built-in `:workspace` or custom under `CODEX_HOME`), an approval policy, and a platform backend: Seatbelt via `sandbox-exec` on macOS, Bubblewrap on Linux, and a transition to MXC on Windows. ([[posts/how-codex-sandboxes-local-commands]])
- Configuration keys: `default_permissions`, `[permissions]`, and legacy `sandbox_mode` / `sandbox_workspace_write`; a loaded `sandbox_mode` can take precedence, and managed requirements can limit profiles. ([[posts/how-codex-sandboxes-local-commands]])
- Codex normally starts local `stdio` MCP servers from `config.toml` outside the shell sandbox; `codex sandbox` can launch a process with an explicit profile. See [[tools/model-context-protocol]]. ([[posts/how-codex-sandboxes-local-commands]])
- The buying guide lists Codex Plus at US$ 20, Pro at US$ 100, US$ 200, or US$ 500 by usage route, and Business from US$ 25 per seat (Standard) or US$ 125 (Premium), with annual equivalents; API usage is a separate billing route. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Codex offers CLI, IDE, app, cloud worktrees, sandboxing, skills, MCP, and subagents, useful for a measurable handoff: implement in one environment, verify independently in another, and leave a clear artifact for review. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Named as an agent that can read files, run commands, use browsers, or call APIs depending on setup, so the same question applies: what can it reach when it makes a mistake? ([[posts/running-a-bot-without-access-to-personal-files]])
- In the software factory tutorial, the Codex GitHub Action runs `codex exec` on a checkout with `sandbox: read-only`, a role prompt file, and an output schema, returning structured file contents as an artifact; a separate job applies and tests them. Codex runs every factory role prompt. ([[posts/software-factory-with-github-actions]])

## Version-specific claims

- The post gives no Codex version or documentation dates. The feature set it cites (goal mode, skills, hooks, sandbox) reflects the docs as of the post's June 2026 date. ([[posts/hype-check-on-loop-engineering]])
- Worktree and cloud behavior as documented when the post's author checked on August 16, 2026. ([[posts/why-git-worktrees-matter-coding-agents]])
- Local sandbox and cloud container behavior as documented on August 15, 2026. The post links Codex docs on learn.chatgpt.com, while earlier posts linked developers.openai.com. ([[posts/coding-agent-execution-boundaries]])
- The post names a Codex "project" feature with memory but gives no version or documentation link. ([[posts/ai-agent-3d-printing-creality-k2]])
- Sandbox, profile, and backend behavior per sources dated November 18-23, 2026, including Codex CLI release 0.171.0 (November 20, 2026). The Windows move to MXC is described as a transition on compatible devices. Legacy `sandbox_mode` settings are on a compatibility path. ([[posts/how-codex-sandboxes-local-commands]])
- Prices, plans, and features as of the post's commercial cutoff, November 25, 2026; the post says to check them at checkout. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- The factory tutorial cites the Codex GitHub Action docs on learn.chatgpt.com without a date; its inputs are as of 2026-11-30. The author notes another provider can replace the OpenAI API key. ([[posts/software-factory-with-github-actions]])

## Related

- [[tools/claude-code]]
- [[concepts/agent-harness]]
- [[concepts/process-sandbox]]
- [[sources/openai-codex-follow-a-goal]]
- [[sources/openai-codex-prompting-and-goal-mode]]
- [[sources/openai-codex-agent-skills]]
- [[sources/openai-codex-hooks]]
- [[sources/openai-codex-sandbox]]
- [[posts/how-to-build-a-reliable-coding-agent-harness]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
- [[concepts/worktree-isolation]]
- [[sources/openai-codex-git-worktrees]]
- [[sources/openai-codex-cloud-environments]]
- [[posts/why-git-worktrees-matter-coding-agents]]
- [[concepts/approval-policy]]
- [[sources/openai-agent-approvals-security]]
- [[posts/coding-agent-execution-boundaries]]
- [[concepts/agent-skill]]
- [[posts/ai-agent-3d-printing-creality-k2]]
- [[tools/chatgpt]]
- [[concepts/permission-profile]]
- [[concepts/process-boundary-inheritance]]
- [[tools/bubblewrap]]
- [[tools/seatbelt]]
- [[tools/microsoft-execution-container]]
- [[tools/model-context-protocol]]
- [[sources/bolin-inside-the-codex-sandbox]]
- [[sources/openai-codex-permissions]]
- [[sources/codex-cli-release-0-171-0]]
- [[posts/how-codex-sandboxes-local-commands]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
- [[concepts/cost-per-accepted-task]]
- [[sources/openai-codex-pricing]]
- [[sources/openai-chatgpt-plus-help]]
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]
- [[posts/running-a-bot-without-access-to-personal-files]]
- [[sources/openai-codex-github-action]]
- [[concepts/software-factory]]
- [[posts/software-factory-with-github-actions]]
