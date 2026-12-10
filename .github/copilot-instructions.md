# Copilot instructions - Wild Agentic Starter

The binding rules live in `AGENTS.md` at the repository root and in
`docs/rules/` (IDs `WD-<n>.<m>`); follow them. This file adds Copilot-specific
guidance only and never restates a rule (WD-10.1).

- Copilot ranks this file above `AGENTS.md`: keep shared rules in `AGENTS.md`
  and Copilot-only behaviour here.
- Path-scoped rules go in `.github/instructions/*.instructions.md` with an
  `applyTo` pattern in the frontmatter.
- Reusable prompt files live in `.github/prompts/`.
