# Rules 08 - Git workflow

Branch, commit and merge discipline. These rules protect `main` and keep
history searchable.

## WD-8.1 Branch names

Branches are `<type>/<issue>-<topic>`; type is one of feat, fix, docs, chore,
refactor, test, ci. Example: `feat/12-add-rate-limit`.

Check: the branch name matches the pattern and the type matches the change.

## WD-8.2 Commit messages

Commits follow Conventional Commits (`type(scope): subject`), subject in
imperative present tense, about 72 characters; the body explains the why, not
the what.

Check: `git log --oneline` shows conventional commits; no commit explains a
diff the reader can see.

## WD-8.3 main is protected

`main` is pull-request only. Rebase the branch onto `main` instead of merging
it in; force-push only on your own feature branch and only with
`--force-with-lease`.

Check: `main` has no direct commits; no branch is force-pushed after a review
started.

## WD-8.4 Review and merge

Merge only after the review passes and the required checks are green; squash
merge by default. After a review has started, never amend or force-push: push
a new commit.

Check: merged pull requests show an approving review and green checks at
merge time.
