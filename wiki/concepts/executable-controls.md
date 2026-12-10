An executable control is a workflow requirement the harness enforces through a gate or state transition, as opposed to an instruction the model is asked to follow.

## Definition

The post's operating principle: a prompt can describe a workflow, but it cannot prove that the workflow occurred. A control changes the state machine, so a later phase cannot start until an earlier check has produced its result. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

## What the blog says

- Tool availability did not ensure use. In CodeCompass, the agent invoked the graph in 37 of 88 graph-enabled trials (42.0%) and ignored it in 51. Mean ACS was 99.5% when used and 80.2% when skipped. ([[posts/how-to-build-a-reliable-coding-agent-harness]], [[sources/paipuru-codecompass-2026]])
- Adoption was 0% on structural tasks (0 of 30), even with an explicit instruction. The authors suggest the model chose a cheaper built-in search when the task looked easy. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Prompt structure still mattered. Moving a mandatory checklist to the end of the prompt raised adoption from 85.7% (30 of 35) to 100% (31 of 31) in an earlier hidden-dependency set. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Style, naming, and documentation tone can stay advisory. Requirements whose omission can invalidate the result need controls: impact analysis, test and build commands, protected tests, migration and compatibility checks, schema validation, static analysis, secret scanning, dependency policy, approvals, and evidence completeness. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- The more important the constraint, the less enforcement should depend on model memory. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- The weekly Sentry pipeline uses GitHub labels as its state machine. `awaiting-approval` keeps any agent from starting until a maintainer applies `copilot-approved`. The post says this holds only if trusted maintainers are the only people who can apply the label. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]], [[concepts/human-authorization-gate]])
- The same post says Copilot's repository instructions do not enforce permissions. Read-only credentials, protected branches, limited tools, and human review do that work. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- The software-factory tutorial's Issue to Code role must return structured file contents, and a verify job checks the returned paths before anything is published. ([[posts/software-factory-with-github-actions]])
- The factory's repair role may edit implementation files but not tests or workflows. The post describes this as a scope rule and does not show the code that checks it. ([[posts/software-factory-with-github-actions]], [[concepts/evidence-bound-repair]])

## Tensions and open questions

> Maintainer note: CodeCompass measured how often agents used a tool when prompted. It did not test a state-machine control. The control architecture is the post's design response, and no cited study evaluated it.

> Maintainer note: The post's discussion of CodeCompass contains rounded adoption figures that do not match its result table. The post uses the table's 42% and 58% split, and this page does the same.

- The post does not say how to enforce a control when the required tool gives no machine-readable result. Not verified.

## Related

- [[concepts/agent-navigation]]
- [[concepts/proportional-verification]]
- [[concepts/trajectory-telemetry]]
- [[concepts/loop-failure-modes]]
- [[concepts/safe-execution]]
- [[concepts/harness-engineering]]
- [[posts/how-to-build-a-reliable-coding-agent-harness]]
- [[concepts/human-authorization-gate]]
- [[concepts/untrusted-observability-data]]
- [[posts/automating-weekly-sentry-triage-github-actions-copilot]]
- [[posts/software-factory-with-github-actions]]
- [[concepts/evidence-bound-repair]]
