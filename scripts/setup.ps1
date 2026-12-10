# Interactive setup: rebrand this template and fill the project facts.
# Run once, right after cloning. Linux/macOS: use setup.sh.
$ErrorActionPreference = 'Stop'

$root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$oldName = 'Wild Agentic Starter'
$oldSlug = 'wild-agentic-starter'

function Ask([string]$prompt, [string]$default) {
    $answer = Read-Host "$prompt [$default]"
    if ([string]::IsNullOrWhiteSpace($answer)) { return $default }
    return $answer.Trim()
}

function Ask-Optional([string]$prompt) {
    $answer = Read-Host "$prompt (optional, Enter to skip)"
    return $answer.Trim()
}

function Test-Text([string]$value) {
    if ($value -match '[/\\&]') {
        throw "Invalid value '$value': no /, \ or & allowed"
    }
}

Write-Host 'Wild Agentic Starter setup'
Write-Host 'Press Enter to keep the default shown in brackets.'

$name = Ask 'Project name' $oldName
Test-Text $name

do {
    $slug = Ask 'Repository slug (lowercase, a-z 0-9 and hyphens)' $oldSlug
    $valid = $slug -match '^[a-z0-9]+(-[a-z0-9]+)*$'
    if (-not $valid) { Write-Host "Invalid slug: $slug" }
} while (-not $valid)

$holder = Ask 'Copyright holder' 'Wild Devs'
Test-Text $holder

do {
    $prefix = Ask 'Rule ID prefix (uppercase, 2-6 letters)' 'WD'
    $validPrefix = $prefix -match '^[A-Z]{2,6}$'
    if (-not $validPrefix) { Write-Host "Invalid prefix: $prefix" }
} while (-not $validPrefix)

$owner = Ask-Optional 'GitHub owner or org'
Test-Text $owner
$runtime = Ask-Optional 'Language / runtime'
$pkgmgr = Ask-Optional 'Package manager / build tool'
$installCmd = Ask-Optional 'Install command'
$devCmd = Ask-Optional 'Develop command'
$testCmd = Ask-Optional 'Test command'
$lintCmd = Ask-Optional 'Lint command'

function Get-TemplateFiles {
    Get-ChildItem -Path $root -Recurse -File |
        Where-Object {
            $_.FullName -notmatch '\\\.git\\' -and
            $_.Name -notin @('setup.sh', 'setup.ps1')
        }
}

# Rebrand: project name, slug and copyright holder everywhere except the
# setup scripts themselves.
foreach ($file in Get-TemplateFiles) {
    $text = Get-Content -Raw -LiteralPath $file.FullName
    $new = $text.Replace($oldSlug, $slug).Replace($oldName, $name)
    if ($holder -ne 'Wild Devs') {
        $new = $new.Replace('Wild Devs', $holder)
    }
    if ($prefix -ne 'WD') {
        $new = $new.Replace('WD-', $prefix + '-')
    }
    if ($new -ne $text) {
        Set-Content -NoNewline -LiteralPath $file.FullName -Value $new
    }
}

# Fill the GitHub links in the issue-template config, but only when the
# placeholders are still there: the kit adds, it never overwrites.
$config = Join-Path $root '.github/ISSUE_TEMPLATE/config.yml'
$text = Get-Content -Raw -LiteralPath $config
if ($text.Contains('<repo>')) {
    $text = $text.Replace('<repo>', $slug)
    if ($owner) { $text = $text.Replace('<owner>', $owner) }
    Set-Content -NoNewline -LiteralPath $config -Value $text
} else {
    Write-Warning "skip $config : placeholders not found, not overwriting"
}

# Fill the code owners, but only when the placeholder line is still there.
if ($owner) {
    $ownersPath = Join-Path $root '.github/CODEOWNERS'
    if ((Get-Content -Raw -LiteralPath $ownersPath).Contains('# Every repository adopts a maintainer.')) {
        Set-Content -NoNewline -LiteralPath $ownersPath "* @$owner`n"
    } else {
        Write-Warning 'skip .github/CODEOWNERS: modified outside the template, not overwriting'
    }
}

# Managed blocks: replace the content between two markers.
function Replace-Block([string]$path, [string]$begin, [string]$end, [string]$content) {
    $text = Get-Content -Raw -LiteralPath $path
    if (-not ($text.Contains($begin) -and $text.Contains($end))) {
        Write-Warning "skip $path : managed-block markers missing, not overwriting"
        return
    }
    $pattern = '(?s)' + [regex]::Escape($begin) + '.*?' + [regex]::Escape($end)
    $replacement = $begin + "`n" + $content + "`n" + $end
    $text = [regex]::Replace($text, $pattern, { param($m) $replacement })
    Set-Content -NoNewline -LiteralPath $path -Value $text
}

function Cmd-Line([string]$cmd, [string]$label) {
    if ($cmd) { return "    $cmd   # $label" }
    return "    not set yet   # $label"
}

$commands = @(
    (Cmd-Line $installCmd 'install dependencies'),
    (Cmd-Line $devCmd 'run locally'),
    (Cmd-Line $testCmd 'run the test suite'),
    (Cmd-Line $lintCmd 'lint the code'),
    '    ./scripts/lint-template.sh   # template self-check, works out of the box'
) -join "`n"
Replace-Block (Join-Path $root 'AGENTS.md') `
    '<!-- setup:begin:commands -->' '<!-- setup:end:commands -->' $commands

$stack = @(
    "- Language and runtime: $(if ($runtime) { $runtime } else { 'not set yet' })",
    "- Package manager and build tool: $(if ($pkgmgr) { $pkgmgr } else { 'not set yet' })",
    "- Install command: $(if ($installCmd) { $installCmd } else { 'not set yet' })",
    "- Develop command: $(if ($devCmd) { $devCmd } else { 'not set yet' })",
    "- Test command: $(if ($testCmd) { $testCmd } else { 'not set yet' })",
    "- Lint command: $(if ($lintCmd) { $lintCmd } else { 'not set yet' })"
) -join "`n"
Replace-Block (Join-Path $root 'docs/02_conventions.md') `
    '<!-- setup:begin:stack -->' '<!-- setup:end:stack -->' $stack

Write-Host ''
Write-Host "Setup complete for '$name' ($slug)."
Write-Host 'Next: review the diff (especially the README community section),'
Write-Host 'set the remaining fields in docs/02_conventions.md, commit.'
