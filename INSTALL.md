# 설치 가이드 (INSTALL)

> **1층 부트스트랩은 사람이 PowerShell로 직접 실행합니다(Codex 없이).** Codex 앱 설치·로그인도 사람이 GUI로 직접 합니다. Codex에게 이 파일을 실행시키지 마세요 — 도구가 아직 없는 상태라 순환이 됩니다.

설치는 현장에서 처음부터 합니다. 순서는 **0층 → 1층 → 2층**:
**0층 = Codex 앱 설치 + 로그인**, **1층 = 도구 설치(부트스트랩)**, **2층 = 스킬 설치**. 앞 층이 끝나야 다음 층이 돕니다.

> 막히면 먼저 [ERROR-GALLERY.md](./ERROR-GALLERY.md) 를 보세요 — 현장에서 자주 나오는 에러와 1줄 해결을 모았습니다.

---

## 0층. Codex 앱 설치 + 로그인 (현장, 처음부터)

자리에 앉으면 **바로 Codex 앱 다운로드부터** 시작합니다. 받는 동안 도입 설명을 듣습니다.

1. 브라우저에서 Codex(ChatGPT) 데스크톱 앱을 **다운로드**한다. (받는 데 몇 분 — 그동안 도입 진행)
2. 설치 후 **ChatGPT 계정으로 로그인**한다.
3. 로그인이 끝나면 1층(스킬 설치)으로 넘어간다.

> **같은 와이파이에서 15명이 동시에 받으면 느려집니다.** 강사가 줄을 나눠(예: 앞줄 먼저 → 뒷줄) 다운로드 시점을 분산합니다. 다 받을 때까지 도입을 듣고 있으면 됩니다.

전제: Windows + PowerShell. (스킬 폴더 위치: `%USERPROFILE%\.codex\skills`)

---

## 1층. 도구 설치 (한 방)

가장 쉬운 방법 — 이 repo를 받은 폴더에서 `bootstrap.ps1` 실행:

```powershell
powershell -ExecutionPolicy Bypass -File .\bootstrap.ps1
```

`bootstrap.ps1` 이 하는 일: `git`, `node`를 `winget`으로 설치(관리자 권한이 없으면 자동으로 `--scope user` 재시도) → 스킬을 `~/.codex/skills` 로 복사 → 샘플 `product-brief.md`를 바탕화면 `workshop` 폴더로 복사. (`python`은 이 동선에서 미사용이라 기본 설치하지 않음.)

### 수동으로 할 경우

```powershell
winget install --id Git.Git -e
winget install --id OpenJS.NodeJS.LTS -e
```

**막힐 때 대체 명령** (관리자 권한 없음 / UAC 차단):

```powershell
winget install --id Git.Git -e --scope user
winget install --id OpenJS.NodeJS.LTS -e --scope user
```

- `winget`이 없다고 나오면: Microsoft Store에서 **앱 설치 관리자**를 업데이트.
- PowerShell이 스크립트 실행을 막으면 위처럼 `-ExecutionPolicy Bypass` 를 붙입니다.
- 둘 다 안 되면(완전 잠금 노트북): 짝꿍 화면을 보며 따라오고, 실습은 ChatGPT 웹으로 대체.

설치 확인:

```powershell
git --version ; node --version
```

---

## 2층. 스킬 설치

`bootstrap.ps1` 을 돌렸다면 이미 복사돼 있습니다. 수동이면:

```powershell
$dst = "$env:USERPROFILE\.codex\skills"
New-Item -ItemType Directory -Force -Path $dst | Out-Null
Copy-Item ".\skills\*" $dst -Recurse -Force
```

그다음 **Codex를 재시작**하고 확인:

```
/skills
```

`/skills` 에 `brand-voice`, `team-webpage`, `product-page` **3종이 보이면 정상**입니다. (강사 시연용 `competitor-content`·`notebooklm` 2종은 학생 자동설치(bootstrap)에는 미포함 — 참석자 화면엔 3종만 보이는 게 정상입니다. 이 2종은 강사용 `instructor-skills/` 폴더에 따로 들어 있습니다.)

---

## 3. 첫 실행 (작동 확인)

먼저 바탕화면 **`workshop` 폴더**에서 Codex를 실행하고, `product-brief.md`를 그 폴더에 둡니다. (임의 폴더에서 켜면 파일을 못 찾습니다. 부트스트랩이 이미 `product-brief.md`를 `workshop`에 복사해 둡니다.)

Codex에 입력:

```
brand-voice 스킬로 product-brief.md 의 상품 헤드라인 3개 뽑아줘
```

카피가 나오면 환경이 정상입니다. 이제 실습을 시작하세요.
