Coordination keeps cooperative tasks from colliding; containment limits what hostile or mistaken code can reach. They need different controls.

## Definition

The execution-boundaries post says *safe* is meaningful only against a threat model, and splits it into four goals: coordination (one task does not corrupt or block another), containment (code reaches no more of the host or network than justified), authority control (credentials and control-plane access do not bypass local isolation), and recovery and evidence (failures are observable, reviewable, and removable). ([[posts/coding-agent-execution-boundaries]])

## What the blog says

- "Preventing two development servers from claiming the same port is coordination; containing hostile code is adversarial security." A supervised CSS change and an unfamiliar setup script with SSH and production credentials need different controls. ([[posts/coding-agent-execution-boundaries]])
- The main concern shifts with the situation: accidental interference for a cooperative agent running trusted commands, supply-chain execution when installing packages, repository-defined code in unfamiliar repositories, mistakes in generated shell commands, excessive authority with Docker, SSH, or cloud access, shared-state collisions for concurrent agents, and adversarial escape for malicious code. ([[posts/coding-agent-execution-boundaries]])
- Worktrees plus configured task containers are often reasonable for cooperative concurrent agents; unfamiliar or hostile code justifies a task-specific VM, microVM, or remote sandbox. ([[posts/coding-agent-execution-boundaries]])
- Mutually untrusted tasks justify avoiding shared writable caches and host mounts even at higher cost. ([[posts/coding-agent-execution-boundaries]])
- The post says no container, VM, microVM, non-root user, or blocked install script is established to make hostile execution safe. ([[posts/coding-agent-execution-boundaries]])

## Tensions and open questions

> Maintainer note: the page name is mine; the post frames the distinction as "coordination" versus "adversarial security" inside a section titled "What does *safe* mean here?"

> Maintainer note: [[posts/hype-check-on-loop-engineering]] presents worktrees, sandboxing, and credentials as safety boundaries without separating cooperative collisions from adversarial threats. This post's split suggests the hype check's worktree boundary is a coordination control.

## Related

- [[concepts/isolation-boundaries]]
- [[concepts/process-sandbox]]
- [[concepts/container-boundary]]
- [[concepts/boundary-collapse]]
- [[concepts/least-privilege-credentials]]
- [[concepts/proportional-verification]]
- [[posts/coding-agent-execution-boundaries]]
