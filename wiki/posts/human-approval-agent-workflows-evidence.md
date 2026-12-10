An evidence review (2026-10-22) of what studies show about per-action approval, risk-based escalation, and where developer intervention in agent workflows can change outcomes.

## Claim

Counting how often a system asks a person for approval says nothing about whether that person can spot a problem, make a relevant decision, or change what happens next. The cited studies do not show that per-action approval or risk-based escalation is better in general, and none compares them on real software development tasks. The author proposes starting from the specific decision that needs to be made and the evidence that would verify it, as a proposal to evaluate rather than a validated checklist. ([[posts/human-approval-agent-workflows-evidence]])

## Key points

- A continuation of the author's post on code review in the AI era, starting from review volume he could no longer handle while using agents to write, review, and monitor code. ([[posts/human-approval-agent-workflows-evidence]])
- Worked example (hypothetical): an agent fixes a double-charge bug, writes tests, passes CI, and gets another agent's approval. That sequence alone does not show the fix is safe; the open questions point to intervention before implementation, at the tests and evidence, or at a gradual rollout. ([[posts/human-approval-agent-workflows-evidence]])
- "An approval button records a decision"; it does not say what was checked or what evidence supported it. ([[posts/human-approval-agent-workflows-evidence]])
- Separates approval for every action, risk-based escalation, and plan approval, and separates all three from a permission policy (allow, block, ask). See [[concepts/human-oversight-strategies]]. ([[posts/human-approval-agent-workflows-evidence]])
- Chen et al. (48 participants, computer-use navigation tasks): per-action approval and risk-based escalation had the same uncorrected-failure rate, 64.6%. Planning conditions had fewer problematic actions, but the approved plan also entered the agent's instructions. No fully autonomous condition; not software development. Across all strategies, participants blocked 29 of 138 problematic actions that reached execution. ([[posts/human-approval-agent-workflows-evidence]])
- Yan (113 non-professional participants, simulated personal tasks): user-authored rules cut average approval requests from 18 to 10.9 without a reliable cut in total intervention time once rule setup was counted, and blocked 20.1 percentage points fewer out-of-scope actions than per-action approval (95% CI −32.1 to −8.1). 81.4% of rules chose "ask." ([[posts/human-approval-agent-workflows-evidence]])
- Yu et al. (11,429 reviews of agent pull requests by 400 reviewers): approval rate rose from 30.1% to 36.8% and comments fell with experience, which the authors read as consistent with habituation. The study does not measure review time or code quality. See [[concepts/approval-habituation]]. ([[posts/human-approval-agent-workflows-evidence]])
- Industry evidence: OpenAI's auto-review evaluation covers one escalation control in company-chosen tests; Anthropic telemetry associates more agent experience with both more auto-approvals and more interruptions. Neither shows which policy produces better outcomes. ([[posts/human-approval-agent-workflows-evidence]])
- Adopting a configuration because it seems reasonable is an engineering decision; calling it validated is a claim about evidence. ([[posts/human-approval-agent-workflows-evidence]])
- Uses Park et al.'s activities around delegation (planning, monitoring, reviewing, manual correction, updating agent resources) and maps developer decisions to five workflow points. See [[concepts/intervention-points]]. ([[posts/human-approval-agent-workflows-evidence]])
- Separates execution, authority, and accountability. See [[concepts/execution-authority-accountability]]. ([[posts/human-approval-agent-workflows-evidence]])
- Proposed interrupt criteria: a change in scope, access to data outside the task, a request for more permission, or inability to verify an important condition. ([[posts/human-approval-agent-workflows-evidence]])
- To compare approaches, look at active work time, unnoticed errors, rework, and recovery ability; approved PRs or time to integration alone do not answer quality and effort questions. Fewer requests can just move effort to after release. ([[posts/human-approval-agent-workflows-evidence]])
- Open questions: no direct comparison in real software tasks; how repeated use changes review; which decisions can be reused; how a team learns its escalation mechanism misses the cases it should catch. ([[posts/human-approval-agent-workflows-evidence]])

## Concepts and tools

- [[concepts/human-oversight-strategies]]
- [[concepts/approval-policy]]
- [[concepts/approval-habituation]]
- [[concepts/intervention-points]]
- [[concepts/execution-authority-accountability]]
- [[concepts/automation-bias]]
- [[concepts/proportional-verification]]
- [[concepts/progressive-rollout]]
- [[concepts/loop-stop-conditions]]
- [[concepts/loop-metrics]]
- [[concepts/maker-checker-verifier]]

## External sources cited

- [[sources/chen-human-oversight-computer-use-agents]]
- [[sources/yan-user-authored-permission-policies]]
- [[sources/yu-habituation-at-the-gate]]
- [[sources/park-work-behind-delegation]]
- [[sources/openai-auto-review-agent-actions]]
- [[sources/anthropic-measuring-agent-autonomy]]

> Maintainer note: all six references are linked inline next to their claims and repeated under References with editorial status (two preprints with no venue, one accepted at a KDD 2026 workshop, one under review, two industry publications). The post names no tool or product, so no tool pages are linked.

## Related posts

- Not ingested: code-review-in-the-ai-era-we-need-to-change, linked in the opening as the post this one continues (risk-based reviews, specifications, architecture documentation). ([[posts/human-approval-agent-workflows-evidence]])
- [[posts/automating-weekly-sentry-triage-github-actions-copilot]] — a concrete design with task-level human approval before delegation, unchanged merge review, and a staged rollout; this post questions what such approvals actually verify. (maintainer link; neither post links the other)
- [[posts/coding-agent-execution-boundaries]] — also separates permission from other controls and treats approval as a decision boundary. (maintainer link; neither post links the other)
- [[posts/how-to-build-a-reliable-coding-agent-harness]] — proposes risk-based human review as one verification layer; this post finds no evidence yet that risk-based escalation is better than per-action approval. (maintainer link; neither post links the other)
- [[posts/your-code-looks-professional-can-you-explain-it]] — automation bias and lower scrutiny of polished output, close to this post's habituation finding. (maintainer link; neither post links the other)
- [[posts/intention-is-all-you-need]] — a later evidence-careful essay that also separates what studies measure from what they are cited for. (maintainer link; neither post links the other)
- [[posts/how-codex-sandboxes-local-commands]] — separates Codex's approval policy from the permission profile that limits what a process can do. (maintainer link; neither post links the other)
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]] — a later buying guide that links this post for the supervision problem and counts review time in the cost of an accepted task. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- [[posts/software-factory-with-github-actions]] — links this post for deciding what to inspect before approving an agent's change; this post does not link back. ([[posts/software-factory-with-github-actions]])

> Maintainer note: the post refers to "the previous article" describing architecture documentation and specifications. That is probably the code-review post, not an ingested one; the link to [[concepts/spec-driven-development]] would be my inference, so I did not add it.
- [[posts/how-much-autonomy-should-an-ai-agent-have]] — a later design guide that turns "start from the decision" into a delegation contract and runtime states. (maintainer link; neither post links the other)
