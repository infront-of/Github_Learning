# demo-workflow.ps1
# Hands-on practice: create a file, stage it, and commit it locally.
# This script only works inside a Git repository. It does NOT push anything.
# Usage:  powershell -ExecutionPolicy Bypass -File .\demo-workflow.ps1

$ErrorActionPreference = "Stop"

# Make sure we are inside a git repo
git rev-parse --is-inside-work-tree 2>$null | Out-Null
if ($LASTEXITCODE -ne 0) {
    Write-Host "Not inside a Git repo. Run 'git init' first, or 'git clone <url>'." -ForegroundColor Red
    exit 1
}

function Show-Step($msg) {
    Write-Host ""
    Write-Host ">>> $msg" -ForegroundColor Cyan
}

Show-Step "Creating practice file examples/practice.txt"
$dir = Join-Path (Get-Location) "examples"
if (!(Test-Path $dir)) { New-Item -ItemType Directory -Path $dir | Out-Null }
$file = Join-Path $dir "practice.txt"
"Practiced on $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')" | Out-File -Encoding utf8 -FilePath $file

Show-Step "git status (before add)"
git status

Show-Step "git add examples/practice.txt"
git add $file

Show-Step "git status (after add)"
git status

Show-Step "git commit"
git commit -m "demo: add practice file via demo-workflow.ps1"

Show-Step "git log --oneline (last 3 commits)"
git log --oneline -3

Write-Host ""
Write-Host "Practice complete. Now try: git pull ; git push" -ForegroundColor Green
