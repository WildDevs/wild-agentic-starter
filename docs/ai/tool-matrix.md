# Agent tool matrix

Living reference for which coding agent reads which instruction file in this
repository. Checked against vendor documentation in December 2026. Vendor
behaviour changes without notice; re-check the sources below before adding or
removing a tool file.

## Principle

`AGENTS.md` at the repository root is the auto-loaded entry point and the
single source of truth for project rules (ADR-0001); the detailed rules live
in `docs/rules/` with stable IDs. Bridge files import `AGENTS.md` and add
tool-specific notes only. No rule exists in two places (WD-10.1).

## Natively read AGENTS.md

These tools read the root `AGENTS.md` without further setup:

- OpenAI Codex (CLI and cloud agent)
- Cursor (now Grok Build), Windsurf/Devin Desktop, Devin
- GitHub Copilot coding agent, CLI and code review
- Google: Jules, Antigravity; Gemini CLI only via settings (see below)
- opencode, Zed, Warp, Amp (Sourcegraph), Augment Code, goose
- Cline, Roo Code (archived May 2026, successor Zoo Code), Kilo Code,
  Kiro (AWS), Factory Droid
- JetBrains Junie, Qwen Code, Aider (manual load, see below), VS Code agent,
  Ona, Phoenix, Semgrep, UiPath

## Bridge files shipped with this template

| File | Tool | Why it exists |
| --- | --- | --- |
| `CLAUDE.md` | Claude Code | A `CLAUDE.md` suppresses `AGENTS.md`; the `@AGENTS.md` import keeps one source. |
| `GEMINI.md` | Gemini CLI | Native file; import plus `settings.json` fallback. |
| `QWEN.md` | Qwen Code | Native file; import plus fallback instruction. |
| `CONVENTIONS.md` | Aider | Aider loads nothing automatically; `/read CONVENTIONS.md`. |
| `.github/copilot-instructions.md` | GitHub Copilot | Fixed GitHub path; Copilot ranks it above `AGENTS.md`. |
| `.github/instructions/*.instructions.md` | GitHub Copilot | Path-scoped rules via `applyTo`. |

## Precedence traps

- Claude Code: once `CLAUDE.md` (or `CLAUDE.local.md`) exists, `AGENTS.md` is
  not read unless imported (v2.1.277+). The shipped `CLAUDE.md` does the import.
- GitHub Copilot: `.github/copilot-instructions.md` ranks above `AGENTS.md`.
  Keep shared rules in `AGENTS.md`, Copilot-only behaviour in the bridge file.
- Zed: uses only the first matching file from its list, and
  `.github/copilot-instructions.md` appears before `AGENTS.md` in it. The
  Copilot file points back to `AGENTS.md`, so behaviour is preserved.
- OpenAI Codex: no `@` imports and a 32 KiB budget for instruction files.
  `AGENTS.md` stays self-contained and lean for this reason.
- Aider: no automatic discovery; the conventions file must be loaded
  explicitly.
- Cursor/Grok Build: reads `AGENTS.md`; a plain `.md` inside `.cursor/rules/`
  is ignored (files there must be `.mdc`).

## Holdouts (no AGENTS.md support)

| Tool | Native location |
| --- | --- |
| Amazon Q Developer | `.amazonq/rules/*.md` |
| Sourcegraph Cody | `.vscode/cody.json` |
| Tabnine | `.tabnine/guidelines/*.md` |
| Continue | `.continue/rules/*.md` |

Add their directories only when the project actually adopts the tool (R10).

## Adding a new tool file

1. The project adopts the tool in practice.
2. Check the vendor documentation for the native file name and behaviour.
3. Add a bridge file: import of `AGENTS.md` plus tool-specific notes, never a
   copy of a rule (R9).
4. Update this document and the agent support list in the README.

## Sources

- agents.md ecosystem overview: `https://agents.md`
- Claude Code memory docs: <https://code.claude.com/docs/en/memory>
- OpenAI Codex AGENTS.md docs: <https://learn.chatgpt.com/docs/agent-configuration/agents-md>
- GitHub Copilot custom instructions:
  <https://docs.github.com/en/copilot/how-tos/configure-custom-instructions/add-repository-instructions>
- Gemini CLI GEMINI.md docs:
  <https://github.com/google-gemini/gemini-cli/blob/main/docs/cli/gemini-md.md>
- Aider conventions:
  <https://aider.chat/docs/usage/conventions.html>
- opencode rules:
  <https://opencode.ai/docs/rules/>
