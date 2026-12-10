# Rules 04 - Change discipline

How large a change may be and what belongs into it. These rules keep diffs
reviewable and history honest.

## WD-4.1 Smallest change

A change implements exactly what its issue describes, nothing more.

Check: the diff contains only lines the issue requires; every extra line is
justified in the pull request description.

## WD-4.2 No drive-by work

No refactors, no reformatting of untouched code, no dependency upgrades, no
"while I was there" fixes inside an unrelated change. Each of those gets its
own issue.

Check: the pull request touches no file outside the issue's scope.

## WD-4.3 Cleanup is separate

A cleanup forced by the change is a separate commit on the same branch and is
named in the pull request description.

Check: `git log` on the branch shows the cleanup commit with a clear subject.

## WD-4.4 Match the surrounding code

New code follows the style and structure of the code around it. When the
surrounding style is wrong, fixing it is a dedicated change (WD-4.2), not
part of the feature.

Check: the diff introduces no new style inside the feature commit.
