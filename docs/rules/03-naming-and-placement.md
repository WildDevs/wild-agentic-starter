# Rules 03 - Naming and placement

How files, folders and examples are named, and where new content goes.

## WD-3.1 File and folder names

New files and folders use lowercase kebab-case. Numbered prefixes exist only
for ordering in `docs/` (`01_`, `02_`, ...). No spaces, no underscores in new
names.

Check: new names match the pattern; nothing renames an existing file without
a reason stated in the change.

## WD-3.2 Generic examples

Examples in rules and documentation are generic (`my-app`, `example.com`)
unless the project's own code is the example.

Check: a new example introduces no real credential, host or account.

## WD-3.3 New rules get a stable ID

A new rule goes into the matching topic file under `docs/rules/` with the
next free ID of that topic. A new topic gets the next number, a file, and a
row in the rule table of `AGENTS.md` (WD-2.1).

Check: rule IDs are unique across `docs/rules/`; the AGENTS.md table matches
the files.
