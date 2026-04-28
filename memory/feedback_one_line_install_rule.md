---
name: 1줄 명령 셋업 자동 확장 규칙
description: 이 PC 에 새로 깔리거나 설정되는 모든 것은 즉시 부트스트랩 스크립트에도 반영해서, 새 PC 에서 1줄 명령으로 동일하게 재현되도록 한다
type: feedback
---

# 1줄 명령 셋업 자동 확장 규칙

이 PC(윈도우/맥 어디든) 에 새로 깔리거나 설정되는 모든 것은 자동으로 1줄 부트스트랩 명령에 포함시켜야 한다.

**Why:**
사용자가 여러 대 PC 를 운영하거나 팀원 PC 를 셋업할 때, 새 PC 에 셋업할 때마다 수동으로 옮기면 누락·오류·시간낭비가 발생함. `bash <(curl ... bootstrap.sh)` / `irm ... | iex` 1줄로 모든 게 자동 설치되는 경험이 모든 후속 설정에서도 유지되어야 한다.

**How to apply:**
이 PC 에 다음 중 하나라도 추가/변경 하면, 그 작업을 끝내기 전에 반드시 부트스트랩 체인에도 같이 반영하고 GitHub 푸시까지 완료한다:

1. **새 도구 설치** (brew install / npm install -g / winget install) → 부트스트랩 스크립트의 적절한 단계에 추가
2. **새 글로벌 설정** (~/.claude/, ~/CLAUDE.md, ~/.zprofile, ~/.bash_profile) → `templates/` 에 템플릿화하고 부트스트랩이 배치
3. **새 훅/스크립트** (~/my-assistant/hooks/, scripts/) → 이미 repo 안에 있으면 자동 동기화되지만, chmod 가 필요하면 부트스트랩에 추가
4. **새 MCP 서버 / 플러그인** → `templates/.claude/settings.json` + 부트스트랩 안내 메시지에 `/plugin install ...` 추가
5. **새 외부 서비스 연결** → `templates/` 에 통째로 복사 후 부트스트랩이 배치
6. **새 환경 변수 / API 키** → `.env.example` 에 키 이름만 (값 X) 추가, 부트스트랩이 사용자에게 안내

**구체 절차 (체크리스트):**
- [ ] 변경된 파일/설정을 `~/my-assistant/` 안에 템플릿으로 옮김 (필요 시)
- [ ] 부트스트랩 스크립트 갱신
- [ ] git commit + push
- [ ] 사용자에게 "부트스트랩에도 반영 완료" 한 줄 보고

**중요한 예외:**
- 윈도우 전용 도구 (winget, PowerShell 스크립트 등) → 맥용 부트스트랩에는 동등 기능을 brew/bash 로 변환해서 추가
- 비밀 키·토큰 → 절대 부트스트랩에 하드코딩 금지. `.env.example` 에 키 이름만, 값은 사용자가 USB/iCloud 로 수동 복사
