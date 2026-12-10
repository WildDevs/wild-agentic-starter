# Rules 05 - Testing

What has to be tested, when, and how the result is reported. A test suite is
only as good as the discipline around it.

## WD-5.1 Tests with every change

Every functional change ships with tests or updates existing ones, in the
same commit.

Check: the pull request names the tests it added or changed.

## WD-5.2 A regression test fails first

A regression test must fail on the pre-change tree. Run it against the old
commit once and note it in the pull request. A test that never failed proves
nothing.

Check: the pull request states that the new test went red on the base and
green on the branch.

## WD-5.3 Report the run

Before opening the pull request, run the smallest relevant suite and paste
the exact command and its result into the pull request description.

Check: the pull request contains a command line and its output, not a bare
"tests pass".

## WD-5.4 Test data

Test data is generated or committed fixtures only: no real user data, no
secrets, no production copies.

Check: fixtures contain no personal or credential-like data.
