# Rules 09 - Issues

How work is described before it is done. The issue is the contract; the
review measures against it.

## WD-9.1 Issue first

Every change starts from an issue or an explicitly agreed task, and the pull
request links it (`Closes #N`). Work without an issue does not start.

Check: every merged pull request has an issue link.

## WD-9.2 Acceptance criteria

The issue states the goal and checkable acceptance criteria. The review
measures the change against those criteria, not against a general impression.

Check: every criterion in the issue is addressed in the pull request; every
criterion in the pull request existed in the issue first.

## WD-9.3 One concern per issue

An issue describes one concern. Split large issues into smaller ones instead
of inflating a single pull request.

Check: the issue scope matches the change scope (WD-4.1).

## WD-9.4 Use the forms

Bug reports and feature requests use the issue forms. The issue is the task
description for the agent that picks it up; missing acceptance criteria are a
defect of the issue, not of the implementation.

Check: new issues use the forms and fill the required fields.
