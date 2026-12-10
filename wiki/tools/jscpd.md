jscpd is a copy/paste detector used by the JavaScript community to find code duplication; the clone-review post used it to measure a monorepo.

## What it is

A code-duplication checker, linked at github.com/kucherenko/jscpd. The post calls it "a fantastic tool" for preserving code quality. ([[posts/turning-unknown-duplication-into-solid-architecture]])

## What the blog says

- It can tell that two blocks look alike, but not why they exist, who should own the rule, or whether both copies must change together. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- The post's command scanned `apps/web/src`, `apps/mobile/app`, `apps/mobile/src`, `packages`, and `scripts` with `--min-lines 10`, `--min-tokens 70`, TypeScript, TSX, JavaScript, JSX, Bash, and CSS formats, ignore globs for tests, fixtures, coverage, and build output, and console, HTML, and JSON reporters writing to `reports/jscpd`. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- It was run through `pnpm dlx` after `nvm use` selected the repository's Node.js version. See [[tools/pnpm]]. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- Output: a terminal summary, a navigable HTML report, and a JSON report; reports stayed local, and the JSON became the source of a versioned Markdown inventory. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- The same frozen command was used for every measurement so the number could not improve by narrowing scope. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- Corrected baseline: 636 clones, 15,887 duplicated lines across 144,979 lines, 10.95%; final report: 168 clones, all classified. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- The duplication percentage only says where to look; it does not say how much code should be shared or how much maintenance cost removal would save. ([[posts/turning-unknown-duplication-into-solid-architecture]])

## Version-specific claims

- At the time (post dated 2026-08-31), `jscpd@5` resolved to `5.1.0`. ([[posts/turning-unknown-duplication-into-solid-architecture]])

## Related

- [[concepts/canonical-owner]]
- [[concepts/intentional-duplication]]
- [[tools/pnpm]]
- [[sources/jscpd-docs]]
- [[posts/turning-unknown-duplication-into-solid-architecture]]
