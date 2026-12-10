Codex is an agent product whose local commands run in a sandbox, which this post uses as its concrete example of the host-sandbox model.

## What it is

- Per the post, Codex "sandboxes local commands" ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]). The post does not describe the mechanism in its own body.

## What the blog says

- The post presents Codex as "one concrete example of this model," meaning a host sandbox that constrains a process in its existing environment ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- The closing link points to a companion post, which runs `cat` and a network probe under different profiles to show how one filesystem or network rule changes what the process can reach ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## Version-specific claims

- None. The post gives no Codex version or date for the sandbox behavior it describes.

> Maintainer note: The only Codex detail in this post is a companion post that is not in the wiki. The OpenAI article "Inside the Codex sandbox" is listed in the post's references but is not linked inline ([[sources/bolin-2026-inside-codex-sandbox]]). Check that article before writing any Codex mechanism into a wiki page.

## Related

- [[concepts/process-sandbox]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
