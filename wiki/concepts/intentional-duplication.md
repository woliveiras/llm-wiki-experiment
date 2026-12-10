Intentional duplication is similar code deliberately left in place, with a recorded reason, because the copies serve different domains, roles, or control points.

## Definition

One of four outcomes the post assigns to each clone group. The full classification: same rule and same reason to change becomes a [[concepts/canonical-owner]]; similar code in different domains or roles stays as intentional duplication; repeated structure that keeps a control point explicit is accepted as boilerplate; textual similarity without shared responsibility is a false positive. ([[posts/turning-unknown-duplication-into-solid-architecture]])

## What the blog says

- A clone detector can say two blocks look alike, not why they exist, who should own the rule, or whether both copies must change together. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- Identical validation schemas in an app and a package likely share a responsibility; similar authorization guards in different endpoints may be local controls worth keeping easy to audit. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- Two screens may share states and styles while serving different roles and navigation; a callback-heavy component would "replace duplication with coupling." ([[posts/turning-unknown-duplication-into-solid-architecture]])
- The final 168 clones were all classified as intentional duplication, acceptable boilerplate, or false positives: mobile screens, auth forms with different destinations, API guards, and role updates that should stay visible in an audit. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- Forcing the count lower with parameters and indirection would make the report cleaner while the code hides more knowledge. The author prefers a justified visible copy to an abstraction the team must decode on every change. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- Every remaining clone needs a recorded reason in a versioned inventory; "review later" is not a decision. ([[posts/turning-unknown-duplication-into-solid-architecture]])

## Tensions and open questions

- The post gives no split of the 168 across the three remaining categories. ([[posts/turning-unknown-duplication-into-solid-architecture]])

> Maintainer note: this cuts against [[concepts/structural-erosion]], where the harness post lists duplication trajectories as something to track. The two are compatible if the tracked signal is unclassified duplication rather than the raw clone count, but no post says so.

> Maintainer note: "intentional duplication" is the post's table label; the page also covers the boilerplate and false-positive outcomes rather than splitting them into separate pages.

## Related

- [[concepts/canonical-owner]]
- [[concepts/structural-erosion]]
- [[concepts/smallest-coherent-change]]
- [[tools/jscpd]]
- [[posts/turning-unknown-duplication-into-solid-architecture]]
