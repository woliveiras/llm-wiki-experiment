jscpd is a copy-paste detector that reports clones, which the post used to find duplicated blocks in a JavaScript and TypeScript monorepo.

## What it is

A duplication-detection tool. The post calls it a tool the JavaScript community uses to preserve code quality. It is run through `pnpm dlx` and writes console, HTML, and JSON reports. ([[posts/turning-unknown-duplication-into-solid-architecture]])

## What the blog says

- A duplication test on the monorepo found 636 clones in production code in the first report. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- The first report mixed production code, tests, and a patch-carrying script, so the scope was narrowed to production directories and tests were excluded. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- The corrected baseline was 636 clones, 15,887 duplicated lines across 144,979 lines, and the post's stated ratio of 10.95%. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- The command used minimum thresholds of 10 lines and 70 tokens, listed the file formats, excluded tests, fixtures, coverage, and build output, and wrote console, HTML, and JSON reports. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- The JSON output was the source for a versioned Markdown inventory. The team did not copy numbers from the terminal. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- The post says jscpd finds similar blocks but cannot say why they exist, who owns the rule, or whether the copies must change together. ([[posts/turning-unknown-duplication-into-solid-architecture]])

## Version-specific claims

- "At the time, `jscpd@5` resolved to `5.1.0`" when run through `pnpm dlx jscpd@5`. The post's date is 2026-08-31. Not verified, since the web was not fetched.

## Related

- [[tools/pnpm]]
- [[concepts/intentional-duplication]]
- [[concepts/canonical-owner]]
- [[sources/jscpd-documentation]]
- [[posts/turning-unknown-duplication-into-solid-architecture]]
