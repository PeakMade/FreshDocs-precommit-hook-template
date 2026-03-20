$ErrorActionPreference = "Stop"

$repoRoot = git rev-parse --show-toplevel
if (-not $repoRoot) {
    Write-Host "Unable to determine git repository root." -ForegroundColor Red
    exit 1
}

$policyPath = Join-Path $repoRoot "hook-doc-policy.json"
if (-not (Test-Path $policyPath)) {
    Write-Host "Missing hook policy file: hook-doc-policy.json" -ForegroundColor Red
    Write-Host "Create it from the template before committing." -ForegroundColor Yellow
    exit 1
}

$policy = Get-Content -Raw -Path $policyPath | ConvertFrom-Json

$stagedFiles = git diff --cached --name-only
if (-not $stagedFiles -or $stagedFiles.Count -eq 0) {
    exit 0
}

function Test-MatchAnyPattern {
    param (
        [string]$Path,
        [array]$Patterns
    )

    foreach ($pattern in $Patterns) {
        if ($Path -match $pattern) {
            return $true
        }
    }

    return $false
}

$codeChanged = $false
$docsUpdated = $false

foreach ($file in $stagedFiles) {
    if (-not $codeChanged -and (Test-MatchAnyPattern -Path $file -Patterns $policy.code_patterns)) {
        $codeChanged = $true
    }

    if (-not $docsUpdated -and (Test-MatchAnyPattern -Path $file -Patterns $policy.required_doc_patterns)) {
        $docsUpdated = $true
    }

    if ($codeChanged -and $docsUpdated) {
        break
    }
}

if (-not $codeChanged) {
    exit 0
}

if ($docsUpdated) {
    Write-Host "Documentation/changelog update detected." -ForegroundColor Green
    exit 0
}

Write-Host ""
Write-Host "==============================================" -ForegroundColor Yellow
Write-Host "   DOCUMENTATION + CHANGELOG CHECK" -ForegroundColor Yellow
Write-Host "==============================================" -ForegroundColor Yellow
Write-Host "Code/config changes were staged without matching docs/changelog updates." -ForegroundColor Red
Write-Host ""
Write-Host "Expected one of the patterns from required_doc_patterns in hook-doc-policy.json" -ForegroundColor Cyan
Write-Host "Examples: README.md, docs/*, CHANGELOG.md" -ForegroundColor Cyan
Write-Host ""
Write-Host "AI_ACTION_REQUIRED=true" -ForegroundColor Magenta
Write-Host "AI_ACTION=Update documentation and changelog files, stage them, then retry commit" -ForegroundColor Magenta
Write-Host "AI_POLICY_FILE=hook-doc-policy.json" -ForegroundColor Magenta
Write-Host "AI_STAGED_FILES_START" -ForegroundColor DarkGray
foreach ($file in $stagedFiles) {
    Write-Host $file -ForegroundColor DarkGray
}
Write-Host "AI_STAGED_FILES_END" -ForegroundColor DarkGray
Write-Host ""

$mode = "$($policy.mode)".ToLowerInvariant()
if ($mode -eq "strict") {
    Write-Host "Commit blocked (strict mode)." -ForegroundColor Red
    Write-Host "Human: update docs/changelog and run git add before committing again." -ForegroundColor Yellow
    Write-Host "AI agent: apply docs/changelog updates now, stage them, then re-run commit." -ForegroundColor Yellow
    exit 1
}

$response = Read-Host "Reminder mode: continue with commit? [y/N]"
if ($response -match '^[yY]') {
    Write-Host "Proceeding with commit." -ForegroundColor Green
    exit 0
}

Write-Host "Commit cancelled." -ForegroundColor Red
exit 1
