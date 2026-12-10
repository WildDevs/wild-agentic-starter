# Wild Agentic Starter

Agentic starter kit for projects. Copy it into a new or existing project
directory, run one setup wizard, and the repository is agent-ready from the
first commit: one binding ruleset for every major coding agent, issue and
merge-request templates aligned with it, prompt files for the common
workflows, and CI hygiene for GitHub, GitLab and Gitea.

## What is inside

- One source of truth: `AGENTS.md` at the repository root, read natively by
  nearly every coding agent. No duplicated rules anywhere.
- Bridge files for the tools whose native file suppresses `AGENTS.md`:
  `CLAUDE.md` (Claude Code), `GEMINI.md` (Gemini CLI), `QWEN.md` (Qwen Code),
  `CONVENTIONS.md` (Aider) and `.github/copilot-instructions.md` (GitHub
  Copilot). Each one imports `AGENTS.md` and adds tool-specific notes only.
- Reusable prompt files for common workflows under `.github/prompts/`.
- Issue and merge-request templates (GitHub forms, GitLab and Gitea
  markdown) aligned with the Definition of Done in `AGENTS.md`.
- CI hygiene for three forges (GitHub Actions, GitLab CI, Gitea Actions):
  markdownlint, link check, template self-check.
- Interactive setup scripts for "clone and go": `scripts/setup.sh`
  (Linux/macOS) and `scripts/setup.ps1` (Windows PowerShell). They rebrand
  the template and fill the project facts.

## Quick start

```bash
# New project: copy the kit into an empty directory
git clone <your-fork-url> /tmp/wild-agentic-starter
cp -r /tmp/wild-agentic-starter/. <new-project>/
cd <new-project>
./scripts/setup.sh                        # Windows PowerShell: .\scripts\setup.ps1

# Existing project: add the kit without overwriting your files
cp -rn /tmp/wild-agentic-starter/. <your-project>/
cd <your-project>
./scripts/setup.sh
```

The setup asks for the project name, slug, copyright holder, rule ID prefix,
GitHub owner and the project commands, then writes them into `AGENTS.md`,
`docs/02_conventions.md`, `CODEOWNERS` and the issue-template links. It adds
and fills, it never overwrites: files modified outside the template are
skipped with a warning. The full adoption checklist is in
[docs/01_getting_started.md](docs/01_getting_started.md).

## Repository structure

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
      workflows/lint.yml             markdownlint, link check, template self-check
    .gitlab-ci.yml                  GitLab CI hygiene checks
    .gitlab/                        GitLab issue and merge request templates
    .gitea/                         Gitea Actions workflow, issue and PR templates
    scripts/
      setup.sh                       Interactive setup and rebranding (Linux/macOS)
      setup.ps1                      Interactive setup and rebranding (Windows)
      lint-template.sh               Structural self-check (CI and local)

## Agent support

Read natively by: OpenAI Codex, Cursor (Grok Build), GitHub Copilot agents,
Windsurf/Devin Desktop, Devin, Google Jules, Antigravity, opencode, Zed, Warp,
Amp, Augment Code, goose, Cline, Kilo Code, Kiro, Factory Droid, JetBrains
Junie, Qwen Code, Aider (manual load) and more.

Bridged by the files above: Claude Code, Gemini CLI, Qwen Code, Aider, GitHub
Copilot. The full matrix, the precedence traps and the procedure for adding a
new tool live in [docs/ai/tool-matrix.md](docs/ai/tool-matrix.md).

## Forge support

The kit ships a layer for each of the three major forges; only the layer of
the host the project lives on activates, the others sit unused and can be
deleted.

- GitHub: Actions workflow, issue forms, pull request template, Dependabot,
  CODEOWNERS, Copilot prompt files.
- GitLab: `.gitlab-ci.yml`, issue and merge request templates.
- Gitea: Actions workflow, issue and pull request templates.

## Rules

The binding rules live in [AGENTS.md](AGENTS.md), the auto-loaded entry
point for coding agents, and in the eleven topic files under
[docs/rules/](docs/rules/) with stable IDs `WD-<n>.<m>`. The bridge files
never restate a rule.

## Community

Wild Agentic Starter is maintained by Wild Devs. Questions, ideas and feedback
are welcome: join the community at <https://wild-devs.net> or open an issue or
pull request right here.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Changes follow the workflow in
`AGENTS.md` and must satisfy its Definition of Done.

## License

[MIT](LICENSE) - fork it, use it, improve it via pull requests.

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
