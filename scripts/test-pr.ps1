# Usage: .\scripts\test-pr.ps1 42
# Switches to pull request #42 and opens the site in your browser.
# When you're done: git checkout main
param([Parameter(Mandatory)][int]$Pr)
$ErrorActionPreference = 'Stop'

if (git status --porcelain) {
    Write-Host "You have unsaved changes in this folder. Commit or stash them first." -ForegroundColor Red
    exit 1
}

git fetch origin "pull/$Pr/head:pr-$Pr" --force
git checkout "pr-$Pr"
Start-Process (Join-Path $PSScriptRoot '..\index.html')
Write-Host "Now on PR #$Pr. Run 'git checkout main' when you're done." -ForegroundColor Green
