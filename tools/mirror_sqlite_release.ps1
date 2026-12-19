# Copies the prebuilt Bible databases (the sqlite-v6 release of PopGTN/bible-data)
# into a release of YOUR repository, so the app's downloads keep working.
#
# Why: catalog/production/bibles.json points the app at
#   https://github.com/Atrion/bible-data/releases/download/sqlite-v6/<id>.sqlite.gz
# but a GitHub fork does not copy releases, so those addresses are empty until this
# is run once.
#
# It does NOT push anything to git. It downloads each file, checks it against the
# size and SHA-256 written in your catalog, and uploads only files that match.
# Safe to run again: files already in your release are skipped.
#
# Needs the GitHub CLI (https://cli.github.com/), signed in:  gh auth login
# Run from PowerShell inside your bible-data folder:
#   cd C:\Users\Atrion\Documents\GitHub\bible-data
#   powershell -ExecutionPolicy Bypass -File .\tools\mirror_sqlite_release.ps1
#
# Without the GitHub CLI: run it anyway with  -DownloadOnly ; it leaves the checked
# files in .\sqlite-v6-files . Then on GitHub: Releases > Draft a new release, tag
# sqlite-v6, drag all the files in, Publish.
param(
  [string]$Source = 'PopGTN/bible-data',
  [string]$Target = 'Atrion/bible-data',
  [string]$Tag = 'sqlite-v6',
  [switch]$DownloadOnly
)
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'

$catalogPath = Join-Path (Get-Location) 'catalog\production\bibles.json'
if (-not (Test-Path $catalogPath)) { throw "Run this from your bible-data folder (catalog\production\bibles.json not found)." }
$catalog = Get-Content $catalogPath -Raw -Encoding UTF8 | ConvertFrom-Json

$wanted = @()
foreach ($t in $catalog.translations) {
  foreach ($a in $t.artifacts) {
    if ($a.format -eq 'sqlite_gz') {
      $wanted += [pscustomobject]@{ Id = $t.id; File = $a.fileName; Size = [int64]$a.sizeBytes; Sha = ([string]$a.sha256).ToLower() }
    }
  }
}
Write-Host "$($wanted.Count) database files listed in the catalog."

$dir = Join-Path (Get-Location) 'sqlite-v6-files'
New-Item -ItemType Directory -Force -Path $dir | Out-Null

$have = @{}
if (-not $DownloadOnly) {
  if (-not (Get-Command gh -ErrorAction SilentlyContinue)) { throw "GitHub CLI (gh) not found. Install it, or run with -DownloadOnly." }
  gh release view $Tag --repo $Target *> $null
  if ($LASTEXITCODE -ne 0) {
    Write-Host "Creating release $Tag in $Target ..."
    gh release create $Tag --repo $Target --title "Prebuilt Bible databases ($Tag)" --notes "Gzipped SQLite databases used by the app's translation downloads. Copied from $Source and checked against the size and SHA-256 in catalog/production/bibles.json."
    if ($LASTEXITCODE -ne 0) { throw "Could not create the release." }
  }
  $json = gh release view $Tag --repo $Target --json assets | ConvertFrom-Json
  foreach ($a in $json.assets) { $have[$a.name] = $true }
}

$bad = @(); $done = 0; $skipped = 0
foreach ($w in $wanted) {
  if ($have.ContainsKey($w.File)) { $skipped++; continue }
  $path = Join-Path $dir $w.File
  $ok = $false
  if (Test-Path $path) { $ok = ((Get-FileHash $path -Algorithm SHA256).Hash.ToLower() -eq $w.Sha) }
  if (-not $ok) {
    $url = "https://github.com/$Source/releases/download/$Tag/$($w.File)"
    Write-Host "Downloading $($w.File) ..."
    Invoke-WebRequest -Uri $url -OutFile $path
    $ok = ((Get-FileHash $path -Algorithm SHA256).Hash.ToLower() -eq $w.Sha) -and ((Get-Item $path).Length -eq $w.Size)
  }
  if (-not $ok) { Write-Warning "$($w.File): does not match the catalog, NOT uploaded."; $bad += $w.File; Remove-Item $path -ErrorAction SilentlyContinue; continue }
  if (-not $DownloadOnly) {
    gh release upload $Tag $path --repo $Target --clobber
    if ($LASTEXITCODE -ne 0) { throw "Upload of $($w.File) failed." }
  }
  $done++
}
Write-Host "Done. Checked and handled: $done, already in the release: $skipped, rejected: $($bad.Count)."
if ($bad.Count -gt 0) { Write-Host "Rejected: $($bad -join ', ')"; exit 1 }
