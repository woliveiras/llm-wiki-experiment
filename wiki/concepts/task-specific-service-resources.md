Task-specific service resources give each agent task its own database, schema, queue, bucket, tenant, storage prefix, or port, so stateful work does not mutate shared application state.

## Definition

A per-task allocation of mutable service state: a separate database, schema, queue, bucket, tenant, storage prefix, or port. It does not protect anything if credentials can still reach every environment or the application ignores the namespace. The author chose this name over "service namespaces" because Linux namespaces are a different kernel concept. ([[posts/coding-agent-execution-boundaries]])

The worktree post calls the same layer "dedicated service resources": a separate database or schema, queue namespace, storage prefix, ports, or test account. ([[posts/why-git-worktrees-matter-coding-agents]])

## What the blog says

- One container per task is insufficient when execution changes shared state: a migration alters the common database, separate test filesystems still consume one queue, and separate networks do not constrain cloud credentials. ([[posts/coding-agent-execution-boundaries]])
- Stateful tasks need task-specific resources backed by credentials that cannot escape that scope. ([[posts/coding-agent-execution-boundaries]])
- In the Compose example, distinct `COMPOSE_PROJECT_NAME`, `APP_PORT`, and `DATABASE_NAME` values separate two tasks; the database image and the application must honor `DATABASE_NAME` for it to be a data boundary. See [[tools/docker-compose]]. ([[posts/coding-agent-execution-boundaries]])
- A per-task database gives repeatable migrations and fewer collisions, at the cost of provisioning, fixtures, disk, startup, and cleanup. ([[posts/coding-agent-execution-boundaries]])
- The decision matrix starts stateful integration tests or migrations at "worktree, container, and task-specific services." ([[posts/coding-agent-execution-boundaries]])
- External databases, cloud resources, and credentials need their own cleanup path; Compose `down` does not remove them. ([[posts/coding-agent-execution-boundaries]])

## Tensions and open questions

> Maintainer note: the two posts name this layer differently ("dedicated service resources" vs "task-specific service resources"). They describe the same idea; I kept one page under the later, deliberately chosen name.

## Related

- [[concepts/isolation-boundaries]]
- [[concepts/parallel-agents]]
- [[concepts/least-privilege-credentials]]
- [[concepts/task-environment-lifecycle]]
- [[tools/docker-compose]]
- [[sources/docker-compose-project-names]]
- [[posts/coding-agent-execution-boundaries]]
- [[posts/why-git-worktrees-matter-coding-agents]]
