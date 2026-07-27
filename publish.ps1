<#
  publish.ps1

  Copies approved skills from the master skills folder into this repo.

  One direction only: master -> here. Never the reverse. Edit skills in the
  master folder, then run this to refresh the public copies.

  This script never commits and never pushes. It copies files, tells you what
  changed, and stops. You review and commit yourself.

  Usage:
    .\publish.ps1           rehearse. Shows what would change, writes nothing.
    .\publish.ps1 -Apply    actually write the files.

  What gets published is decided by publish-list.txt.
  What must never be overwritten is decided by publish-hold.txt.
#>

param(
    [string]$MasterPath = "$env:USERPROFILE\.claude\skills",
    [switch]$Apply
)

$ErrorActionPreference = 'Stop'
$repoRoot = $PSScriptRoot

if (-not (Test-Path $MasterPath)) {
    throw "Master skills folder not found: $MasterPath"
}

# ---------------------------------------------------------------- read lists

function Read-ListFile($path) {
    if (-not (Test-Path $path)) { return @() }
    Get-Content $path | ForEach-Object { $_.Trim() } |
        Where-Object { $_ -ne '' -and -not $_.StartsWith('#') }
}

$entries = Read-ListFile (Join-Path $repoRoot 'publish-list.txt')
$hold    = Read-ListFile (Join-Path $repoRoot 'publish-hold.txt')

if ($entries.Count -eq 0) { throw "publish-list.txt is empty or missing. Nothing to publish." }

# ---------------------------------------------------------------- do the work

$new = 0; $updated = 0; $same = 0; $held = 0; $dashFiles = @()

foreach ($line in $entries) {

    # Split "project / skill + extra, extra" into its parts.
    $extras = @()
    if ($line.Contains('+')) {
        $bits   = $line.Split('+', 2)
        $line   = $bits[0].Trim()
        $extras = $bits[1].Split(',') | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne '' }
    }

    $parts = $line.Split('/') | ForEach-Object { $_.Trim() }
    if ($parts.Count -ne 2) { throw "Cannot read this line in publish-list.txt: $line" }
    $project, $skill = $parts

    $srcBase = Join-Path $MasterPath $skill
    if (-not (Test-Path $srcBase)) { throw "Skill '$skill' is listed but does not exist in $MasterPath" }

    # If the project and the skill share a name, the files sit directly in the
    # project folder. Otherwise the skill gets its own subfolder.
    if ($project -eq $skill) {
        $destBase = Join-Path $repoRoot $project
    } else {
        $destBase = Join-Path (Join-Path $repoRoot $project) $skill
    }

    foreach ($rel in @('SKILL.md') + $extras) {

        $src = Join-Path $srcBase $rel
        if (-not (Test-Path $src)) { throw "Listed file is missing from master: $skill/$rel" }

        $dst    = Join-Path $destBase $rel
        $relKey = $dst.Substring($repoRoot.Length + 1).Replace('\', '/')

        if ($hold -contains $relKey) {
            Write-Host ("  HELD      {0}" -f $relKey) -ForegroundColor DarkYellow
            $held++
            continue
        }

        $content = [IO.File]::ReadAllText($src)

        # An em dash is the long one. Drew's rule is that public text has none.
        # This only warns. Fix it in master, not here, so the fix sticks.
        if ($content.Contains([char]0x2014)) { $dashFiles += "$skill/$rel" }

        $exists = Test-Path $dst
        if ($exists -and ([IO.File]::ReadAllText($dst) -eq $content)) {
            $same++
            continue
        }

        if ($Apply) {
            $dir = Split-Path $dst -Parent
            if (-not (Test-Path $dir)) { $null = New-Item -ItemType Directory -Force -Path $dir }
            [IO.File]::WriteAllText($dst, $content, [Text.UTF8Encoding]::new($false))
        }

        if ($exists) {
            Write-Host ("  updated   {0}" -f $relKey) -ForegroundColor Cyan
            $updated++
        } else {
            Write-Host ("  new       {0}" -f $relKey) -ForegroundColor Green
            $new++
        }
    }
}

# ---------------------------------------------------------------- report

Write-Host ""
Write-Host ("{0} new, {1} updated, {2} unchanged, {3} held" -f $new, $updated, $same, $held)

if ($dashFiles.Count -gt 0) {
    Write-Host ""
    Write-Host "Em dashes found in master. Fix these in the master folder:" -ForegroundColor Yellow
    $dashFiles | Sort-Object -Unique | ForEach-Object { Write-Host ("  " + $_) -ForegroundColor Yellow }
}

if (-not $Apply) {
    Write-Host ""
    Write-Host "Rehearsal only. Nothing was written. Run with -Apply to write." -ForegroundColor Magenta
} elseif ($new + $updated -gt 0) {
    Write-Host ""
    Write-Host "Files written. Review with 'git diff', then commit." -ForegroundColor Magenta
}
