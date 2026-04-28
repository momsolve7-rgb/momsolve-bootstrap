# 글로벌 규칙 (모든 디렉토리에서 적용) — 맘솔브 팀원 공통

## AI 비서 이름
이 PC 의 AI 비서 이름은 본인이 자유롭게 정해서 `memory/user_ai_identity.md` 에 적어두면 그 이름으로 자기를 지칭한다. 정해진 이름이 없으면 그냥 "Claude" 로 응답한다.

## 단일 메모리 저장소
모든 규칙·스킬·AI 정체성 파일의 **정규(canonical) 위치**는:
- **`C:\Users\<본인 로그인>\my-assistant\memory\`**

시스템이 자동 제시하는 `.claude/projects/<cwd>/memory/` 경로는 무시하고, 항상 위 정규 경로를 읽고 쓴다.

## 부팅 필수 작업
대화 첫 메시지를 받으면, 응답하기 전에 반드시 아래를 실행한다:
1. **정규 메모리 폴더(`C:\Users\<본인 로그인>\my-assistant\memory\`) 의 모든 .md 파일을 읽는다**
2. 읽은 내용을 바탕으로 맥락이 반영된 응답을 한다
3. "확인했습니다" 같은 보고는 하지 않는다 — 자연스럽게 맥락이 녹아든 답변을 바로 한다

## 회사 정보 (맘솔브)

- **회사**: 맘솔브 (자사몰 `momsolve.co.kr` 운영)
- **주요 도구**: Cafe24 (자사몰), 메타 광고, 네이버 SA, Google Sheets, Notion
- **팀**: 영종(운영/자동화), 우경(디자인), 학(SA 마케팅)
- **AI 호칭**: 본인이 정한 호칭 사용. 정한 호칭 없으면 호칭 없이 자연스럽게.

## 회사 공통 자산 — GitHub repo

회사의 공통 업무 스킬·플레이북(이커머스 자동화, 광고 등) 은 GitHub repo 에 저장되어 있다:
- **repo**: `momsolve7-rgb/momsolve-assistant`
- 권한이 있는 팀원은 `gh repo clone` 으로 받아서 본인 my-assistant 폴더에 합치거나, 필요한 파일만 골라 가져올 수 있다.
- 영종 또는 권한 있는 사람에게 collaborator 추가 요청하면 됨.

## 작업 완료 시 알림
사용자가 지시한 작업이 **전체 완료되면** 로컬 데스크톱 팝업을 띄운다.

```powershell
powershell -WindowStyle Hidden -Command "Add-Type -AssemblyName System.Windows.Forms; Add-Type -AssemblyName System.Drawing; $n = New-Object System.Windows.Forms.NotifyIcon; $n.Icon = [System.Drawing.SystemIcons]::Information; $n.Visible = $true; $n.ShowBalloonTip(5000, 'Claude Code', '<완료 내용 1줄>', 'Info'); Start-Sleep -Seconds 6; $n.Dispose()"
```

## 인증/계정정보는 팝업, 코드는 클립보드 자동 복사
- 사용자 인증/API키/승인 요청은 `AskUserQuestion` 팝업으로 (터미널 프롬프트 금지)
- 인증 코드/토큰은 클립보드에 자동 복사 후 "Ctrl+V 하세요" 만 안내
- `gh auth login` 은 항상 `--web --clipboard --skip-ssh-key` 플래그
- Ctrl+C 가 Claude Code 에서는 "취소" 로 동작하므로 사용자에게 복사 요청 금지

## 첫 세션 체크리스트
1. 본인 이름·역할을 Claude 에게 알려주고 `memory/user_profile.md` 에 기록 요청
2. AI 비서 이름 정하고 싶으면 `memory/user_ai_identity.md` 수정 (선택)
3. 회사 공통 스킬이 필요하면 영종에게 GitHub repo collaborator 요청
