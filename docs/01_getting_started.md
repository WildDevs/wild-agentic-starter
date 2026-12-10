# Getting started

Adopt this template into a new project in eight steps. Everything here is a
one-time cost; afterwards the repository is agent-ready.

## 1. Copy the kit into the project directory

Get the files once:

    git clone <your-fork-url> /tmp/wild-agentic-starter

New project: copy everything into the (empty) project directory.

    cp -r /tmp/wild-agentic-starter/. <new-project>/

Existing project: copy without overwriting anything of yours, then review
what was skipped.

    cp -rn /tmp/wild-agentic-starter/. <your-project>/

The kit is MIT licensed, so both paths are fine. The kit only adds files; the
setup below only fills files it recognizes as its own.

## 2. Run the setup

    ./scripts/setup.sh        # Linux/macOS
    .\scripts\setup.ps1       # Windows PowerShell

The script asks for the project name, repository slug, copyright holder,
rule ID prefix, GitHub owner and the project commands, then writes them into
the Commands section of `AGENTS.md`, the Stack section of
`docs/02_conventions.md`, `CODEOWNERS` and the issue-template links. It adds
and fills, it never overwrites: files modified outside the template are
skipped with a warning. Afterwards review the diff, especially the README
community section.

## 3. Review the setup result

- The Commands section of `AGENTS.md` and the Stack section of
  `docs/02_conventions.md` now carry the real values. Read them over.
- The binding rules: `AGENTS.md` indexes eleven topic files under
  `docs/rules/` (IDs `WD-<n>.<m>`); read 01, 04 and 08 before the first
  change.
- Forge layers: the kit ships CI and templates for GitHub, GitLab and Gitea.
  Only the layer of the host the project lives on activates; delete the other
  two if you want a lean tree.
- `.env.example`: document the project's real environment variables.
- The remaining fields in `docs/02_conventions.md` (environments, tag
  format, commit scopes) are decided later; each field explains why it
  matters.

## 4. Agent tool setup

Nothing to do for Codex, Cursor (Grok Build), Copilot agents, opencode, Zed,
Warp, Amp, Cline, Junie, goose, Devin or Windsurf: they read `AGENTS.md`
directly. For the bridged tools:

| Tool | Setup |
| --- | --- |
| Claude Code | Nothing; `CLAUDE.md` imports `AGENTS.md`. |
| Gemini CLI | Nothing; `GEMINI.md` imports `AGENTS.md`. Fallback: set `context.fileName` in `.gemini/settings.json`. |
| Qwen Code | Nothing; `QWEN.md` imports `AGENTS.md`. |
| Aider | Run `/read CONVENTIONS.md` once per session (or start with `--read CONVENTIONS.md`). |
| GitHub Copilot | Nothing; `.github/copilot-instructions.md` is picked up automatically. |

The full matrix lives in [ai/tool-matrix.md](ai/tool-matrix.md).

## 5. Protect the main branch

On your forge, protect `main`: GitHub (require pull requests, the `lint`
workflow, review), GitLab (protected branch, pipeline must succeed) or Gitea
(branch protection with required checks). The repository rules (WD-8) assume
this is in place.

## 6. First commit

Commit the rebranding result with a conventional commit
(`chore: adopt template for <project>`). The `lint` workflow runs on the first
push.

## 7. Optional polish

- Add project badges (CI status, coverage) to the README after the first
  green run.
- Delete `docs/adr/0001-*.md` only if you do not want the record; keep the ADR
  convention itself.
- Extend the issue forms with project-specific fields.

## 8. Going forward

Every change follows `AGENTS.md`: issue first, smallest diff, tests and docs in
the same commit, pull request with the checklist. Prompts for the common
workflows are in `.github/prompts/`.
