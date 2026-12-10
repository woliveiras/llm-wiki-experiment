Task-specific service resources are databases, schemas, queues, buckets, tenants, storage prefixes, or ports allocated to one task, so that mutable application state from different tasks does not collide.

## Definition

The layer that separates mutable application state. A container separates processes and files. It does not separate a database that a migration changes. The post uses "task-specific service resources" rather than "service namespaces," because Linux namespaces are a different kernel concept. ([[posts/coding-agent-execution-boundaries]])

## What the blog says

- One container per task is not enough when execution changes shared application state. A migration can alter a common database, and separate networks do not constrain cloud credentials. ([[posts/coding-agent-execution-boundaries]])
- Stateful tasks need task-specific databases, schemas, tenants, queues, emulators, buckets, or resource prefixes, backed by credentials that cannot reach outside that scope. ([[posts/coding-agent-execution-boundaries]])
- A namespace is effective only if the application honors it. The post's Compose example depends on the database image and the application both using the `DATABASE_NAME` value. ([[posts/coding-agent-execution-boundaries]])
- Compose project names group ordinary managed resources but do not isolate an external database, a fixed `container_name`, a global network or volume name, a hard-coded host port, a shared bind mount, or the Docker daemon. ([[posts/coding-agent-execution-boundaries]])
- Cleanup should remove only task-owned volumes, after inspection and verification. External databases, cloud resources, and credentials need their own cleanup path. ([[posts/coding-agent-execution-boundaries]])

## Tensions and open questions

> Maintainer note: The Compose example is labeled as using a non-secret local password and a "real harness" should provision credentials separately. The post does not say how such a harness should do that.

> Maintainer note: The post's "service-resource" layer is its own engineering model, not a standard. It also says separate integrated tests can still fail against production-shaped data, so resource separation does not guarantee integration.

## Related

- [[concepts/isolation-boundaries]]
- [[concepts/control-plane-access]]
- [[concepts/ambient-authority]]
- [[tools/docker]]
- [[posts/coding-agent-execution-boundaries]]
