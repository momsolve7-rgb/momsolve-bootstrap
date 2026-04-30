# Woogyeong PC setup - meta ad scraper operator access + separate personal records
# Yorizs PC memory (my-assistant) and Woogyeongs memory (my-records) are separate repos
# Woogyeongs records never sync to Yorizs PC

$ErrorActionPreference = 'Continue'
$assistantDest = "$HOME\my-assistant"
$recordsDest = "$HOME\my-records"

Write-Host ""
Write-Host "===== Woogyeong PC Setup =====" -ForegroundColor Cyan
Write-Host ""

# 1. shared operational repo
if (-not (Test-Path $assistantDest)) {
  Write-Host "[1/6] cloning momsolve-assistant..." -ForegroundColor Yellow
  gh repo clone momsolve7-rgb/momsolve-assistant $assistantDest
} else {
  Write-Host "[1/6] my-assistant exists, running git pull..." -ForegroundColor Yellow
  Push-Location $assistantDest; git pull; Pop-Location
}

# 2. personal records repo (create if missing)
Write-Host "[2/6] setting up personal records repo..." -ForegroundColor Yellow
$exists = $false
try { gh repo view momsolve7-rgb/momsolve-woogyeong-records 2>$null | Out-Null; $exists = $? } catch {}
if (-not $exists) {
  Write-Host "    creating private repo momsolve-woogyeong-records..."
  gh repo create momsolve7-rgb/momsolve-woogyeong-records --private --description "Woogyeong personal memory and work records (separate from Yorizs PC, archive only)" --add-readme
}
if (-not (Test-Path $recordsDest)) {
  gh repo clone momsolve7-rgb/momsolve-woogyeong-records $recordsDest
}

# 3. memory folder init
$wmem = "$recordsDest\memory"
if (-not (Test-Path $wmem)) { New-Item -Type Directory $wmem -Force | Out-Null }
if (-not (Test-Path "$wmem\MEMORY.md")) {
  "# Woogyeong Memory Index`n`n(Claude Code will auto add behavior rules and work records here over time)" | Set-Content "$wmem\MEMORY.md" -Encoding UTF8
}

# 4. CLAUDE.md (Woogyeong)
$claudeMd = @"
# Woogyeong PC Global Rules

## Single Memory Store (Woogyeong personal)
- Canonical path: ``$wmem``
- This folder = momsolve-woogyeong-records private repo
- Yorizs PC memory (my-assistant) NEVER syncs here

## Yorizs Operational Assets (reference plus operational permission)
- Path: ``$assistantDest`` (momsolve-assistant repo, shared between PCs)
- Operational code edits (brands.json, scrape.js, plist) = git push OK
- Yorizs memory = read-only reference

## GitHub Sync
- ``my-records`` (Woogyeong own): PUSH auto, PULL on explicit request only
- ``my-assistant`` (Yorizs assets): PUSH auto, PULL on explicit request only

## AI Assistant Name
Free choice. Edit memory/user_ai_identity.md as you like.
"@
$claudeMd | Set-Content "$HOME\CLAUDE.md" -Encoding UTF8

# 5. meta_ad_scraper dependencies
Write-Host "[3/6] installing Playwright and npm deps (about 3 min)..." -ForegroundColor Yellow
Push-Location "$assistantDest\working\meta_ad_scraper"
npm install 2>&1 | Out-Null
npx playwright install chromium 2>&1 | Out-Null
Pop-Location

# 6. mac SSH key
Write-Host "[4/6] generating mac SSH key..." -ForegroundColor Yellow
$sshDir = "$HOME\.ssh"
if (-not (Test-Path $sshDir)) { New-Item -Type Directory $sshDir -Force | Out-Null }
$keyPath = "$sshDir\id_ed25519_momsolve_mac"
if (-not (Test-Path $keyPath)) {
  ssh-keygen -t ed25519 -f $keyPath -N '""' -C "$env:USERNAME-momsolve-pc" | Out-Null
  icacls $keyPath /inheritance:r /grant:r "${env:USERNAME}:R" | Out-Null
}

# 7. public key to clipboard
Write-Host "[5/6] copying public key to clipboard..." -ForegroundColor Yellow
$pub = Get-Content "$keyPath.pub" -Raw
$pub.Trim() | Set-Clipboard

# 8. records repo initial commit
Write-Host "[6/6] initial commit on records repo..." -ForegroundColor Yellow
Push-Location $recordsDest
git add . 2>&1 | Out-Null
git commit -m "init: Woogyeong memory folder" 2>&1 | Out-Null
git push 2>&1 | Out-Null
Pop-Location

Write-Host ""
Write-Host "===== SETUP COMPLETE =====" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "  (a) Public key already in clipboard. Send to Yorizs via messenger (Ctrl+V)."
Write-Host "  (b) When Yorizs sends .env content, paste it into:"
Write-Host "      notepad $assistantDest\working\meta_ad_scraper\.env"
Write-Host "  (c) After Yorizs confirms mac registration, verify:"
Write-Host "      ssh -i $keyPath ahmongjlab-ai@192.168.0.35 whoami"
Write-Host "      result = ahmongjlab-ai means success"
Write-Host ""
Write-Host "Public key (already in clipboard):" -ForegroundColor Gray
Write-Host $pub.Trim()
Write-Host ""
