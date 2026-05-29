# sync-handoff.ps1 - Pull Yorizs handoff assets + wire on-demand memory routing.
# Lightweight: NO Playwright/npm reinstall. Safe to re-run anytime Yorizs pushes a new handoff.
# Usage (Woogyeong PowerShell):
#   irm https://raw.githubusercontent.com/momsolve7-rgb/momsolve-bootstrap/main/sync-handoff.ps1 | iex

$ErrorActionPreference = 'Continue'
$assistantDest = "$HOME\my-assistant"

Write-Host ""
Write-Host "===== Handoff Sync =====" -ForegroundColor Cyan
Write-Host ""

# 1. clone-or-pull shared operational repo (gets bootstrap/<asset>/ + INDEX.md)
if (-not (Test-Path $assistantDest)) {
  Write-Host "[1/2] cloning momsolve-assistant..." -ForegroundColor Yellow
  gh repo clone momsolve7-rgb/momsolve-assistant $assistantDest
} else {
  Write-Host "[1/2] git pull my-assistant..." -ForegroundColor Yellow
  Push-Location $assistantDest
  git pull
  Pop-Location
}

# 2. fetch canonical Woogyeong CLAUDE.md (memory separation + handoff routing).
#    -OutFile writes raw bytes -> Korean content preserved, no ANSI mangle.
Write-Host "[2/2] wiring handoff routing into CLAUDE.md..." -ForegroundColor Yellow
Invoke-WebRequest -UseBasicParsing "https://raw.githubusercontent.com/momsolve7-rgb/momsolve-bootstrap/main/claude-woogyeong.md" -OutFile "$HOME\CLAUDE.md"

Write-Host ""
Write-Host "===== SYNC COMPLETE =====" -ForegroundColor Green
Write-Host "Now open Claude Code and type the Korean phrase Yorizs sent you" -ForegroundColor Cyan
Write-Host "to load the reference-automation context." -ForegroundColor Cyan
Write-Host ""

# completion popup (local)
try {
  Add-Type -AssemblyName System.Windows.Forms
  Add-Type -AssemblyName System.Drawing
  $n = New-Object System.Windows.Forms.NotifyIcon
  $n.Icon = [System.Drawing.SystemIcons]::Information
  $n.Visible = $true
  $n.ShowBalloonTip(5000, 'Handoff Sync', 'Done. Open Claude Code and type the phrase from Yorizs.', 'Info')
  Start-Sleep -Seconds 6
  $n.Dispose()
} catch {}
