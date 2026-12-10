A software factory is a repeatable path from a work request to a verified change, in which agents handle judgment steps inside controls that the workflow sets.

## Definition

The post's working definition: a workflow that defines what starts the work, who authorizes it, where it runs, which checks must pass, and what evidence reaches a maintainer. Coding agents do the judgment work, and GitHub objects carry the work from step to step. ([[posts/software-factory-with-github-actions]])

The post separates the term from two neighbors. A factory is not an agent alone, because a prompt that edits a repository lacks defined inputs, permissions, verification, and human control. It is also not CI with an agent attached, because CI answers only whether checks pass. ([[posts/software-factory-with-github-actions]])

## What the blog says

- A factory's responsibilities include triage, creating a proposal, obtaining review, repairing a specific failure, documenting the result, and escalating incidents. ([[posts/software-factory-with-github-actions]])
- The workflow governs what the agent may see, read, write, and publish. The maintainer still owns the merge decision. ([[posts/software-factory-with-github-actions]])
- GitHub records the issue, branch, commits, checks, and pull request as one auditable chain. ([[posts/software-factory-with-github-actions]])
- The post's example is one repository, a Go todo API, and a single maintainer who releases issues and merges changes. ([[posts/software-factory-with-github-actions]])
- The post's advice for adoption: start from the existing CI and test suite, move one issue through the factory, and measure whether the proposed change needs less human rework. ([[posts/software-factory-with-github-actions]])

## Tensions and open questions

> Maintainer note: The post gives its own definition and does not compare it with the Warp, SonarSource, or Osmani articles it lists in References. Those articles define the term in their own ways. The wiki has not read them, so it does not compare definitions.

> Maintainer note: The adoption criterion (less rework, not faster code) is the post's proposal. The post reports no measured rework or cost figures.

- The post does not say how much human review time a factory run needs in practice. Not verified.

## Related

- [[concepts/maker-checker-verifier]]
- [[concepts/human-authorization-gate]]
- [[concepts/executable-controls]]
- [[concepts/evidence-bound-repair]]
- [[concepts/loop-engineering]]
- [[posts/software-factory-with-github-actions]]
- [[tools/github-software-factory]]
