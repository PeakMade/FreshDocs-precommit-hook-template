Write-Host "Installing reusable pre-commit docs/changelog hook..." -ForegroundColor Cyan

if (-not (Test-Path ".git")) {
    Write-Host "Run this script from a git repository root." -ForegroundColor Red
    exit 1
}

if (-not (Test-Path ".githooks\pre-commit.ps1")) {
    Write-Host "Missing .githooks\pre-commit.ps1 in current directory." -ForegroundColor Red
    exit 1
}

New-Item -ItemType Directory -Path ".git\hooks" -Force | Out-Null

$targetHook = ".git\hooks\pre-commit"
$wrapper = @"
#!/bin/sh
powershell.exe -ExecutionPolicy Bypass -File "`$(git rev-parse --show-toplevel)/.githooks/pre-commit.ps1"
exit `$?
"@

Set-Content -Path $targetHook -Value $wrapper -NoNewline

if (-not (Test-Path "hook-doc-policy.json")) {
    Write-Host "Warning: hook-doc-policy.json not found in repo root." -ForegroundColor Yellow
    Write-Host "Copy and customize it before committing." -ForegroundColor Yellow
}

Write-Host "Installed .git/hooks/pre-commit" -ForegroundColor Green
