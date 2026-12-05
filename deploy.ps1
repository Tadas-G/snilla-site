# Publishes the Snilla pre-launch page (snilla.com) to GitHub Pages. Run in the terminal tab signed in as Tadas-G.
$ErrorActionPreference = 'Stop'
Set-Location 'C:\.claude\snilla\landing'
if (-not (Test-Path .git)) { git init -b main | Out-Null }
git config user.name 'Tadas-G'
git config user.email 'Tadas-G@users.noreply.github.com'
git add -A
git commit -m @'
Publish Snilla pre-launch page

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
'@
$exists = $true; try { gh repo view Tadas-G/snilla-site *> $null } catch { $exists = $false }
if (-not $exists -or $LASTEXITCODE -ne 0) {
  gh repo create Tadas-G/snilla-site --public --source . --remote origin --push
  gh api -X POST repos/Tadas-G/snilla-site/pages -f 'source[branch]=main' -f 'source[path]=/'
} else {
  git push origin main
}
gh api -X PUT repos/Tadas-G/snilla-site/pages -f cname=snilla.com
Write-Output 'SNILLA SITE DONE'
