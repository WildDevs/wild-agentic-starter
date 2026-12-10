# Rules 06 - Documentation

How documentation follows code. Documentation describes what is, not what
should be.

## WD-6.1 Docs change with code

Every change updates the documentation it invalidates, in the same commit.

Check: no README or `docs/` statement is made false by the diff.

## WD-6.2 Indexes stay complete

A new root document gets a row in the README index; numbered document names
and index tables stay complete (WD-2.3).

Check: every new document is reachable from its index in the same commit.

## WD-6.3 Docs describe behaviour

Documentation describes behaviour, not wishes. When code and documentation
disagree, the change fixes both, and the pull request says which one was
wrong.

Check: a doc statement that contradicts the code is either fixed or removed,
never left standing.
