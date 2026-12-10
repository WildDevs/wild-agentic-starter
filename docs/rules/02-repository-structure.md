# Rules 02 - Repository structure

What lives where in the checkout. These rules keep the repository navigable
for humans and agents.

## WD-2.1 Checkout layout

The repository root carries the entry files (`AGENTS.md`, the bridge files,
`README.md`, `LICENSE`); `docs/` carries project documentation; `docs/rules/`
carries this ruleset; the forge layers (`.github/`, `.gitlab/`, `.gitea/`)
carry CI and issue/merge-request templates; `scripts/` carries setup and
self-checks. Project code lives where the toolchain expects it.

Check: a new file is placed by this layout, or the layout is changed first
(WD-4.2).

## WD-2.2 Runtime state stays out

Runtime data (state, logs, backups, secrets, local configuration) is
gitignored and never committed. Removing the checkout removes the tool.

Check: `git status` is clean after a full test run.

## WD-2.3 Documentation is numbered

`docs/` uses numbered names (`01_`, `02_`, ...) for ordering; a new root
document gets a row in the README index; index tables stay complete (WD-6.2).

Check: every new root document has its README row in the same commit.
