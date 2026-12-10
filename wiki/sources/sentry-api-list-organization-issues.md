Sentry documentation for the Organization Issues list endpoint, cited by the post for the weekly selector's query.

## Reference

- Author or organization: Sentry
- Title: _Sentry API: List an Organization's Issues_
- URL: https://docs.sentry.io/api/events/list-an-organizations-issues/
- Date: not listed by the post; the post says it checked the page while writing in August 2026
- Document type and editorial status: API documentation (as listed); not further verified

## Cited by

- [[posts/automating-weekly-sentry-triage-github-actions-copilot]] (References section)

## Used to support

- The endpoint supports project and environment filters, time windows, Sentry search syntax, sort orders, cursor pagination, and up to 100 issues per page. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- The response includes issue ID, short ID, title, level, status, count, user count, first and last seen, permalink, stats, category, type, and an unhandled flag. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])

> Maintainer note: The post says the endpoint supports cursor pagination, but the shown selector makes one call with `limit=100` and no cursor handling. See the post page.
