Docker's desktop application, which on macOS runs Linux containers inside a Linux VM.

## What it is

Docker's desktop product; the post discusses it as the way Linux containers run on a Mac ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## What the blog says

- On a Mac, containers share the Linux VM's kernel, not the macOS kernel ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- The host of a Linux container on macOS is that Linux VM ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- It can make macOS directories and ports available across the VM boundary ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- The earlier Docker example mounted the agent's worktree at `/workspace` ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## Version-specific claims

- Runs Linux containers inside a Linux VM on macOS (as of the post, 2026-11-23; no version given) ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).

## Related

- [[concepts/linux-container]]
- [[concepts/shared-host-resources]]
- [[sources/docker-desktop-networking]]
- [[sources/docker-engine-security]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
- [[tools/lima]]
