Sentry documentation on API rate limits, cited by the post for its retry and backoff rule.

## Reference

- Author or organization: Sentry
- Title: _Sentry API rate limits_
- URL: https://docs.sentry.io/api/ratelimits/
- Date: not listed by the post; the post says it checked the page while writing in August 2026
- Document type and editorial status: API documentation (as listed); not further verified

## Cited by

- [[posts/automating-weekly-sentry-triage-github-actions-copilot]] (References section)

## Used to support

- The post says to respect rate-limit headers and `Retry-After`, and to retry only 429 and 5xx responses. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])

> Maintainer note: The shown selector throws on any non-OK response and does not retry, so the post's retry rule is not in its code.
