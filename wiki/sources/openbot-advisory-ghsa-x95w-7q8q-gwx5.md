OpenBot security advisory GHSA-x95w-7q8q-gwx5, which reports that a team member denied access to an agent could still read that agent's authenticated browser tabs, as listed in the bot-access post.

## Reference

- Sniezka1927. [Member denied an agent (none) can still read its authenticated browser tabs](https://github.com/nightly-labs/openbot/security/advisories/GHSA-x95w-7q8q-gwx5). OpenBot security advisory, GHSA-x95w-7q8q-gwx5, November 26, 2026. Fixed in v0.74.0 ([[posts/running-a-bot-without-access-to-personal-files]]).

> Maintainer note: The post gives the advisory identifier, author handle, date, and fixed version. The advisory title in the reference contains the text "(none)", which is copied from the post. I did not fetch the advisory, so I have not checked which releases it covers beyond the post's "before 0.74.0."

## Cited by

- [[posts/running-a-bot-without-access-to-personal-files]]

## Used to support

- The claim that browser isolation must consider which agent or user can reach an authenticated tab ([[concepts/ambient-account-access]], [[tools/openbot]], [[posts/running-a-bot-without-access-to-personal-files]]).
