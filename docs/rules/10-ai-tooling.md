# Rules 10 - AI tooling

How the repository's agent instruction files stay consistent. One source of
truth, no duplicates.

## WD-10.1 Bridge files only import

`CLAUDE.md`, `GEMINI.md`, `QWEN.md`, `CONVENTIONS.md` and
`.github/copilot-instructions.md` contain only the import of `AGENTS.md` plus
tool-specific notes. No project rule lives in a bridge file.

Check: grepping the bridge files finds no rule text duplicated from
`AGENTS.md` or `docs/rules/`.

## WD-10.2 Adoption before files

A new tool file appears only when the project actually adopts the tool,
following `docs/ai/tool-matrix.md`, together with the `.gitignore` entries
for its personal variants.

Check: every tool file in the repository maps to an adopted tool; the
tool-matrix document lists it.

## WD-10.3 Setup-managed blocks

Content between `<!-- setup:begin:... -->` and `<!-- setup:end:... -->`
markers is owned by `scripts/setup.sh` / `scripts/setup.ps1`. Change the
setup script, not the block.

Check: manual edits between markers are accompanied by a setup script change
that reproduces them.

## WD-10.4 Tool facts are dated

Statements about which tool reads which file change fast. Verify against
vendor documentation before claiming support in `docs/ai/tool-matrix.md` or
the README.

Check: new tool claims carry the month and year they were checked.
