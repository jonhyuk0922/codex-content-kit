# 🍋 codex-content-kit

> **디자이너도 개발자도 없이, 상품 하나로 카피 → 이미지 → 웹페이지 → 공개 URL까지 오늘 안에.**
> 브랜드 톤·디자인 규칙을 미리 담아 둔 Codex 스킬 세트입니다.

---

## 이게 뭔가요?

처음부터 백지에 쓰지 않습니다. **톤·금지어·디자인이 이미 박힌 '스킬'** 에서 출발해서, AI가 90%를 만들고 **당신은 10%만 고르고 다듬습니다.**

- 카피 초안이 필요하다 → `brand-voice` 가 톤 지킨 헤드라인 3안을 줍니다.
- 웹페이지가 필요하다 → `team-webpage` 가 배포 가능한 HTML 한 장을 만듭니다.
- 한 번에 다 → `product-page` 가 브리프 하나로 초안까지 끌고 갑니다.

> "한 줄 쳤더니 다 나왔다"가 아니라 **"내가 디렉팅했다"** 는 감각을 남기는 게 목적입니다.

---

## 🎯 오늘 손에 남는 것

1. **공개 URL 1개** — 휴대폰에서도 열리는, 배포된 내 상품 페이지
2. **재사용 팀 스킬** — 다음 신제품 때 브리프만 갈아 끼우면 반나절

---

## 🚀 빠른 시작 — 학생용 (Windows)

**① GitHub에서 키트 받기 → 폴더 이름을 `workshop` 으로**
```powershell
cd ~\Desktop
git clone https://github.com/jonhyuk0922/codex-content-kit.git
Rename-Item codex-content-kit workshop
cd workshop
```
> 받은 폴더를 그대로 **작업 폴더(`workshop`)** 로 씁니다 — clone 경로와 실습 폴더가 하나라 경로가 엇갈리지 않습니다.
> `git` 이 아직 없으면: 우측 상단 **Code ▸ Download ZIP** 으로 받아 압축을 풀고, 폴더 이름을 `workshop` 으로 바꿉니다.

**② 도구 + 스킬 한 번에 설치**
```powershell
powershell -ExecutionPolicy Bypass -File .\bootstrap.ps1
```
`git`·`node` 설치 → **SKILL.md 가 있는 스킬 3종만** `~/.codex/skills` 로 복사(= 스킬 설치) → 샘플 `product-brief.md` 를 **`workshop` 루트**에 둡니다.

**③ Codex 재시작 → 확인**
```
/skills
```

**④ 첫 카피 뽑아 보기** (바탕화면 `workshop` 폴더에서 Codex 실행)
```
brand-voice 스킬로 product-brief.md 의 상품 헤드라인 3개 뽑아줘
```

> 🍎 **macOS** 는 PowerShell 대신: `mkdir -p ~/.codex/skills && cp -R skills/* ~/.codex/skills/` 후 Codex 재시작.

---

## ✅ 잘 됐는지 확인

`/skills` 에 아래 **3종이 보이면 정상**입니다.

| 스킬 | 하는 일 |
|---|---|
| `brand-voice` | 톤·금지어 지킨 카피(헤드라인 3안·SNS·PR) |
| `team-webpage` | 카피+이미지 → 배포 가능한 단일 HTML |
| `product-page` | 브리프 하나로 카피·이미지·페이지 한 번에 |

> `competitor-content` · `notebooklm` 2종은 **안 보이는 게 정상**입니다 — 외부 API 키·구글 인증이 필요해 강사 시연용으로 [`instructor-skills/`](instructor-skills/) 에 따로 뒀습니다.

---

## 🔁 오늘의 흐름

```
카피(brand-voice) → 이미지(hero 1장) → 웹페이지(team-webpage) → 배포(Netlify Drop)
```

1. **카피** — 톤·금지어는 브리프에서 고정, 헤드라인은 항상 3안.
2. **이미지** — hero 1장. 막히면 `--accent` 한 색 배경으로 즉시 대체.
3. **웹페이지** — 바꾸는 건 **내용 + `--accent` 한 색**뿐(팀 디자인은 고정).
4. **배포** — `index.html` **파일 하나**를 [app.netlify.com/drop](https://app.netlify.com/drop) 에 끌어놓으면 계정 없이 공개 URL.

단계별 복붙 프롬프트는 [`prompts.md`](prompts.md) 에 **의미 / 본인 업무 / 바꿔 끼우는 자리** 3요소와 함께 있습니다.

---

## 🎨 내 상품·작품으로 바꾸기

[`sample/product-brief.md`](sample/product-brief.md) 의 제품 정보·브랜드 보이스·금지어를 **내 것 한 줄씩** 갈아 끼우면 전 스킬이 그 톤을 그대로 씁니다.

- IP 전이 예시: [`sample/product-brief-webtoon.md`](sample/product-brief-webtoon.md) (신작 웹툰 「달빛 용병단」) — 담당 작품·캐릭터 굿즈로 그대로 응용.

---

## 🧑‍🏫 강사용 — 시연 스킬 설치

```powershell
Copy-Item ".\instructor-skills\*" "$env:USERPROFILE\.codex\skills" -Recurse -Force
$env:TAVILY_API_KEY = "tvly-..."   # competitor-content 검색용 · https://app.tavily.com
```

- `competitor-content` — 키·망이 막히면 [`instructor-skills/competitor-content/assets/cache/`](instructor-skills/competitor-content/assets/cache/) 의 사전 캐시 JSON으로 폴백. **D-1에 실데이터로 갱신** 권장.
- `notebooklm` — 구글 인증 필요. 전용 데모 계정 + 15분 녹화본을 폴백으로.
- 강사 사전 점검은 [`OPS-CHECKLIST.md`](OPS-CHECKLIST.md), 현장 입장 안내는 [`ARRIVAL.md`](ARRIVAL.md).

---

## 📦 폴더 구성

```
codex-content-kit/
├─ bootstrap.ps1          도구 설치 + 스킬 복사 (Windows)
├─ INSTALL.md             0층(앱·로그인) → 1층(도구) → 2층(스킬)
├─ ARRIVAL.md             현장 입장 안내
├─ ERROR-GALLERY.md       막히면 여기부터
├─ OPS-CHECKLIST.md       강사 사전 점검
├─ prompts.md             단계별 복붙 프롬프트 (의미/본인업무/바꿔끼우기)
├─ sample/                MOOB Sparkle · 웹툰 브리프 · 완성 데모
├─ skills/                학생 실습 3종 (bootstrap이 설치)
└─ instructor-skills/     강사 시연 2종 (API·인증 필요)
```

---

## 🆘 막히면

먼저 [**ERROR-GALLERY.md**](ERROR-GALLERY.md) 에서 증상을 찾으세요. 자주 나오는 것:

| 증상 | 대응 |
|---|---|
| `/skills` 에 아무것도 없다 | Codex 재시작 → 그래도 없으면 스킬이 `~/.codex/skills` 에 복사됐는지 확인 |
| Netlify에 폴더가 통째로 올라감 | 올릴 건 **파일 하나** `index.html`. 폴더 말고 그 파일만 |
| 이미지 생성이 계속 막힘 | 고민 말고 `--accent` **색블록 hero** 로 전환 (이미지 0장으로도 성립) |

> **원칙:** 에러 메시지는 외우지 말고 **그대로 Codex/Claude에 붙여넣어** 고칩니다.

---

*워크숍 교육용 자료입니다. 등장하는 상품(MOOB Sparkle)·작품(「달빛 용병단」)은 실습용 가상 소재입니다.*
