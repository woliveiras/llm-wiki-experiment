Least-privilege credentials give an agent loop only the access its task needs.

## Definition

Scoping tokens and accounts to the minimum repositories, actions, and budgets a loop requires. ([[posts/hype-check-on-loop-engineering]])

## What the blog says

- Credentials are the third safety boundary for loops. Do not hand out broad credentials for convenience. ([[posts/hype-check-on-loop-engineering]])
- Examples: a GitHub token scoped to one repo, a test cloud account with temporary credentials, low budget, and deny rules for destructive operations, and no registry publish rights unless publishing is the goal. ([[posts/hype-check-on-loop-engineering]])
- The security model should match the task. A documentation freshness loop does not need production database access. ([[posts/hype-check-on-loop-engineering]])
- "Permission mismatch" is one of the post's [[concepts/loop-failure-modes]]. ([[posts/hype-check-on-loop-engineering]])

## Tensions and open questions

None recorded yet.

## Related

- [[concepts/process-sandbox]]
- [[concepts/worktree-isolation]]
- [[concepts/prompt-injection]]
- [[sources/owasp-top-10-agentic-2026]]
