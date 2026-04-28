# ============================================================================
# 팀원용 Claude Code 부트스트랩 설치 스크립트 (Windows / PowerShell)
# ----------------------------------------------------------------------------
# 사용법 (팀원 PC PowerShell 에서 1줄):
#   irm https://raw.githubusercontent.com/momsolve7-rgb/momsolve-bootstrap/main/install.ps1 | iex
#
# 동작:
#   1) winget 으로 개발 툴 설치 (Node.js LTS, GitHub CLI, Python 3.12)
#   2) C:\Users\<로그인>\my-assistant\memory\ 폴더 생성
#   3) 행동 규칙 메모리 파일들 + CLAUDE.md 다운로드 배치
#   4) 완료 후 다음 단계 안내
#
# 전제: Git for Windows, Chrome 은 이미 설치되어 있음 (회사 PC 기본)
# ============================================================================

$ErrorActionPreference = 'Stop'

$REPO_RAW = 'https://raw.githubusercontent.com/momsolve7-rgb/momsolve-bootstrap/main'
$HOME_DIR = $env:USERPROFILE
$ASSIST   = Join-Path $HOME_DIR 'my-assistant'
$MEMDIR   = Join-Path $ASSIST   'memory'

Write-Host ''
Write-Host '==============================================' -ForegroundColor Cyan
Write-Host ' Claude Code 팀원용 부트스트랩 설치 시작' -ForegroundColor Cyan
Write-Host '==============================================' -ForegroundColor Cyan
Write-Host ''

# ----------------------------------------------------------------------------
# 1. winget 도구 설치
# ----------------------------------------------------------------------------
function Install-IfMissing($id, $name) {
    Write-Host "[$name] 확인 중..." -ForegroundColor Yellow
    $check = winget list --id $id --exact 2>$null | Out-String
    if ($check -match $id) {
        Write-Host "  -> 이미 설치됨, 건너뜀" -ForegroundColor Green
    } else {
        Write-Host "  -> 설치 시작" -ForegroundColor Yellow
        winget install --id $id --exact --silent --accept-source-agreements --accept-package-agreements
        Write-Host "  -> 설치 완료" -ForegroundColor Green
    }
}

Install-IfMissing 'OpenJS.NodeJS.LTS' 'Node.js LTS'
Install-IfMissing 'GitHub.cli'        'GitHub CLI'
Install-IfMissing 'Python.Python.3.12' 'Python 3.12'

# ----------------------------------------------------------------------------
# 2. my-assistant 폴더 생성
# ----------------------------------------------------------------------------
Write-Host ''
Write-Host "[my-assistant 폴더] $ASSIST" -ForegroundColor Yellow
if (-not (Test-Path $MEMDIR)) {
    New-Item -ItemType Directory -Path $MEMDIR -Force | Out-Null
    Write-Host '  -> 생성 완료' -ForegroundColor Green
} else {
    Write-Host '  -> 이미 존재함' -ForegroundColor Green
}

# ----------------------------------------------------------------------------
# 3. CLAUDE.md + 메모리 파일 다운로드
# ----------------------------------------------------------------------------
function Fetch-File($relativeUrl, $destPath) {
    $url = "$REPO_RAW/$relativeUrl"
    Write-Host "  fetch: $relativeUrl" -ForegroundColor Gray
    Invoke-WebRequest -Uri $url -OutFile $destPath -UseBasicParsing
}

Write-Host ''
Write-Host '[행동 규칙 + CLAUDE.md 다운로드]' -ForegroundColor Yellow

$claudeMd = Join-Path $HOME_DIR 'CLAUDE.md'
Fetch-File 'CLAUDE.md' $claudeMd

$memoryFiles = @(
    'MEMORY.md',
    'user_ai_identity.md',
    'feedback_core_rules.md',
    'feedback_work_process.md',
    'feedback_communication_style.md',
    'feedback_polite_form.md',
    'feedback_no_confirm.md',
    'feedback_time_estimate_upfront.md',
    'feedback_preserve_verbatim.md',
    'feedback_session_context_hygiene.md',
    'feedback_interruption_signal.md',
    'feedback_option_tradeoffs.md',
    'feedback_exhaust_access_paths.md',
    'feedback_permission_prompts.md',
    'feedback_opt_in_features.md',
    'feedback_ai_mode_suggestion.md',
    'feedback_one_line_install_rule.md',
    'feedback_completion_notification.md',
    'feedback_clipboard_auto.md',
    'feedback_popup_for_credentials.md',
    'feedback_browser_automation.md'
)

foreach ($f in $memoryFiles) {
    Fetch-File "memory/$f" (Join-Path $MEMDIR $f)
}

# ----------------------------------------------------------------------------
# 4. 완료 알림
# ----------------------------------------------------------------------------
Write-Host ''
Write-Host '==============================================' -ForegroundColor Green
Write-Host '  설치 완료' -ForegroundColor Green
Write-Host '==============================================' -ForegroundColor Green
Write-Host ''
Write-Host '다음 단계:' -ForegroundColor Cyan
Write-Host '  1) PowerShell 새로 열기 (PATH 갱신용)'
Write-Host '  2) gh auth login --web --clipboard --skip-ssh-key  (GitHub 로그인)'
Write-Host '  3) Claude Code 실행 후 첫 메시지에 본인 이름·역할 알려주기'
Write-Host "     - 메모리 폴더: $MEMDIR"
Write-Host "     - 글로벌 CLAUDE.md: $claudeMd"
Write-Host ''
Write-Host '본인 정체(이름/역할)·AI 비서 이름은 user_ai_identity.md 에서 직접 채우거나' -ForegroundColor Yellow
Write-Host 'Claude 에게 "내 정보 정리해서 메모리에 기록해줘" 라고 부탁하면 됩니다.' -ForegroundColor Yellow
Write-Host ''

# 완료 팝업
try {
    Add-Type -AssemblyName System.Windows.Forms
    Add-Type -AssemblyName System.Drawing
    $n = New-Object System.Windows.Forms.NotifyIcon
    $n.Icon = [System.Drawing.SystemIcons]::Information
    $n.Visible = $true
    $n.ShowBalloonTip(5000, 'Claude Code', '부트스트랩 설치 완료', 'Info')
    Start-Sleep -Seconds 6
    $n.Dispose()
} catch {
    # 팝업 실패해도 무시
}
