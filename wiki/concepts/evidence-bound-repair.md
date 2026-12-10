An evidence-bound repair is a single, scoped attempt to fix one recorded failure, allowed only when the evidence matches the current commit and the write scope leaves out the tests and workflows that produced it.

## Definition

A repair step that starts from one recorded failure or review finding on a named commit, runs under an explicit opt-in, is limited in how many times it runs per pull request, and writes only to allowed files. The post's version allows one automatic attempt per PR. ([[posts/software-factory-with-github-actions]])

## What the blog says

- Repair runs only after a maintainer with write access applies the `agent-repair` label to an open factory pull request. ([[posts/software-factory-with-github-actions]])
- The trigger is either a failed Go check, or an actionable Code Review finding on a commit whose CI has passed. ([[posts/software-factory-with-github-actions]])
- The workflow records one completed automatic attempt per PR. ([[posts/software-factory-with-github-actions]])
- Repairs can edit existing Go implementation files. The existing tests and workflows stay outside repair scope. ([[posts/software-factory-with-github-actions]])
- If the evidence does not match the current commit, or the repair fails, the decision returns to the maintainer. ([[posts/software-factory-with-github-actions]])
- A successful repair adds a commit to the same branch, which starts CI and review again. ([[posts/software-factory-with-github-actions]])
- In the recorded CI-failure test, a seeded status change made `TestLifecycle` fail on HTTP `201`. In the recorded review test, a seeded JSON value flagged by review was repaired. In both, the repair changed only the health handler, and CI passed on the new commit. ([[posts/software-factory-with-github-actions]], [[sources/github-software-factory-pr-8-review-repair]], [[sources/github-software-factory-pr-9-check-repair]])

## Tensions and open questions

> Maintainer note: The post does not say whether the write scope is enforced by the workflow, for example by a path check, or only requested in the repair prompt. Not determined.

> Maintainer note: The review-driven trigger depends on a model's finding. The post notes that the reviewer may miss a second regression. A repair can therefore fix the wrong thing, and the post leaves that to the maintainer.

> Maintainer note: Both test cases were seeded by the author. They show that the path works, not how often real failures repair successfully.

- The post does not say what happens when the label is applied again after the one attempt is used. Not determined.

## Related

- [[concepts/stop-conditions]]
- [[concepts/maker-checker-verifier]]
- [[concepts/independent-oracle]]
- [[concepts/executable-controls]]
- [[concepts/human-authorization-gate]]
- [[posts/software-factory-with-github-actions]]
- [[tools/github-actions]]
