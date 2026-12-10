#!/usr/bin/env bash
# Interactive setup: rebrand this template and fill the project facts.
# Run once, right after cloning. Windows: use setup.ps1.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
old_name="Wild Agentic Starter"
old_slug="wild-agentic-starter"

die() { printf '%s\n' "$*" >&2; exit 1; }

# Prompts go to stderr so that "$(ask ...)" captures only the answer,
# never the prompt text.
ask() {
  local prompt="$1" default="$2" answer
  printf '%s [%s]: ' "$prompt" "$default" >&2
  read -r answer
  if [ -n "$answer" ]; then printf '%s' "$answer"; else printf '%s' "$default"; fi
}

ask_optional() {
  local prompt="$1" answer
  printf '%s (optional, Enter to skip): ' "$prompt" >&2
  read -r answer
  printf '%s' "$answer"
}

validate_text() {
  case "$1" in
    *[/\\\&]*) die "Invalid value '$1': no /, \\ or & allowed" ;;
  esac
}

echo 'Wild Agentic Starter setup'
echo 'Press Enter to keep the default shown in brackets.'

name="$(ask 'Project name' "$old_name")"
validate_text "$name"

while true; do
  slug="$(ask 'Repository slug (lowercase, a-z 0-9 and hyphens)' "$old_slug")"
  [[ "$slug" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]] && break
  echo "Invalid slug: $slug"
done

holder="$(ask 'Copyright holder' 'Wild Devs')"
validate_text "$holder"

while true; do
  prefix="$(ask 'Rule ID prefix (uppercase, 2-6 letters)' 'WD')"
  [[ "$prefix" =~ ^[A-Z]{2,6}$ ]] && break
  echo "Invalid prefix: $prefix"
done

owner="$(ask_optional 'GitHub owner or org')"
validate_text "$owner"
runtime="$(ask_optional 'Language / runtime')"
pkgmgr="$(ask_optional 'Package manager / build tool')"
install_cmd="$(ask_optional 'Install command')"
dev_cmd="$(ask_optional 'Develop command')"
test_cmd="$(ask_optional 'Test command')"
lint_cmd="$(ask_optional 'Lint command')"

# Rebrand: project name and slug everywhere except the setup scripts.
files="$(grep -rl -e "$old_slug" -e "$old_name" "$root" \
  --exclude-dir=.git --exclude=setup.sh --exclude=setup.ps1 2>/dev/null || true)"
if [ -n "$files" ]; then
  while IFS= read -r file; do
    sed -i "s/$old_slug/$slug/g; s/$old_name/$name/g" "$file"
  done <<< "$files"
fi

# Rebrand: copyright holder (no-op when the default is kept).
if [ "$holder" != "Wild Devs" ]; then
  while IFS= read -r file; do
    sed -i "s/Wild Devs/$holder/g" "$file"
  done < <(grep -rl "Wild Devs" "$root" \
    --exclude-dir=.git --exclude=setup.sh --exclude=setup.ps1 || true)
fi

# Rebrand: rule ID prefix (no-op when the default is kept).
if [ "$prefix" != "WD" ]; then
  while IFS= read -r file; do
    sed -i "s/WD-/$prefix-/g" "$file"
  done < <(grep -rl "WD-" "$root" \
    --exclude-dir=.git --exclude=setup.sh --exclude=setup.ps1 || true)
fi

# Fill the GitHub links in the issue-template config, but only when the
# placeholders are still there: the kit adds, it never overwrites.
config="$root/.github/ISSUE_TEMPLATE/config.yml"
if grep -qF '<repo>' "$config"; then
  sed -i "s|<repo>|$slug|g" "$config"
  [ -n "$owner" ] && sed -i "s|<owner>|$owner|g" "$config"
else
  echo "skip $config: placeholders not found, not overwriting"
fi

# Fill the code owners, but only when the placeholder line is still there.
if [ -n "$owner" ]; then
  if grep -qF '# Every repository adopts a maintainer.' "$root/.github/CODEOWNERS"; then
    printf '* @%s\n' "$owner" > "$root/.github/CODEOWNERS"
  else
    echo "skip .github/CODEOWNERS: modified outside the template, not overwriting"
  fi
fi

# Managed blocks: replace the content between two markers.
replace_block() {
  local file="$1" begin="$2" end="$3" content="$4"
  if ! grep -qF "$begin" "$file" || ! grep -qF "$end" "$file"; then
    echo "skip $file: managed-block markers missing, not overwriting"
    return 0
  fi
  awk -v begin="$begin" -v end="$end" -v content="$content" '
    $0 == begin { print; print content; skip=1; next }
    $0 == end   { skip=0 }
    !skip { print }
  ' "$file" > "$file.tmp" && mv "$file.tmp" "$file"
}

cmd_line() {
  local cmd="$1" label="$2"
  if [ -n "$cmd" ]; then printf '    %s   # %s\n' "$cmd" "$label"
  else printf '    not set yet   # %s\n' "$label"; fi
}

commands="$({
  cmd_line "$install_cmd" 'install dependencies'
  cmd_line "$dev_cmd" 'run locally'
  cmd_line "$test_cmd" 'run the test suite'
  cmd_line "$lint_cmd" 'lint the code'
  printf '    ./scripts/lint-template.sh   # template self-check, works out of the box'
})"
replace_block "$root/AGENTS.md" \
  '<!-- setup:begin:commands -->' '<!-- setup:end:commands -->' "$commands"

stack="$({
  printf -- '- Language and runtime: %s\n' "${runtime:-not set yet}"
  printf -- '- Package manager and build tool: %s\n' "${pkgmgr:-not set yet}"
  printf -- '- Install command: %s\n' "${install_cmd:-not set yet}"
  printf -- '- Develop command: %s\n' "${dev_cmd:-not set yet}"
  printf -- '- Test command: %s\n' "${test_cmd:-not set yet}"
  printf -- '- Lint command: %s\n' "${lint_cmd:-not set yet}"
})"
replace_block "$root/docs/02_conventions.md" \
  '<!-- setup:begin:stack -->' '<!-- setup:end:stack -->' "$stack"

echo
echo "Setup complete for '$name' ($slug)."
echo 'Next: review the diff (especially the README community section),'
echo 'set the remaining fields in docs/02_conventions.md, commit.'
echo 'Files modified outside the template are left untouched; warnings above list them.'
