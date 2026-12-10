Docker Compose defines multi-container applications; its project name gives each agent task its own container, network, and volume names.

## What it is

Compose has a project concept that groups and distinguishes deployments of a Compose application. ([[posts/coding-agent-execution-boundaries]])

## What the blog says

- The post's minimal Compose file has an `app` service bound to `127.0.0.1:${APP_PORT}:3000` and a `postgres:18` database named by `${DATABASE_NAME}`, using a deliberately non-secret local password. ([[posts/coding-agent-execution-boundaries]])
- Two tasks run with different `COMPOSE_PROJECT_NAME`, `APP_PORT`, and `DATABASE_NAME`. ([[posts/coding-agent-execution-boundaries]])
- The project name contributes to generated container, network, and declared volume names and applies inspectable labels. ([[posts/coding-agent-execution-boundaries]])
- It is "a lifecycle and naming boundary, not authorization." It does not isolate external databases, a fixed `container_name`, custom global network or volume names, `external: true` resources, hard-coded host ports, shared bind mounts, credentials, images, build cache, the daemon, or global application resource names. ([[posts/coding-agent-execution-boundaries]])
- Cleanup: inspect with `ps --all` and `logs`; `down` keeps named volumes; `down --volumes` removes them; external resources are never removed by `down`. See [[concepts/task-environment-lifecycle]]. ([[posts/coding-agent-execution-boundaries]])
- The worktree post lists Compose projects among state that worktrees still share. ([[posts/why-git-worktrees-matter-coding-agents]])

## Version-specific claims

- The "current project-name documentation" lists concurrent feature branches and CI runs as use cases, as read around 2026-08-15. ([[posts/coding-agent-execution-boundaries]])
- The example uses the `postgres:18` image with a volume at `/var/lib/postgresql`. ([[posts/coding-agent-execution-boundaries]])

## Related

- [[tools/docker]]
- [[concepts/task-specific-service-resources]]
- [[concepts/task-environment-lifecycle]]
- [[sources/docker-compose-project-names]]
- [[sources/docker-compose-networking]]
- [[sources/docker-compose-network-reference]]
- [[sources/docker-compose-volume-reference]]
- [[sources/docker-compose-service-reference]]
- [[sources/docker-compose-ps]]
- [[sources/docker-compose-down]]
- [[sources/postgres-docker-image-pgdata]]
- [[posts/coding-agent-execution-boundaries]]
- [[posts/why-git-worktrees-matter-coding-agents]]
