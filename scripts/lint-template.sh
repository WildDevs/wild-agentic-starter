#!/usr/bin/env bash
# Structural self-check for this template. Runs locally and in CI.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
fail=0
say() { printf '%s\n' "$*"; }

required=(
  AGENTS.md
  CLAUDE.md
  GEMINI.md
  QWEN.md
  CONVENTIONS.md
  README.md
  LICENSE
  CONTRIBUTING.md
  SECURITY.md
  CODE_OF_CONDUCT.md
  CHANGELOG.md
  .gitlab-ci.yml
  .gitlab/issue_templates/bug.md
  .gitlab/issue_templates/feature.md
  .gitlab/merge_request_templates/default.md
  .gitea/workflows/lint.yml
  .gitea/ISSUE_TEMPLATE/bug.md
  .gitea/ISSUE_TEMPLATE/feature.md
  .gitea/PULL_REQUEST_TEMPLATE.md
  scripts/setup.sh
  scripts/setup.ps1
  .github/copilot-instructions.md
  .github/PULL_REQUEST_TEMPLATE.md
  .github/dependabot.yml
)

for file in "${required[@]}"; do
  if [ ! -f "$root/$file" ]; then
    say "missing: $file"
    fail=1
  fi
done

bridges=(
  CLAUDE.md
  GEMINI.md
  QWEN.md
  CONVENTIONS.md
  .github/copilot-instructions.md
)

for file in "${bridges[@]}"; do
  if ! grep -q "AGENTS.md" "$root/$file"; then
    say "$file does not reference AGENTS.md"
    fail=1
  fi
done

# Gitignore checks need a git repository; a kit copied into a project
# directory may run before git init, so skip the checks there.
if git -C "$root" rev-parse --git-dir >/dev/null 2>&1; then
  for file in CLAUDE.local.md QWEN.local.md .env; do
    if ! git -C "$root" check-ignore -q "$file"; then
      say "$file is not gitignored"
      fail=1
    fi
  done
else
  say "no git repository found; skipping gitignore checks"
fi

# The setup scripts write into these managed blocks; both markers must exist.
for pair in \
  "AGENTS.md:<!-- setup:begin:commands -->" \
  "AGENTS.md:<!-- setup:end:commands -->" \
  "docs/02_conventions.md:<!-- setup:begin:stack -->" \
  "docs/02_conventions.md:<!-- setup:end:stack -->"; do
  file="${pair%%:*}"
  marker="${pair#*:}"
  if ! grep -qF "$marker" "$root/$file"; then
    say "missing marker $marker in $file"
    fail=1
  fi
done

# The rule files must exist and be indexed by AGENTS.md.
rulefiles=(
  01-language.md
  02-repository-structure.md
  03-naming-and-placement.md
  04-change-discipline.md
  05-testing.md
  06-documentation.md
  07-security-and-secrets.md
  08-git-workflow.md
  09-issues.md
  10-ai-tooling.md
  11-repository-hygiene.md
)
for file in "${rulefiles[@]}"; do
  if [ ! -f "$root/docs/rules/$file" ]; then
    say "missing: docs/rules/$file"
    fail=1
  fi
done
if ! grep -q "docs/rules/" "$root/AGENTS.md"; then
  say "AGENTS.md does not reference docs/rules/"
  fail=1
fi

if [ "$fail" -ne 0 ]; then
  say "template self-check failed"
  exit 1
fi

say "template self-check passed"
