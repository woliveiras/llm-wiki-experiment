Proportional verification applies more or fewer verification layers to a change depending on its risk.

## Definition

A green suite shows the patch passed existing checks; a reliable harness also asks whether those checks can reject credible wrong behavior, and scales the checks by risk. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

## What the blog says

- The proposed stack has nine layers: specification-derived acceptance criteria, public tests, protected or hidden tests, changed-code and error-path coverage, property-based scenarios, mutation testing and semantic variants, contract and integration tests, an independent evaluator, and risk-based human review. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- A documentation fix, authentication change, schema migration, private refactor, and public API change do not need the same controls. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- A practical classification might use routine, significant, and critical levels, based on architectural reach, data and security risk, external contracts, migrations, reversibility, observability, and blast radius. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- In the reference architecture, task normalization assigns a risk class that selects the gates. Human review follows risk, especially for architecture, security, privacy, migrations, financial behavior, legal constraints, irreversible operations, and public APIs. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Every layer adds latency, cost, false positives, and maintenance, so enforcement should stay proportional to risk. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- The evidence post found no study directly comparing per-action approval with risk-based escalation on real software tasks; escalation's value depends on what identifies an exception. See [[concepts/human-oversight-strategies]]. ([[posts/human-approval-agent-workflows-evidence]])
- "The right evidence depends on the claim we need to verify": a concurrent-request test, code inspection, or observing the system. ([[posts/human-approval-agent-workflows-evidence]])

## Tensions and open questions

- No cited paper tested the three-level taxonomy; the post calls it an engineering mechanism. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

## Related

- [[concepts/independent-test-oracle]]
- [[concepts/diff-coverage]]
- [[concepts/executable-controls]]
- [[concepts/maker-checker-verifier]]
- [[concepts/harness-evaluation]]
- [[concepts/human-oversight-strategies]]
- [[posts/human-approval-agent-workflows-evidence]]
