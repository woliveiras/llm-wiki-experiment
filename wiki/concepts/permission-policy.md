A rule set that allows, blocks, or asks for confirmation on agent actions.

## Definition

A policy can allow an action, block it, or ask for confirmation; on its own it does not explain how the system decides which actions need approval ([[posts/human-approval-agent-workflows-evidence]]).

## What the blog says

- The post says not to confuse a permission policy with risk-based escalation ([[posts/human-approval-agent-workflows-evidence]]).
- In Yan's study, user-authored rules cut average approval requests from 18 to 10.9 without a reliable reduction in total intervention time once rule-configuration time was counted ([[posts/human-approval-agent-workflows-evidence]]).
- Participants chose "ask" in 81.4% of their rules ([[posts/human-approval-agent-workflows-evidence]]).
- Fewer requests alone do not show that a policy reduces work or protects better ([[posts/human-approval-agent-workflows-evidence]]).
- A delegation contract states allowed actions, approvals, limits, and stop conditions as rules the application enforces, with authorization in the owning service ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

## Tensions and open questions

- Results describe specific models, broad rules, simulated tasks, and non-professional participants; the post says they do not prove exception-based oversight is generally worse ([[posts/human-approval-agent-workflows-evidence]]).

## Related

> Maintainer note: Codex splits these layers: an [[concepts/approval-policy]] decides whether an action is authorized now, and a [[concepts/permission-profile]] decides what the OS sandbox permits ([[posts/how-codex-sandboxes-local-commands]]). Codex's approval policy is closer to this page's allow/ask idea; whether Codex also has rule-level "block" outcomes is not stated.

> Maintainer note: [[concepts/process-sandbox]] uses "policy" for OS-level rules the kernel enforces on a process ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]). That is a lower layer than the agent-level allow/block/ask rules here; the Codex post connects them for one product (see note above).

- [[concepts/process-sandbox]]
- [[concepts/approval-policy]]
- [[concepts/permission-profile]]
- [[concepts/risk-based-escalation]]
- [[concepts/per-action-approval]]
- [[concepts/human-oversight-of-agents]]
- [[sources/yan-2026-user-authored-permission-policies]]
- [[posts/human-approval-agent-workflows-evidence]]
- [[concepts/delegation-contract]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
