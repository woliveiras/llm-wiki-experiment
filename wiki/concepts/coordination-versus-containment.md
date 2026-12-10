Coordination keeps one task's source, processes, and mutable services from colliding with another's. Containment limits what code can reach on the host and network. The two need different controls.

## Definition

Two different goals that "safe" can mean. Coordination is about accidental interference between tasks, such as two servers claiming one port. Containment is about code that may be hostile, which must not reach more of the host or network than its threat model allows. The post treats these as different problems, not two levels of one. ([[posts/coding-agent-execution-boundaries]])

## What the blog says

- "Safe" is meaningful only against a threat model. The post names four narrower goals: coordination, containment, authority control, and recovery with evidence. ([[posts/coding-agent-execution-boundaries]])
- Preventing two development servers from claiming one port is coordination. Containing hostile code is adversarial security. ([[posts/coding-agent-execution-boundaries]])
- The post's threat table lists situations with different main concerns: accidental interference for trusted project commands, supply-chain execution for package installs, repository-defined code for unfamiliar repositories, and adversarial escape for malicious or compromised code. ([[posts/coding-agent-execution-boundaries]])
- A short supervised CSS change and an unfamiliar setup script with SSH and production credentials need different controls. ([[posts/coding-agent-execution-boundaries]])
- For cooperative local work, the post prefers narrow mounts, unique ports, and task-specific writable state. For mutually untrusted tasks, it avoids shared writable caches and host mounts even when that costs more. ([[posts/coding-agent-execution-boundaries]])

## Tensions and open questions

> Maintainer note: [[concepts/safe-execution]] lists isolated worktrees, sandboxing, and scoped credentials together as controls, without separating which goal each one serves. This post's split is a sharper reading, and the wiki keeps both.

> Maintainer note: The threat table is the post's own synthesis. It is not a standard, and the post cites no study that tests it.

## Related

- [[concepts/safe-execution]]
- [[concepts/isolation-boundaries]]
- [[concepts/permission-versus-sandbox]]
- [[concepts/ambient-authority]]
- [[posts/coding-agent-execution-boundaries]]
- [[posts/hype-check-on-loop-engineering]]
