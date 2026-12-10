A case study (2026-08-31), titled "How We Turned 636 Code Clones into Solid Architecture," on classifying every jscpd clone in a monorepo and giving shared rules a canonical owner instead of abstracting all duplication.

## Claim

A clone report finds similar code but cannot say who should own a rule, so each clone group needs a decision about where its responsibility should live, and sometimes the answer is to leave it where it is. The team went from 636 to 168 production clones, each remaining one classified and justified; zero "would have been a worse result." The closing rule: share only what truly changes for the same reason. ([[posts/turning-unknown-duplication-into-solid-architecture]])

## Key points

- Setting: the monorepo from the author's earlier post on joining a vibecoded project, with web and mobile apps, shared packages, APIs, and operational scripts. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- The obvious fix (extract functions, add parameters until the report looks better) was rejected because similar code across those places does not always carry the same responsibility. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- Each clone group got one of four outcomes: canonical owner, intentional duplication, accepted boilerplate, or false positive. "Review later" was not allowed. See [[concepts/intentional-duplication]] and [[concepts/canonical-owner]]. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- First iteration made the report trustworthy: the initial scope mixed production code, tests, and a patch-carrying script. The corrected command was documented and frozen, including its exclusions, so the graph could not improve by excluding another directory. See [[tools/jscpd]]. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- Corrected baseline: 636 clones, 15,887 duplicated lines across 144,979 lines, a 10.95% duplication ratio. The post says this percentage was a reason to investigate, not a target for how much code should move. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- The jscpd JSON fed a versioned Markdown inventory recording paths, domain, responsibility, risk, and decision per group; making a clone vanish from the total was not enough. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- Five questions per group, including whether a rule change would require editing every copy and whether extraction reduces how many facts the caller needs to know. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- Zod schemas: 14 clones between the web app and the package that owned shared validation contracts; missing contracts moved to the package, web copies removed, thin reexports left as temporary facades. 223 package tests and 28 web-specific tests passed before the next report showed 14 fewer clones. See [[tools/zod]]. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- API work extracted clinic-context resolution, document loading, and shared data preparation, but kept authentication, role checks, rate limits, mutations, and response details in route handlers so they stay auditable. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- Tests were excluded from the metric but decided which copy was correct: a package that looked like the natural owner had fallen behind the web version, and a test of the expected behavior failed against it until the package was updated. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- Each batch covered one related family and ran focused tests, type checking, linting, and dependency-boundary checks before regenerating the report; small commits kept bad decisions revertible. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- Coding agents did the repetitive work (walking the report, finding consumers, comparing copies, migrating imports, writing focused tests, keeping the inventory aligned) without owning the decision. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- The author would not trust an agent prompted to "remove all duplication": it can produce generic helpers, option-heavy components, or functions that hide authorization logic. A specification constrained each group: compatible contracts, no silent move of `clinic_id` and Row Level Security isolation into shared helpers, application and package boundaries intact. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- The remaining 168 clones include mobile screens with their own state and navigation, auth forms with different destinations, API guards, and role updates that should stay visible during audits. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- A seven-step repeatable process: freeze the analysis command, resolve clones to real paths, group by responsibility, write a discriminating test before choosing the canonical implementation, refactor one family at a time, run checks after each batch, classify and record what remains. ([[posts/turning-unknown-duplication-into-solid-architecture]])

> Maintainer note: the post reports team outcomes ("we") on a real project; figures are the author's own measurements, not cited research. It does not say which coding agent was used.

> Maintainer note: the title says "636 Code Clones into Solid Architecture" while the slug says "unknown duplication"; the wiki uses the slug as the page name.

## Concepts and tools

- [[concepts/canonical-owner]]
- [[concepts/intentional-duplication]]
- [[concepts/discoverable-boundary]]
- [[concepts/smallest-coherent-change]]
- [[concepts/independent-test-oracle]]
- [[concepts/structural-erosion]]
- [[concepts/comprehension-debt]]
- [[concepts/spec-driven-development]]
- [[tools/jscpd]]
- [[tools/pnpm]]
- [[tools/zod]]

## External sources cited

- [[sources/jscpd-docs]]
- [[sources/pnpm-dlx-docs]]
- [[sources/fowler-beck-refactoring]]

## Related posts

- [[posts/writing-code-coding-agents-can-navigate]] — not linked by the post. Its extraction question "will callers need fewer facts" reappears almost verbatim here. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- Not ingested: what-a-senior-engineer-found-in-a-vibecoded-app (the same project, at onboarding); code-review-in-the-ai-era-we-need-to-change (producing code faster than we can understand it); the-myth-of-perfect-code (elegant-on-paper architecture is not automatically useful). ([[posts/turning-unknown-duplication-into-solid-architecture]])

> Maintainer note: the related-post link to the navigable-code post is maintainer-made; the posts do not reference each other.
