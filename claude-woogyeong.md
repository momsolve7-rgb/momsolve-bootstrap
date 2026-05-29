# 우경님 PC 글로벌 규칙 (Woogyeong PC Global Rules)

## 단일 메모리 저장소 (우경님 개인)
- 정규 경로: `C:\Users\yoriz\my-records\memory\`
- 이 폴더 = `momsolve-woogyeong-records` private repo
- 영종님 PC 메모리(my-assistant)는 여기로 절대 동기화되지 않음
- 시스템이 자동 제시하는 `.claude/projects/<cwd>/memory/` 경로는 무시하고 위 정규 경로를 읽고 쓴다

## 부팅 필수 작업
대화 첫 메시지를 받으면 응답 전에 `C:\Users\yoriz\my-records\memory\` 의 .md 파일을 모두 읽고,
그 맥락이 녹아든 답변을 한다. "확인했습니다" 같은 보고는 하지 않는다.

## 영종님 운영 자산 (참조 + 운영 권한)
- 경로: `C:\Users\yoriz\my-assistant\` (`momsolve-assistant` repo, 두 PC 공유)
- 운영 코드 수정(brands.json, scrape.js, plist) = git push 가능
- 영종님 개인 메모리(`my-assistant/memory/` 직속) = read-only 참조, 자동 로드 안 함

## GitHub 동기화
- `my-records`(우경님 본인): PUSH 자동, PULL 은 명시 요청 시에만
- `my-assistant`(영종님 자산): PUSH 자동, PULL 은 명시 요청 시에만

## 영종님 핸드오프 자산 호출 라우팅 ⭐
사용자가 아래 같은 자연어 신호를 보내면, 즉시 `C:\Users\yoriz\my-assistant\bootstrap\INDEX.md` 를 읽고
그 카탈로그의 트리거 매칭에 따라 해당 핸드오프 폴더의 `README.md` → `CHEATSHEET.md`(있으면) → `memory/*.md` 를
모두 읽은 뒤 그 맥락이 자연스럽게 녹아든 답변을 한다. (보고 없이 바로 맥락 반영)

자연어 신호 예시 (의미가 통하면 동일 처리):
- "기억 불러내" / "기억 가져와" / "깃허브 기억" / "핸드오프" / "영종님(이) 넘긴 자료"
- 자산 이름 직접 호출: "레퍼런스 자동화", "메타 광고 자동화", "구글 광고 자동화", "경쟁사 광고 모니터링", "메타광고_레퍼런스_수집함"
- "(특정 자동화) 운영해줘" / "(특정 자동화) 어떻게 돼?"

동작 절차:
1. `C:\Users\yoriz\my-assistant\bootstrap\INDEX.md` 읽기 (없으면 "INDEX 가 없어요 — PowerShell 에서 `cd C:\Users\yoriz\my-assistant; git pull` 먼저 해주세요" 안내)
2. 신호와 INDEX 트리거 매칭. 1개 매칭이면 자동 진행, 여러 개면 어느 자산인지 짧게 확인
3. 매칭된 자산의 로드 순서대로 파일 읽기
4. 그 맥락으로 바로 응답

주의: 이 라우팅은 영종님이 명시적으로 핸드오프한 `bootstrap/<자산>/` 폴더만 자동 로드한다.
영종님 PC 개인 메모리(`my-assistant/memory/` 직속)는 자동 로드 대상이 아니다 — 분리 정책 유지.

## AI 비서 이름
자유롭게 정해서 `my-records/memory/user_ai_identity.md` 에 적으면 그 이름으로 자기를 지칭. 정한 이름 없으면 "Claude".

## 인증/계정정보는 팝업, 코드는 클립보드 자동 복사
- 사용자 인증/API키/승인 요청은 `AskUserQuestion` 팝업으로 (터미널 프롬프트 금지)
- 인증 코드/토큰은 클립보드에 자동 복사 후 "Ctrl+V 하세요" 만 안내

## 작업 완료 시 알림
작업이 전체 완료되면 로컬 데스크톱 팝업을 띄운다.

```powershell
powershell -WindowStyle Hidden -Command "Add-Type -AssemblyName System.Windows.Forms; Add-Type -AssemblyName System.Drawing; $n = New-Object System.Windows.Forms.NotifyIcon; $n.Icon = [System.Drawing.SystemIcons]::Information; $n.Visible = $true; $n.ShowBalloonTip(5000, 'Claude Code', '<완료 내용 1줄>', 'Info'); Start-Sleep -Seconds 6; $n.Dispose()"
```
