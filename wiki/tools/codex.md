Codex is OpenAI's coding agent, which the post cites for worktree-managed desktop chats and a container-based cloud product.

## What it is

OpenAI's coding agent, named by the post in two interfaces: Codex in the ChatGPT desktop app and Codex cloud. The post describes their behavior from OpenAI's documentation. ([[posts/why-git-worktrees-matter-coding-agents]])

## What the blog says

- Parallel Codex chats in the desktop app can run in managed Git worktrees. These start detached by default, and Codex can later create a branch or hand the work back to the local checkout. ([[posts/why-git-worktrees-matter-coding-agents]], [[sources/openai-codex-worktrees]])
- The managed worktrees are stored under `$CODEX_HOME/worktrees`. ([[posts/why-git-worktrees-matter-coding-agents]], [[sources/openai-codex-worktrees]])
- OpenAI's documentation warns that per-checkout dependencies and caches can use substantial disk space. ([[posts/why-git-worktrees-matter-coding-agents]], [[sources/openai-codex-worktrees]])
- Codex cloud creates a container, checks out the selected repository revision, runs setup, and then runs the agent there. ([[posts/why-git-worktrees-matter-coding-agents]], [[sources/openai-codex-cloud-environments]])
- The post uses Codex to show that one product can use different isolation boundaries across interfaces. ([[posts/why-git-worktrees-matter-coding-agents]])
- The author used Codex for 3D printing help. He first kept his printer, filament, and software details in a Codex project, then had Codex interview him to set the scope of an Agent Skill. The post does not say which Codex interface he used. ([[posts/ai-agent-3d-printing-creality-k2]], [[tools/k2-3d-printing-skill]])

- Codex local tasks run commands locally under platform-specific OS sandbox controls, with a separate approval policy. The post says both can be configured or deliberately bypassed, and that a local sandbox is not a container or VM. ([[posts/coding-agent-execution-boundaries]], [[sources/openai-codex-sandboxing]])
- Codex cloud runs in an OpenAI-managed isolated container with setup, network, secret, and caching policies. Setup and agent phases have different access. ([[posts/coding-agent-execution-boundaries]], [[sources/openai-codex-cloud-environments]])
- Local commands run under a permission profile, an approval policy, and a platform backend. The profile limits what the process can access, and the approval policy decides whether an action is authorized. ([[posts/how-codex-sandboxes-local-commands]], [[concepts/permission-profile]])
- On macOS, Codex turns the profile into a Seatbelt policy and runs the command through `sandbox-exec`. On Linux, it uses Bubblewrap, and on Windows it describes a move to Microsoft eXecution Container (MXC) on compatible devices. ([[posts/how-codex-sandboxes-local-commands]], [[tools/bubblewrap]])
- The sandbox applies to the launched process and its descendants. Editors, terminals, long-running services, and local `stdio` MCP servers run outside the shell sandbox unless they are launched inside it. ([[posts/how-codex-sandboxes-local-commands]], [[concepts/process-scoped-sandbox]])
- `default_permissions` selects a profile, and `[permissions]` defines custom profiles. `CODEX_HOME` defines the configuration directory. ([[posts/how-codex-sandboxes-local-commands]])
- The cost post gives Codex plans as Plus at US$ 20, and Pro at US$ 100, US$ 200, or US$ 500 by usage route. Business starts at US$ 25 per seat (Standard) or US$ 125 (Premium), with annual equivalents. API usage is billed separately. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]], [[sources/openai-chatgpt-pricing]])
- The post names Codex among agents that can read files, run commands, use browsers, or call APIs, depending on setup. It does not check Codex's current defaults. ([[posts/running-a-bot-without-access-to-personal-files]])
- In the software-factory tutorial, Codex runs through the Codex GitHub Action to answer each role prompt. The post's workflow runs it on a checkout in a read-only sandbox and expects output that matches a JSON schema. A separate job applies and tests the result. ([[posts/software-factory-with-github-actions]], [[sources/openai-codex-github-action]])

## Version-specific claims

- Plan prices are as the cost post documented them on November 25, 2026. Not verified.

- The execution-model bullets above are the post's reading of OpenAI's documentation as checked on August 15, 2026. The post gives no product version.
- The worktree and cloud-container behavior above is as the post documented it on August 16, 2026. The post gives no product version. Product behavior may have changed since.
- The Seatbelt, Bubblewrap, MXC, and config-precedence claims above come from the sandbox post dated 2026-11-23. It cites Codex CLI release `rust-v0.171.0` (November 20, 2026) in its References, but ties no body claim to that release, and it gives no product version. ([[posts/how-codex-sandboxes-local-commands]], [[sources/openai-codex-release-0-171-0]])

> Maintainer note: This wiki also holds OpenAI's sandbox documentation ([[sources/openai-codex-sandboxing]]). The worktree post does not discuss the sandbox, and it does not say whether a worktree-managed chat runs in that sandbox. That is not determined.

> Maintainer note: The sandbox post ([[posts/how-codex-sandboxes-local-commands]]) also leaves this open. It covers local commands only and does not discuss Codex cloud or worktree-managed chats.

> Maintainer note: The factory post names the Codex GitHub Action and its read-only sandbox. It does not say whether that sandbox matches the local CLI sandbox described in [[sources/openai-codex-sandboxing]]. Not determined.

## Related

- [[posts/coding-agent-execution-boundaries]]
- [[tools/claude-code]]
- [[tools/cursor]]
- [[tools/github-copilot]]
- [[tools/git]]
- [[concepts/isolation-boundaries]]
- [[sources/openai-codex-sandboxing]]
- [[posts/how-codex-sandboxes-local-commands]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
- [[concepts/permission-profile]]
- [[concepts/process-scoped-sandbox]]
- [[tools/bubblewrap]]
- [[posts/why-git-worktrees-matter-coding-agents]]
- [[posts/ai-agent-3d-printing-creality-k2]]
- [[tools/k2-3d-printing-skill]]
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]
- [[posts/running-a-bot-without-access-to-personal-files]]
- [[posts/software-factory-with-github-actions]]
- [[tools/github-software-factory]]

