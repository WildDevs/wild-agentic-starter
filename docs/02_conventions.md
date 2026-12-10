# Conventions

Project decisions that go beyond the repository rules in `AGENTS.md`. The
Stack section is filled by `scripts/setup.sh` / `scripts/setup.ps1`; the rest
is maintained by hand. A decision recorded here is binding for agents and
humans alike.

Why these fields exist: each one answers a question an agent would otherwise
have to guess. A guessed command can break the environment, a guessed tag
format breaks release automation, and a guessed environment name sends a
destructive run to the wrong target.

## Stack

What the project is built with, and the four commands every agent needs.
The setup script writes the same values into the Commands section of
`AGENTS.md`.

<!-- setup:begin:stack -->
- Language and runtime: not set yet
- Package manager and build tool: not set yet
- Install command: not set yet
- Develop command: not set yet
- Test command: not set yet
- Lint command: not set yet
<!-- setup:end:stack -->

Why this matters: rule R5 ("run the smallest relevant suite and state the
result") is only executable when the test command is written down. An agent
that cannot find the command invents one, and an invented command can do
real damage.

## Environments

Names of the environments the project deploys to, and what each one
tolerates.

- Development: decide after the first deploy; where local runs happen
- Staging: decide after the first deploy; where release candidates are tested
- Production: decide after the first deploy; where destructive commands are
  forbidden

Why this matters: rules and prompts can then say "never run this against
production". Without the names, an agent cannot tell a safe target from an
unsafe one.

## Release process

- Versioning: SemVer, changelog per Keep a Changelog (fixed by this template)
- Tag format: decide before the first release (example: v0.1.0)
- Who cuts releases: decide before the first release (example: maintainers
  only, via the release prompt)

Why this matters: release automation and the release prompt in
`.github/prompts/` need one canonical tag format; otherwise "the latest
version" cannot be found by a script.

## Commit scopes

- Allowed Conventional Commit scopes: decide once the code structure exists
  (example: cli, api, docs, ci)
- Breaking change handling: decide before the first major version

Why this matters: changelog sections are generated from scopes, and
`git log --grep` queries only work when the scopes stay consistent.

## AI tooling

- Tools the project actually uses: decide when the team starts working; only
  adopted tools get their own files (see `docs/ai/tool-matrix.md`)
- Custom prompts beyond `.github/prompts/`: decide when a workflow repeats

Why this matters: rule R10 forbids tool directories without adoption, so the
adoption decision is recorded here instead of being guessed per tool.
