Proportional verification matches the depth of checks to the risk of a change, so routine work and critical work receive different gates.

## Definition

The post's principle: apply verification layers by risk, not uniformly. Its verification stack lists specification-derived acceptance criteria, public and protected tests, changed-code coverage, property-based scenarios, mutation testing, contract and integration tests, an independent evaluator, and risk-based human review. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

## What the blog says

- A documentation correction, an authentication change, a schema migration, a private refactor, and a public API change do not need the same controls. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- The post suggests classifying changes by architectural reach, data and security risk, external contracts, migrations, reversibility, observability, and blast radius. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Deterministic gates should cover the checks each risk class requires: formatting, build, type checking, linting, regression tests, coverage, static analysis, security and dependency scanning, secret detection, compatibility, schemas, migrations, and policy. Each gate should produce an explicit, reproducible result. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Human review should follow risk, especially for architecture, security, privacy, migrations, financial behavior, legal constraints, irreversible operations, public APIs, and production incidents. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Name the claim before choosing evidence. For a duplicate-charge fix, "check whether two simultaneous requests can still produce two charges" points to a concrete test, inspection, or observation. The right evidence depends on that claim. ([[posts/human-approval-agent-workflows-evidence]])

## Tensions and open questions

> Maintainer note: The routine, significant, and critical levels are the post's own taxonomy. The post says no cited paper tested it.

> Maintainer note: The post does not say how a team should decide which tier a change belongs to when the risk factors conflict. Not verified.

> Maintainer note: The gate list overlaps with the deterministic-checks-first rule in [[concepts/maker-checker-verifier]]. The two posts do not cross-reference each other.

## Related

- [[concepts/independent-oracle]]
- [[concepts/mutation-testing]]
- [[concepts/executable-controls]]
- [[concepts/maker-checker-verifier]]
- [[posts/how-to-build-a-reliable-coding-agent-harness]]
- [[posts/human-approval-agent-workflows-evidence]]
