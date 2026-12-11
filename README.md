# Wild Agentic Starter

<div align="center">

<img src="docs/assets/hero-agentic.svg" alt="Wild Agentic Starter banner" width="900">

<p><strong>One ruleset. Every agent.</strong></p>

<a href="https://github.com/WildDevs/wild-agentic-starter/actions/workflows/ci.yml"><img src="https://github.com/WildDevs/wild-agentic-starter/actions/workflows/ci.yml/badge.svg" alt="CI"></a>
<a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-blue.svg" alt="License: MIT"></a>
<a href="https://discord.wild-devs.net"><img src="https://img.shields.io/badge/Discord-join%20the%20community-5865F2?logo=discord&logoColor=white" alt="Discord"></a>

</div>

One ruleset that every coding agent reads. Copy this kit into a project, run
the setup wizard, and `AGENTS.md` becomes the source of truth for how agents
plan, code, review and ship. Tools whose native file suppresses `AGENTS.md`
get a bridge, every supported forge gets matching issue and pull-request
templates, and the rules stay in one place.

Built by [Wild Devs](https://wild-devs.net). Questions and feedback are welcome
in the [Discord](https://discord.wild-devs.net); contributions start with
[CONTRIBUTING.md](CONTRIBUTING.md).

## Quick start

You need Git and Bash on Linux/macOS, or PowerShell on Windows. The kit has no
application runtime and no dependencies to install.

### New project

```bash
git clone https://github.com/WildDevs/wild-agentic-starter.git /tmp/wild-agentic-starter
mkdir -p my-project
cp -r /tmp/wild-agentic-starter/. my-project/
cd my-project
./scripts/setup.sh
```

### Existing project

```bash
git clone https://github.com/WildDevs/wild-agentic-starter.git /tmp/wild-agentic-starter
cp -rn /tmp/wild-agentic-starter/. .
./scripts/setup.sh
```

`cp -rn` adds new files but leaves existing files untouched. The setup then
fills only the values it owns. On Windows, copy the folder contents and run
`.\scripts\setup.ps1`.

The wizard asks for the project name, slug, copyright holder, rule ID prefix,
GitHub owner and project commands. It writes those facts into `AGENTS.md`,
`docs/02_conventions.md`, `CODEOWNERS` and the issue-template links. Files that
were changed outside the template are skipped with a warning, never
overwritten.

Verify the structure after setup:

```bash
bash scripts/lint-template.sh
```

The full adoption checklist and a dry-run description are in
[docs/01_getting_started.md](docs/01_getting_started.md).

## Why this exists

Every coding agent wants its own instruction file. Claude Code reads
`CLAUDE.md`, Gemini CLI reads `GEMINI.md`, Copilot reads its own instructions,
and most other tools read `AGENTS.md`. Teams copy the same rules into several
files, then change one and forget the others. Reviews become inconsistent
because each agent sees a different version of the truth.

This kit keeps one binding ruleset in `AGENTS.md` and makes every other entry
point a bridge to it. The bridge files add only tool-specific notes; they never
restate a rule. Issue forms, pull-request templates and CI checks are tied to
the same Definition of Done, so the workflow around the code matches the rules
inside it.

## What it makes easier

| Problem | What this kit gives you |
| --- | --- |
| Each agent behaves differently | One `AGENTS.md` source, imported by every bridge |
| Rules drift across tools | Stable rule IDs and a single review surface |
| New project needs agent setup | One copy command plus one interactive wizard |
| Existing project cannot be disturbed | Additive copy and non-destructive setup |
| GitHub, GitLab and Gitea diverge | Matching templates and CI hygiene for all three |
| Reviews ignore the rules | Issue and PR templates tied to the Definition of Done |
| Adding another agent is guesswork | A tool matrix and a documented procedure for new tools |

## How it works

```mermaid
flowchart LR
  A["AGENTS.md<br/>binding rules + Definition of Done"]
  B["Native readers<br/>Codex, Cursor, Copilot agents,<br/>opencode, Zed, Warp and more"]
  C["Bridge files<br/>Claude Code, Gemini CLI,<br/>Qwen Code, Aider, Copilot"]
  D["Forge layer<br/>issue/PR templates,<br/>CODEOWNERS, CI hygiene"]
  E["Same behaviour<br/>across tools and forges"]

  A --> B
  A --> C
  A --> D
  B --> E
  C --> E
  D --> E
```

The root file is the contract. Bridges translate it for tools whose native
file suppresses `AGENTS.md`. The forge layer turns the contract into review
questions, issue fields and automated checks.

## What is inside

- **One source of truth:** `AGENTS.md` at the repository root, read natively by
  nearly every coding agent. No duplicated rules.
- **Bridge files:** `CLAUDE.md` (Claude Code), `GEMINI.md` (Gemini CLI),
  `QWEN.md` (Qwen Code), `CONVENTIONS.md` (Aider) and
  `.github/copilot-instructions.md` (GitHub Copilot). Each imports
  `AGENTS.md` and adds only tool-specific notes.
- **Path-scoped instructions:** reusable rules under `.github/instructions/`
  for files and areas that need extra context.
- **Prompt files:** ready-made workflows under `.github/prompts/` for bug
  fixes, features, reviews and releases.
- **Forge templates:** GitHub issue forms, a pull-request template, CODEOWNERS
  and Dependabot; GitLab issue and merge-request templates; Gitea issue and PR
  templates.
- **CI hygiene:** markdownlint, link checking and a structural self-check for
  GitHub Actions, GitLab CI and Gitea Actions.
- **Setup for clone and go:** `scripts/setup.sh` for Linux/macOS and
  `scripts/setup.ps1` for Windows. They rebrand the kit and fill the project
  facts without touching unrelated files.

## Repository structure

```text
AGENTS.md                        Binding rules (R1-R10) and Definition of Done
CLAUDE.md / GEMINI.md / QWEN.md  Bridge files: import AGENTS.md only
CONVENTIONS.md                   Aider conventions pointer
docs/
  01_getting_started.md          Adoption and rebranding steps
  02_conventions.md              Decisions the project should make
  rules/                         11 topic files with the binding rules (WD-<n>.<m>)
  ai/tool-matrix.md              Which agent reads which file (living document)
  adr/                           Architecture decision records
.github/
  copilot-instructions.md        Copilot entry point, tool-specific notes only
  instructions/                  Path-scoped rules (applyTo)
  prompts/                       Reusable agent workflows
  ISSUE_TEMPLATE/                Bug and feature forms
  PULL_REQUEST_TEMPLATE.md       PR checklist tied to the Definition of Done
  workflows/ci.yml               markdownlint, link check, template self-check
.gitlab-ci.yml                  GitLab CI hygiene checks
.gitlab/                        GitLab issue and merge request templates
.gitea/                         Gitea Actions workflow, issue and PR templates
scripts/
  setup.sh                       Interactive setup and rebranding (Linux/macOS)
  setup.ps1                      Interactive setup and rebranding (Windows)
  lint-template.sh               Structural self-check (CI and local)
```

## Agent support

Read natively by: OpenAI Codex, Cursor (Grok Build), GitHub Copilot agents,
Windsurf/Devin Desktop, Devin, Google Jules, Antigravity, opencode, Zed, Warp,
Amp, Augment Code, goose, Cline, Kilo Code, Kiro, Factory Droid, JetBrains
Junie, Qwen Code and more.

Bridged by the files above: Claude Code, Gemini CLI, Qwen Code, Aider and
GitHub Copilot. The full matrix, precedence traps and the procedure for adding
a new tool live in [docs/ai/tool-matrix.md](docs/ai/tool-matrix.md).

If a tool is not in the matrix, start with `AGENTS.md` support and add a bridge
only when the tool ignores the root file. The goal is one source, not one file
per tool.

## Forge support

The kit ships a layer for each of the three major forges. Only the layer of the
host the project lives on activates; the others sit unused and can be deleted.

- **GitHub:** Actions workflow, issue forms, pull-request template, Dependabot,
  CODEOWNERS and Copilot prompt files.
- **GitLab:** `.gitlab-ci.yml`, issue and merge-request templates.
- **Gitea:** Actions workflow, issue and pull-request templates.

## The rules

The binding rules live in [AGENTS.md](AGENTS.md), the auto-loaded entry point
for coding agents, and in the topic files under [docs/rules/](docs/rules/) with
stable IDs `WD-<n>.<m>`. The bridge files never restate a rule.

The rule set covers the decisions that usually drift first: planning and
scope, repository hygiene, testing, error handling, security, dependencies,
documentation, review and release. The Definition of Done is part of the same
contract, so an agent can tell when work is actually finished.

## After setup

The wizard fills the project facts and leaves you with:

- a project-specific `AGENTS.md` with commands, ownership and conventions
- a filled `docs/02_conventions.md` and `CODEOWNERS`
- issue-template links that point at the right repository
- the bridge files still importing the root rules
- CI checks ready to run on the first push

Nothing is generated at runtime and there is no dependency to keep updated.

## Updating an adopted project

This is a copied kit, not a package. Updates are deliberate merges, not an
automatic upgrade. Compare the relevant template files or commits with your
project, keep your project facts, and merge only the rule or workflow changes
you want. The stable rule IDs and the changelog make that comparison
understandable.

## Wild Starters

Part of the Wild Devs starter series. Each starter is independent, copyable and
owned by the project that uses it.

- [Wild Agentic Starter](https://github.com/WildDevs/wild-agentic-starter) - one ruleset that every coding agent reads.
- [Wild Node Starter](https://github.com/WildDevs/wild-node-starter) - a production-minded Node.js and TypeScript stack.
- [Wild Node MCP Starter](https://github.com/WildDevs/wild-node-mcp-starter) - a secure TypeScript MCP server.
- [Wild Python MCP Starter](https://github.com/WildDevs/wild-python-mcp-starter) - a secure Python MCP server.

## Community and contributing

Built by [Wild Devs](https://wild-devs.net). Join the
[Discord](https://discord.wild-devs.net) for questions, feedback and show and
tell. Contributions are welcome: read [CONTRIBUTING.md](CONTRIBUTING.md), then
look for [good first issues](https://github.com/WildDevs/wild-agentic-starter/issues?q=is%3Aopen+label%3A%22good+first+issue%22)
or open an issue with a concrete use case.

## License

[MIT](LICENSE). Fork it, use it, improve it through pull requests.
