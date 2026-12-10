Least-privilege credentials give an agent loop only the access its task needs.

## Definition

Scoping tokens and accounts to the minimum repositories, actions, and budgets a loop requires. ([[posts/hype-check-on-loop-engineering]])

## What the blog says

- Credentials are the third safety boundary for loops. Do not hand out broad credentials for convenience. ([[posts/hype-check-on-loop-engineering]])
- Examples: a GitHub token scoped to one repo, a test cloud account with temporary credentials, low budget, and deny rules for destructive operations, and no registry publish rights unless publishing is the goal. ([[posts/hype-check-on-loop-engineering]])
- The security model should match the task. A documentation freshness loop does not need production database access. ([[posts/hype-check-on-loop-engineering]])
- "Permission mismatch" is one of the post's [[concepts/loop-failure-modes]]. ([[posts/hype-check-on-loop-engineering]])
- In an internal platform, each tool call needs an attributable identity and least-privilege scope; MCP standardizes tools but does not authorize them. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Cloudflare keeps provider API keys off developer machines: a proxy injects a server-side credential after validating a short-lived employee token. See [[concepts/internal-ai-gateway]]. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Worktrees do not isolate credentials; scoped credentials and network policy are a separate layer, and "production access is an authority problem, not a Git-layout problem." ([[posts/why-git-worktrees-matter-coding-agents]])
- Copying ignored `.env` files into worktrees (for example via `.worktreeinclude`) "is not a security control"; prefer generated non-production config, short-lived credentials, and explicit setup scripts. ([[posts/why-git-worktrees-matter-coding-agents]])
- Authority control is one of four safety goals: local isolation should not be bypassed by broad credentials or control-plane access. If two agents share cloud credentials, "even perfect local process isolation" does not separate their authority. ([[posts/coding-agent-execution-boundaries]])
- Forwarded credentials are still authority: `~/.ssh` mounts expose keys, SSH-agent forwarding lets code authenticate as the user, and Dev Container tooling can reuse Git credential helpers. See [[concepts/boundary-collapse]]. ([[posts/coding-agent-execution-boundaries]])
- Prefer short-lived, task-scoped development credentials, do not load production authority into a local agent environment by default, and require approval for destructive or externally visible actions. ([[posts/coding-agent-execution-boundaries]])
- "External authority can bypass every local filesystem boundary"; stronger local isolation does not authorize broader external access. ([[posts/coding-agent-execution-boundaries]])
- Separate credentials by consumer: one Sentry Organization Token with `event:read` for the Actions selector and another for Copilot's MCP server, so either can be rotated or revoked without disrupting the other. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Do not use a personal token for a scheduled job, which should "survive personnel and access changes"; do not add write scopes to get past setup; do not reuse package-publication, release, or deployment tokens. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Prefer one human click (manual assignment to Copilot) over maintaining a broad personal access token to automate the handoff. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Authenticated browser sessions carry permissions beyond a password: a profile signed into email can read messages, change settings, or send requests as the user, and a password manager does not remove that session. Use a dedicated test account instead. ([[posts/running-a-bot-without-access-to-personal-files]])
- A token scoped to read one repository supports a review; a write token gives a mistaken command remote side effects. Account permissions still apply inside a VM. ([[posts/running-a-bot-without-access-to-personal-files]])
- For a personal-laptop agent: dedicated test accounts for the agent platform and model provider, no personal connectors, and revoke grants and API keys at cleanup because deleting the VM cannot. ([[posts/running-a-bot-without-access-to-personal-files]])
- The software factory gives write authority to a GitHub App (an identity distinct from the maintainer's account) and only the publish job obtains its token; the Codex step runs with a read-only sandbox and tests run in a network-disabled container. ([[posts/software-factory-with-github-actions]])
- Put authorization in the service that reads the record or commits the action, using the authenticated identity and the actual resource; an order ID supplied in conversation carries no authority. A credential that can refund all orders expands authority regardless of the model. ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## Tensions and open questions

> Maintainer note: the hype check scopes credentials per loop; the platform post scopes them per employee identity and per tool call through central policy. The two are compatible but operate at different layers.

> Maintainer note: the laptop-agent post extends authority from tokens and SSH credentials (earlier posts) to signed-in browser sessions.

## Related

- [[concepts/process-sandbox]]
- [[concepts/worktree-isolation]]
- [[concepts/prompt-injection]]
- [[sources/owasp-top-10-agentic-2026]]
- [[concepts/internal-ai-gateway]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
- [[concepts/isolation-boundaries]]
- [[posts/why-git-worktrees-matter-coding-agents]]
- [[concepts/boundary-collapse]]
- [[concepts/approval-policy]]
- [[concepts/task-specific-service-resources]]
- [[sources/github-ssh-agent-forwarding]]
- [[posts/coding-agent-execution-boundaries]]
- [[tools/sentry]]
- [[posts/automating-weekly-sentry-triage-github-actions-copilot]]
- [[tools/model-context-protocol]]
- [[concepts/permission-profile]]
- [[tools/openbot]]
- [[sources/owasp-llm06-excessive-agency]]
- [[posts/running-a-bot-without-access-to-personal-files]]
- [[concepts/software-factory]]
- [[posts/software-factory-with-github-actions]]
- [[concepts/agent-autonomy]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
