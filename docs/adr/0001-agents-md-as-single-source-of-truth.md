# 1. AGENTS.md as the single source of truth for agent rules

Status: accepted
Date: 2026-12-10

## Context

Coding agents read different instruction files: most read `AGENTS.md`, while
Claude Code, Gemini CLI, Qwen Code and GitHub Copilot have native files that
can suppress it. Maintaining rules per tool leads to duplicated, drifting
copies. A template meant to be forked needs one place where a rule exists
exactly once, and bridges for the tools whose native file would otherwise hide
it.

## Decision

Project rules live in `docs/rules/`, one topic file per concern, with
stable, citable IDs (`WD-<n>.<m>`) and a Check statement per rule.
`AGENTS.md` at the repository root is the hub every coding agent auto-loads:
it indexes the rule files and carries the rules that are easy to get wrong,
the Definition of Done and the workflow, so tools that only inject
`AGENTS.md` still receive the essentials. Bridge files (`CLAUDE.md`,
`GEMINI.md`, `QWEN.md`, `CONVENTIONS.md`, `.github/copilot-instructions.md`)
import `AGENTS.md` and carry tool-specific notes only. No rules folder with a
magic path, no second copy of a rule. The tool matrix and the procedure for
adding new tool files live in `docs/ai/tool-matrix.md`.

## Consequences

- A rule changes in exactly one place (`docs/rules/`) and is cited everywhere
  by its ID.
- `AGENTS.md` stays lean and self-contained: OpenAI Codex does not expand
  `@` imports and caps instruction files at 32 KiB, so the hub carries the
  most critical rules inline.
- Bridge files must stay pure imports (WD-10.1); a rule placed only in a
  bridge is invisible to most tools.
- Adopting a new tool is a documented, three-step change, not a rewrite.
