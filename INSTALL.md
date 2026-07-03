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

## 1층. 키트 받고 도구 설치 (한 방)

키트를 GitHub에서 받아 **폴더 이름을 `workshop` 으로 바꾼 뒤**, 그 안에서 부트스트랩을 실행합니다. PowerShell에 순서대로:

```powershell
cd ~\Desktop
git clone https://github.com/jonhyuk0922/codex-content-kit.git
Rename-Item codex-content-kit workshop
cd workshop
powershell -ExecutionPolicy Bypass -File .\bootstrap.ps1
```

- **앞 네 줄** — 키트를 받아 폴더 이름을 `workshop` 으로 바꾸고 그 안으로 들어갑니다. 받은 폴더가 그대로 작업 폴더가 됩니다(폴더가 하나뿐이라 경로가 엇갈리지 않습니다).
- **마지막 줄(부트스트랩)** 이 하는 일: `git`·`node` 를 `winget` 으로 설치(관리자 권한 없으면 자동 `--scope user` 재시도) → **스킬을 `~/.codex/skills` 로 복사(= 스킬 설치)** → 샘플 `product-brief.md` 를 `workshop` 루트에 둡니다. (`python` 은 미사용이라 기본 설치하지 않습니다.)

> **`~\Desktop` 이 없다고 나오면**(원드라이브 사용): `cd ~\OneDrive\Desktop` 로 바꾸거나, 그냥 현재 위치에서 clone·이름변경 후 그 폴더를 workshop 으로 씁니다(위치는 상관없습니다 — 부트스트랩은 자기 폴더 기준으로 동작합니다).
> **git 이 아직 없어 clone 이 안 되면**: GitHub의 **Download ZIP** 또는 강사 **USB**로 폴더를 받아 `workshop` 으로 이름 바꾸고, 그 폴더에서 **마지막 줄만** 실행합니다(부트스트랩이 git까지 깔아 줍니다).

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

스킬 설치 = 키트의 `skills\` 3개 폴더를 **Codex가 스킬을 읽는 자리(`~/.codex/skills`)로 복사**하는 것입니다. `bootstrap.ps1` 을 돌렸다면 이미 복사돼 있습니다. 수동으로 하려면 workshop 폴더에서:

```powershell
$dst = "$env:USERPROFILE\.codex\skills"
New-Item -ItemType Directory -Force -Path $dst | Out-Null
Copy-Item ".\skills\brand-voice",".\skills\team-webpage",".\skills\product-page" $dst -Recurse -Force
```

그다음 **Codex를 재시작**하고 확인:

```
/skills
```

`/skills` 에 `brand-voice`, `team-webpage`, `product-page` **3종이 보이면 정상**입니다. (강사 시연용 `competitor-content`·`notebooklm` 2종은 이 키트에 미포함이라 참석자 화면에는 안 보이는 게 맞습니다.)

---

## 3. 첫 실행 (작동 확인)

**`workshop` 폴더(방금 이름 바꾼 그 폴더)** 에서 Codex를 실행합니다. `product-brief.md` 는 부트스트랩이 이미 그 폴더 루트에 뒀습니다. (다른 폴더에서 켜면 파일을 못 찾습니다.)

Codex에 입력:

```
brand-voice 스킬로 product-brief.md 의 상품 헤드라인 3개 뽑아줘
```

카피가 나오면 환경이 정상입니다. 이제 실습을 시작하세요.
