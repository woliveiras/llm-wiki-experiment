OpenBot security advisory on authenticated browser tabs visible to members denied access to an agent.

## Reference

- Sniezka1927. Member denied an agent (none) can still read its authenticated browser tabs. OpenBot security advisory, GHSA-x95w-7q8q-gwx5, November 26, 2026. Fixed in v0.74.0. https://github.com/nightly-labs/openbot/security/advisories/GHSA-x95w-7q8q-gwx5 ([[posts/running-a-bot-without-access-to-personal-files]])

## Cited by

- [[posts/running-a-bot-without-access-to-personal-files]]

## Used to support

- The claim that releases before 0.74.0 let a denied team member view an agent's authenticated browser tabs, fixed in 0.74.0 ([[posts/running-a-bot-without-access-to-personal-files]]).

> Maintainer note: The mapping is clear from matching content, though the body does not link the advisory inline. The advisory date (November 26) is after v0.74.0 shipped and one day before v0.81.0; consistent with disclosure after a fix, but the post does not say so.

See [[tools/openbot]], [[concepts/authenticated-session]].
