# setup-git.ps1
# Interactive helper to configure Git identity (user.name / user.email).
# Usage:  powershell -ExecutionPolicy Bypass -File .\setup-git.ps1

Write-Host "=== Git identity setup ===" -ForegroundColor Cyan

$name  = Read-Host "Enter your GitHub username"
$email = Read-Host "Enter your GitHub email"

if ([string]::IsNullOrWhiteSpace($name) -or [string]::IsNullOrWhiteSpace($email)) {
    Write-Host "Name or email is empty. Aborted." -ForegroundColor Red
    exit 1
}

git config --global user.name $name
git config --global user.email $email
git config --global init.defaultBranch main
git config --global core.autocrlf true
git config --global credential.helper manager

Write-Host ""
Write-Host "Done. Current global config:" -ForegroundColor Green
git config --global --list
Write-Host ""
Write-Host "Next: create a repository on https://github.com/new" -ForegroundColor Yellow
