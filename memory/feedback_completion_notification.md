---
name: 작업 완료 시 윈도우 팝업 알림
description: 사용자 지시 작업이 완료되면 데스크톱 팝업으로 알린다 (사용자가 다른 일 중이어도 인지 가능)
type: feedback
---
사용자가 지시한 작업(또는 자동 스케줄 작업) 이 **완료되면 반드시 윈도우 데스크톱 팝업 알림을 띄운다**. 단순 단계 완료가 아닌 "요청 전체 완료" 시점에 한 번.

**Why:** 사용자는 작업 중에 다른 일(마케팅, 디자인, 영업 등) 을 병행한다. Claude Code 터미널을 계속 쳐다보지 않아도 작업 완료를 인지할 수 있어야 한다.

**How to apply (Windows):** 터미널이 블로킹되지 않도록 **NotifyIcon BalloonTip** 또는 **Toast** 방식 사용. `MessageBox` 는 모달이라 피한다.

```bash
powershell -WindowStyle Hidden -Command "Add-Type -AssemblyName System.Windows.Forms; Add-Type -AssemblyName System.Drawing; \$n = New-Object System.Windows.Forms.NotifyIcon; \$n.Icon = [System.Drawing.SystemIcons]::Information; \$n.Visible = \$true; \$n.ShowBalloonTip(5000, '<제목>', '<내용>', 'Info'); Start-Sleep -Seconds 6; \$n.Dispose()" &
```

**How to apply (Mac):**
```bash
osascript -e 'display notification "<내용>" with title "<제목>"'
```

**규칙:**
- 제목: "Claude Code"
- 내용: 완료된 작업을 1줄로 명확히 (예: "데이터 동기화 완료")
- 실패/에러 시에도 알림 (제목에 ⚠️ 추가)
- 반드시 백그라운드 실행 (`&`) -- 터미널 블로킹 금지
