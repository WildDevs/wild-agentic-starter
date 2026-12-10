# Rules 11 - Repository hygiene

What keeps the checkout clean and reproducible over time.

## WD-11.1 Gitignore discipline

Runtime state, logs, build output, local configuration, and personal files
stay gitignored and out of the repository.

Check: `git status` is clean after a full test run; no untracked runtime
files.

## WD-11.2 Pinned dependencies

Lockfiles are committed. Dependency upgrades are their own issue, never part
of a feature change (WD-4.2).

Check: the lockfile changes only in its own pull request.

## WD-11.3 Tool directories

Tool-specific directories (`.cursor/`, `.claude/`, `.amazonq/`, ...) appear
only after the tool is adopted (WD-10.2), never speculatively.

Check: no tool directory exists without an adoption entry in
`docs/02_conventions.md`.

## WD-11.4 Self-check before commit

`./scripts/lint-template.sh` passes before a commit that changes
documentation or the template itself; CI runs markdownlint and the link check
on every push.

Check: a failing self-check never reaches the review.
