Progressive rollout starts an agent automation in report-only mode and grants each additional permission only after measured pilot results pass an exit gate.

## Definition

"Start in report-only mode and earn each additional permission through measured pilot results." ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])

## What the blog says

- Six phases with exit gates: 0 preparation (a known Sentry issue points to the correct code); 1 report-only (at least 70% of candidates judged investigable); 2 approved investigation (at least 60% evidence-based and useful); 3 approved draft PR (at least 60% pass CI within one correction round); 4 automatic drafts for allowlisted classes, which skip the pre-investigation gate but not review; 5 a shared workflow after two stable consumers, versioned and pinned. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Run two report-only weeks before assigning anything to the agent, comparing each shortlist with the manual choice. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Expect many no-op runs; finding nothing safe is better than creating work to keep the agent busy, and "a week with no safe candidate is still a successful run." ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- When a stop condition appears, return to report-only mode while the team reviews it. See [[concepts/loop-stop-conditions]]. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Keep the workflow repository-local during the pilot; extract a reusable workflow only after two repositories share a stable contract. Do not build a central agent platform before repository-local automation proves useful. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- If symbolication is broken, ownership is ambiguous, or no non-personal read-only credential exists, fix those foundations before adding an agent. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- When a fix is correct but a failure would affect many people, the human decision may be about a gradual rollout rather than the code; release conditions, rollout scope, rollback, and failure detection are a pre-release intervention point. See [[concepts/intervention-points]]. ([[posts/human-approval-agent-workflows-evidence]])
- The software factory post advises starting with one bounded workflow on the existing CI and test suite, then expanding one adjacent stage at a time, adding cost and responsibility only after it shows what it automates and detects. ([[posts/software-factory-with-github-actions]])
- The autonomy post's rollout: historical or synthetic cases, then running beside the live workflow with proposed actions recorded, then a small live share after checking outcomes, with an independent switch that disables only the newly granted action. ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## Tensions and open questions

> Maintainer note: the thresholds (70%, 60%, two stable consumers) are proposed targets for a hypothetical pilot, not measured results.

> Maintainer note: the "stop where ownership costs more than it returns" staging in [[concepts/control-plane-ownership]] is a similar earn-it-in-stages idea at company scale. Neither post links the other.

## Related

- [[concepts/loop-metrics]]
- [[concepts/loop-stop-conditions]]
- [[concepts/control-and-execution-planes]]
- [[concepts/deterministic-selection]]
- [[posts/automating-weekly-sentry-triage-github-actions-copilot]]
- [[concepts/intervention-points]]
- [[posts/human-approval-agent-workflows-evidence]]
- [[concepts/software-factory]]
- [[posts/software-factory-with-github-actions]]
- [[concepts/agent-autonomy]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
