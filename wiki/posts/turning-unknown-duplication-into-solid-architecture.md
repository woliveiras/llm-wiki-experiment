A post describing how a 636-clone duplication report in a monorepo was reviewed group by group, so each clone ended with one canonical owner or a recorded reason to stay duplicated.

## Claim

A duplication report finds similar code but cannot say whether the copies share a responsibility. The post argues each clone group should be decided by asking where the responsibility should live: some copies get one canonical owner, others stay duplicated on purpose, are accepted as boilerplate, or are recorded as false positives. Coding agents help with the repeated mechanical work, while the decision stays with the team. ([[posts/turning-unknown-duplication-into-solid-architecture]])

## Key points

- The first jscpd report on the monorepo found 636 clones in production code. The team's first scope mixed production code, tests, and a patch-carrying script, so the scope was corrected before the baseline was taken. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- The corrected production baseline was 636 clones and 15,887 duplicated lines across 144,979 lines, which the post gives as 10.95%. The post says the percentage was a reason to investigate, not a removal target. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- Each group got one of four outcomes: create a canonical owner, keep intentional duplication, accept boilerplate that keeps a control point explicit, or record a false positive. "Where should this responsibility live?" replaced "How do we remove this clone?" ([[posts/turning-unknown-duplication-into-solid-architecture]])
- Two identical validation schemas can point to a shared responsibility, while two similar authorization guards may be local controls to keep auditable. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- The team used the same jscpd command for every measurement and kept an inventory in the repository. Each group recorded its paths, domain, responsibility, risk, and decision. "Review later" was not an allowed decision. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- For each group, the team asked five questions, including whether a rule change requires editing every copy and which layer should own the behavior. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- Fourteen clones between the web application and a package that already owned validation contracts were resolved by moving the missing contracts into the package. Old imports got thin reexports, described as temporary facades. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- In an API migration, shared lookup and loading code was extracted, but authentication, role checks, rate limits, mutations, and response details stayed in route handlers. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- Before making a package canonical, a test of the expected behavior failed, because the package implementation had fallen behind the web application. The package was updated first, then consumers were moved. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- The final report had 168 clones, each classified as intentional duplication, acceptable boilerplate, or a false positive. Mobile screens with their own state and navigation, authentication forms with different destinations, and API guards were among them. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- The post warns that an agent given "remove all duplication" can produce generic helpers, option-heavy components, or helpers that hide authorization logic. Its guard was a written specification: compatible contracts, isolation through `clinic_id` and RLS left visible, and the same reason to change. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- The post's working rule: write a discriminating test before choosing the canonical implementation, refactor one family at a time, run tests, type checks, lint, and boundary rules after each batch, and classify what remains. ([[posts/turning-unknown-duplication-into-solid-architecture]])

## Concepts and tools

- [[concepts/canonical-owner]]
- [[concepts/intentional-duplication]]
- [[concepts/independent-oracle]] (the discriminating test that exposed a lagging package implementation)
- [[concepts/longitudinal-erosion]] (duplication as a metric in agent-driven change)
- [[concepts/comprehension-debt]] (the post's point that code can be produced faster than it is understood)
- [[tools/jscpd]]
- [[tools/pnpm]] (the `pnpm dlx jscpd@5` invocation)

## External sources cited

- [[sources/jscpd-documentation]]
- [[sources/pnpm-dlx-docs]]
- [[sources/fowler-beck-refactoring-second-edition]]

## Related posts

- [[posts/writing-code-coding-agents-can-navigate]]. Same underlying question, from the agent's side: extract a boundary when it creates a discoverable concept, not to reduce line count. This post applies the owner question to duplicated code.
- [[posts/your-code-looks-professional-can-you-explain-it]]. Same concern about output that is produced faster than it is understood. This post turns it into per-group decisions with recorded evidence.
- [[posts/how-to-build-a-reliable-coding-agent-harness]]. Its longitudinal-erosion evidence is the measured counterpart to a duplication report that a team reads once.

> Maintainer note: The post's 10.95% figure does not match its own counts. 15,887 / 144,979 is about 10.96%. The wiki keeps the post's figure. The gap is small and may be rounding or truncation.

> Maintainer note: The clone counts (636 down to 168), the Zod result (14 clones, 223 and 28 tests), and the claim that agents helped are the post's own reports. No measurements of agent time or error rate are given, and nothing was checked against the repository.

> Maintainer note: The post does not give the date of the 168-clone measurement, the jscpd exclusions beyond the command shown, or the name of the inventory file.

> Maintainer note: The post links three posts that are not in the wiki: "What I Found and Had to Fix After Joining a Vibecoded Project" (`/posts/what-a-senior-engineer-found-in-a-vibecoded-app/`), "code review with AI agents" (`/posts/code-review-in-the-ai-era-we-need-to-change/`), and "The Myth of Perfect Code" (`/posts/the-myth-of-perfect-code/`). They have no pages and were not ingested.

> Maintainer note: The post's central argument, that a duplication percentage is a locator and not a maintenance-cost estimate, sits in tension with the wiki's longitudinal-erosion concept, which counts duplication as a sign of erosion. See [[concepts/intentional-duplication]].

> Maintainer note: The post names Zod, Row Level Security, `clinic_id`, Node.js, nvm, and the Refactoring book. Only the book has a source page. Zod, RLS, and Node.js have no pages.

> Maintainer note: The frontmatter pubDate is 2026-08-31, and the post is `published: true`. Not changed.
