# Brings PopGTN/bible-data (Dec 2026 reorganisation + 110 new translations) into
# your Atrion/bible-data folder. It does NOT push: you review and push in GitHub Desktop.
# Run it from PowerShell inside your bible-data folder:
#   cd C:\Users\Atrion\Documents\GitHub\bible-data
#   powershell -ExecutionPolicy Bypass -File .\update_bible_data.ps1
$ErrorActionPreference = 'Stop'
function Git { & git @args; if ($LASTEXITCODE -ne 0) { throw "git $args failed" } }

if ((git status --porcelain) ) { throw "Your folder has uncommitted changes. Commit or discard them in GitHub Desktop first." }
Git checkout main
Git pull --ff-only origin main
if (-not (git remote | Select-String -SimpleMatch 'up')) { Git remote add up https://github.com/PopGTN/bible-data }
Git fetch up

# Your earlier copy of the upstream files came without its history, so tell git
# which upstream snapshot it already contains (nothing changes in your files).
Git -c user.name=update -c user.email=update@example.com merge -s ours --no-edit 32bb0c9

# Merge everything else from upstream, stopping before the commit.
& git -c user.name=update -c user.email=update@example.com merge --no-commit up/main
# (A "conflict" message for 3 files is expected; they are fixed just below.)
Git checkout --theirs README.md catalog/production/bibles.json catalog/translations.json

# Point the catalog at YOUR repo and keep your branding.
$utf8 = New-Object System.Text.UTF8Encoding($false)
foreach ($f in 'README.md','catalog/production/bibles.json','catalog/translations.json') {
  $t = [System.IO.File]::ReadAllText((Join-Path (Get-Location) $f), $utf8)
  $t = $t.Replace('PopGTN/bible-data','Atrion/bible-data').Replace('Data repository for the Basic Bible App.','Data repository for the From Gravel Hill Bible app.')
  [System.IO.File]::WriteAllText((Join-Path (Get-Location) $f), $t, $utf8)
}
Git add -A
Git -c user.name=update -c user.email=update@example.com commit -m "Merge upstream bible-data (Dec 2026)"

$left = git grep -l "PopGTN/bible-data" -- README.md catalog
if ($left) { Write-Warning "Still mentions PopGTN/bible-data: $left" } else { Write-Host "Catalog points at Atrion/bible-data." }
Write-Host "Done. Open GitHub Desktop, review, and push when you are happy."
