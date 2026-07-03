# 입장 안내(현장 설치)

자리에 앉으면 바로 시작합니다. 설치는 오늘 현장에서 처음부터 같이 합니다.

## 순서 (4단계)

1. **Codex 앱 다운로드부터 시작** — 브라우저에서 Codex(ChatGPT) 데스크톱 앱을 받습니다. 받는 데 몇 분 걸립니다.
2. **ChatGPT 로그인** — 설치되면 본인 ChatGPT 계정으로 로그인합니다.
3. **강사 신호 때 키트 받고 설치** — PowerShell에 순서대로. 받은 폴더를 `workshop` 으로 이름 바꿔 그대로 작업 폴더로 씁니다:
   ```powershell
   cd ~\Desktop
   git clone https://github.com/jonhyuk0922/codex-content-kit.git
   Rename-Item codex-content-kit workshop
   cd workshop
   powershell -ExecutionPolicy Bypass -File .\bootstrap.ps1
   ```
   부트스트랩이 `git`·`node` 설치 + 스킬을 `~/.codex/skills` 로 복사 + `product-brief.md` 를 workshop 루트에 둡니다.
4. **`/skills`로 3종 확인** — Codex를 재시작하고 `/skills` 입력. `brand-voice`, `team-webpage`, `product-page` 3종이 보이면 준비 끝.

## 알아두면 편한 것

- **와이파이 받는 동안 도입을 듣습니다.** 다운로드가 도는 동안 손 놓고 기다리지 말고 앞쪽 설명에 집중하세요. 같은 망에서 15명이 동시에 받으면 느려서, 강사가 줄을 나눠 시점을 분산합니다.
- **막히면 옆 짝꿍 먼저, 그다음 강사.** 화면이 다르거나 에러가 떠도 혼자 끙끙대지 말고 바로 손 드세요.
- **github가 막혀서 안 받아지면 USB로 받습니다.** 강사가 USB로 키트를 직접 전달합니다. 사내망 차단은 흔한 일이니 당황하지 않아도 됩니다.

자세한 단계와 에러 해결은 `INSTALL.md`와 `ERROR-GALLERY.md`에 있습니다.
