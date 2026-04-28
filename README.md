# Claude Code 팀원용 부트스트랩

맘솔브 팀원(우경, 학 등) PC 에 Claude Code 를 셋업할 때 1줄 명령으로 자동 구성합니다.

이 repo 는 행동 규칙 + 부트스트랩 스크립트만 포함된 **public** repo 입니다.
회사 공통 업무 자산은 별도 private repo (`momsolve-assistant`) 에 보관됩니다.

## 무엇을 깔아주나

1. **개발 툴** (winget 으로 자동 설치)
   - Node.js LTS
   - GitHub CLI (`gh`)
   - Python 3.12
   - (Git for Windows / Chrome 은 이미 깔려있다고 가정 — 회사 PC 기본)

2. **글로벌 CLAUDE.md** (`C:\Users\<로그인>\CLAUDE.md`)
   - Claude Code 가 모든 디렉토리에서 읽는 글로벌 규칙
   - 회사(맘솔브) 정보, 메모리 폴더 위치, 인증·알림 규칙 등

3. **행동 규칙 메모리** (`C:\Users\<로그인>\my-assistant\memory\`)
   - 개인 정보 없는 회사 공통 행동 규칙 (20여 개)
   - 추측 금지 / 작업 프로세스 / 옵션 트레이드오프 / 끊김 표시 / 권한 프롬프트 / 1줄 셋업 자동 확장 등
   - `user_ai_identity.md` 는 빈 템플릿 — 본인이 AI 비서 이름·호칭 직접 채워넣기

## 1줄 설치 명령 (팀원 PC PowerShell)

```powershell
irm https://raw.githubusercontent.com/momsolve7-rgb/momsolve-bootstrap/main/install.ps1 | iex
```

## 설치 후 다음 단계 (팀원이 직접)

1. PowerShell 새로 열기 (PATH 갱신용)
2. `gh auth login --web --clipboard --skip-ssh-key` 로 GitHub 로그인
3. Claude Code 첫 실행 후 첫 메시지에:
   > "안녕하세요. 저는 [이름]이고 [역할] 담당이에요. 메모리 폴더의 .md 파일들 다 읽어보고 맥락 파악해주세요. 그리고 제 프로필을 `memory/user_profile.md` 에 정리해주세요."
4. AI 비서 이름 정하고 싶으면 `memory/user_ai_identity.md` 직접 수정 (선택사항)

## 회사 공통 업무 스킬은 별도

부트스트랩에는 행동 규칙만 들어있고, 회사 공통 업무 스킬(이커머스 자동화 플레이북, 광고 스킬 등) 은
private repo `momsolve7-rgb/momsolve-assistant` 에 있습니다. collaborator 로 들어와 있는 팀원은
필요할 때 `gh repo clone` 으로 가져갈 수 있어요.

## 부트스트랩 자체 업데이트

영종이 새 행동 규칙·툴을 추가하면 이 repo 에 반영하고 GitHub push.
팀원은 같은 1줄 명령 다시 돌리면 최신 상태로 갱신됨.
