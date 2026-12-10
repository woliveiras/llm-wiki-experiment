Docker CLI reference for `docker container run`, cited by the post for the privileged-mode and run-option behavior it describes.

## Reference

- Author or organization: Docker, Inc.
- Title: _docker container run_ (CLI reference)
- URL: https://docs.docker.com/reference/cli/docker/container/run/
- Date: not listed by the post
- Document type and editorial status: vendor CLI reference (as listed); not further verified

## Cited by

- [[posts/coding-agent-execution-boundaries]] (References section)

## Used to support

- The body's account of `--privileged`: all Linux capabilities enabled, default seccomp and AppArmor disabled, SELinux label disabled, host devices exposed, sensitive mounts made writable. The body attributes this to "Docker's run documentation" without a link, so this page is a candidate, not a confirmed match.
- The `--publish` and `--network host` examples.
