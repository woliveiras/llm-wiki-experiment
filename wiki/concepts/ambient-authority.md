Ambient authority is what an agent can use simply because its environment holds it: inherited credentials, agent sockets, cloud CLI profiles, credential helpers, and production variables. It does not need to be copied or stored to be usable.

## Definition

Authority available in the execution environment. The post's point is that a secret does not have to be stored inside a container for its authority to be available there. An SSH agent socket, a reused Git credential helper, or a cloud CLI profile is enough. ([[posts/coding-agent-execution-boundaries]])

## What the blog says

- Mounting `~/.ssh` exposes private-key and configuration files to any code that can read them. ([[posts/coding-agent-execution-boundaries]])
- SSH agent forwarding avoids copying the key, but code with access to the agent socket can request signatures while forwarding is active. ([[posts/coding-agent-execution-boundaries]])
- Development-container tooling can reuse local Git credential helpers, so authority is available inside the container even though the secret is not stored there. ([[posts/coding-agent-execution-boundaries]])
- A read-only mount does not stop reading or exfiltration. A container that cannot write `/etc` but can delete a production bucket is not low-privilege for that task. ([[posts/coding-agent-execution-boundaries]])
- The post recommends short-lived, task-scoped development credentials, no production authority by default, and explicit approval for destructive or externally visible actions. ([[posts/coding-agent-execution-boundaries]])
- Stronger local isolation does not authorize broader external access. Credentials and approvals are independent boundaries. ([[posts/coding-agent-execution-boundaries]])
- A read-only mount protects files from changes, not from being read or chosen by mistake. The post gives the bot one copy of the CSV in a fresh directory, not the folder that holds the originals. ([[posts/running-a-bot-without-access-to-personal-files]])
- A browser profile signed into email or another service carries that session. A password manager protects the credential, but the existing session stays usable. ([[posts/running-a-bot-without-access-to-personal-files]])
- A token scoped to one repository can support a review without reaching unrelated repositories. A write-scoped token gives a mistaken command a remote side effect, and running inside a VM does not narrow the account's permissions. ([[posts/running-a-bot-without-access-to-personal-files]])
- An order ID supplied in conversation carries no authority by itself. The post says the owning service should check the authenticated identity and the actual resource. ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## Tensions and open questions

> Maintainer note: The post's approval gates depend on the harness or runtime enforcing them. The post's AGENTS.md policy can require the agent to stop, but it does not enforce anything by itself.

> Maintainer note: [[concepts/safe-execution]] already lists scoped credentials as a control. This page adds the point that a credential does not need to be in the container to be usable there.

## Related

- [[concepts/control-plane-access]]
- [[concepts/permission-versus-sandbox]]
- [[concepts/coordination-versus-containment]]
- [[concepts/safe-execution]]
- [[tools/git]]
- [[posts/coding-agent-execution-boundaries]]
- [[posts/running-a-bot-without-access-to-personal-files]]
- [[concepts/delegation-contract]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
