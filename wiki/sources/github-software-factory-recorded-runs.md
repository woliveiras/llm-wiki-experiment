Five recorded pull requests and issues (with linked Actions runs) from the GitHub Software Factory repository, cited as evidence of the tutorial's runs on November 29, 2026.

## Reference

All in <https://github.com/woliveiras/github-software-factory>, as listed by the post:

- William Oliveira. "Implement issue #1" (pull/3). Recorded completion-filter pull request, merged November 29, 2026; with a Review and QA run (actions/runs/46257909393).
- William Oliveira. "Update the Todo API documentation" (pull/4). Draft documentation pull request from the completion-filter run, November 29, 2026.
- William Oliveira. "Laboratory smoke failure (46257307031)" (issues/2). Incident issue from the simulated failure, November 29, 2026; with an Incident Response run (actions/runs/46257333898).
- GitHub Software Factory. "Implement issue #6" (pull/8). Recorded repair from a Code Review finding, November 29, 2026; with a Repair run (actions/runs/46260159635).
- GitHub Software Factory. "Implement issue #7" (pull/9). Recorded repair from a failed Go check, November 29, 2026; with a Repair run (actions/runs/46260256048).

## Cited by

- [[posts/software-factory-with-github-actions]] — listed under References only. ([[posts/software-factory-with-github-actions]])

## Used to support

- The "recorded run" statements: full CI catching a duplicate import that candidate checks missed; the review-triggered and CI-triggered repairs (`TestLifecycle` failing on HTTP `201`), both changing only the health handler with CI passing afterward. ([[posts/software-factory-with-github-actions]])

> Maintainer note: I merged five reference lines into one page because they are artifacts of the same repository and the same day. The mapping to claims is my inference; the post does not link them inline. The last two are credited to "GitHub Software Factory," presumably the App identity, not the author.

Related wiki pages:

- [[sources/github-software-factory-repository]]
