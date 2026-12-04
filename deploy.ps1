# ListedIn main page — one-command publish (Windows PowerShell)
# Run from inside this folder:   powershell -ExecutionPolicy Bypass -File .\deploy.ps1
# Needs: Node.js, Git, GitHub CLI (gh auth login), and Cloudflare login (npx wrangler login)
$ErrorActionPreference = 'Continue'  # gh/git write normal messages to stderr
$Repo = 'RiduanAhmad15/mainpage'

Write-Host "1/3  Preparing git..." -ForegroundColor Cyan
if (-not (Test-Path .git)) { git init -b main | Out-Null }
git add -A
git diff --cached --quiet
if ($LASTEXITCODE -ne 0) { git commit -m "ListedIn main page update - Site Build by MohdR" | Out-Null }

Write-Host "2/3  Pushing to GitHub $Repo ..." -ForegroundColor Cyan
$null = gh repo view $Repo 2>&1
if ($LASTEXITCODE -ne 0) {
  gh repo create $Repo --public --description "ListedIn noticeboard home page (www.listedin.org) - v1.0 by MohdR" --source . --remote origin --push
} else {
  if (-not (git remote | Select-String -Quiet '^origin$')) { git remote add origin "https://github.com/$Repo.git" }
  git push -u origin main
}

Write-Host "3/3  Deploying to Cloudflare Worker 'mainpage' (www.listedin.org)..." -ForegroundColor Cyan
npx wrangler deploy

Write-Host "Done. Live at https://www.listedin.org (DNS + certificate can take a few minutes the first time)." -ForegroundColor Green
