Zod is a schema validation library whose duplicated schemas were the clone-review post's worked example of moving a rule to a canonical owner.

## What it is

The post refers to "the Zod schemas" as the project's validation contracts and does not describe Zod itself. ([[posts/turning-unknown-duplication-into-solid-architecture]])

## What the blog says

- jscpd found 14 clones between the web app and the package that already owned shared validation contracts. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- Missing contracts moved into that package, web copies were removed, and thin reexports kept old imports working. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- 223 tests in the schema package and 28 for web-specific validation ran before the next jscpd report, which had 14 fewer clones. ([[posts/turning-unknown-duplication-into-solid-architecture]])

## Version-specific claims

- None; the post gives no Zod version. ([[posts/turning-unknown-duplication-into-solid-architecture]])

## Related

- [[concepts/canonical-owner]]
- [[tools/jscpd]]
- [[tools/pydantic]]
- [[posts/turning-unknown-duplication-into-solid-architecture]]

> Maintainer note: linked to [[tools/pydantic]] only as the Python validation-library counterpart in another post; no post compares them.
