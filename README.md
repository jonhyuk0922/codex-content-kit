# codex-content-kit

생성형 AI 상품 콘텐츠 메이킹 워크숍용 **Codex 스킬 세트**.
브랜드 톤과 디자인 시스템을 미리 박아 넣어, "백지에서 시작"하지 않고
**카피 → 이미지 → 웹페이지 → 배포(Netlify)** 까지 한 흐름으로 완주하도록 설계했습니다.

> 설계 철학 — **AI가 90%를 뽑고 사람이 10%를 디렉팅**합니다. 메시지를 고르고, 이미지를 교체하고, 문구를 다듬습니다. "한 줄 치니 다 나왔다"가 아니라 **"내가 만들었다"** 는 감각을 남깁니다.

---

## 빠른 시작 (학생 · Windows)

```powershell
git clone https://github.com/jonhyuk0922/codex-content-kit.git
cd codex-content-kit
powershell -ExecutionPolicy Bypass -File .\bootstrap.ps1
```

`bootstrap.ps1` 이 하는 일: `git`·`node` 설치 → `skills/` 를 `~/.codex/skills` 로 복사 → 샘플 `product-brief.md` 를 바탕화면 `workshop` 폴더로 복사.
그다음 **Codex를 재시작**하고 `/skills` 입력 → `brand-voice · team-webpage · product-page` **3종이 보이면 정상**입니다.

> macOS 등 PowerShell이 없으면 수동 복사: `mkdir -p ~/.codex/skills && cp -R skills/* ~/.codex/skills/` 후 Codex 재시작.

첫 작동 확인 — 바탕화면 `workshop` 폴더에서 Codex 실행 후:

```
brand-voice 스킬로 product-brief.md 의 상품 헤드라인 3개 뽑아줘
```

자세한 설치·에러 대응은 **[INSTALL.md](INSTALL.md)** · **[ERROR-GALLERY.md](ERROR-GALLERY.md)** · 현장 안내 **[ARRIVAL.md](ARRIVAL.md)** 참고.

---

## 무엇이 들어 있나

```
codex-content-kit/
├─ bootstrap.ps1          # 도구 설치 + 스킬 복사 (Windows, 사람이 직접 실행)
├─ INSTALL.md             # 0층(앱·로그인) → 1층(도구) → 2층(스킬) 설치 가이드
├─ ARRIVAL.md             # 현장 입장 안내(다운로드 병렬화·짝꿍 페어링)
├─ ERROR-GALLERY.md       # 증상 → 원인 → 대응 프롬프트
├─ OPS-CHECKLIST.md       # 강사 T-7 ~ 당일 사전 점검
├─ sample/
│  ├─ product-brief.md            # 공통 샘플 — MOOB Sparkle (브랜드 보이스 내장)
│  ├─ product-brief-webtoon.md    # 전이 예시 — 신작 웹툰 「달빛 용병단」
│  └─ sample-output/index.html    # 완성 목적지 데모(먼저 보여주는 결과물)
├─ skills/                # ★ 학생 실습 스킬 (bootstrap이 자동 설치)
│  ├─ brand-voice/        #   톤·금지어 박힌 카피 3안 생성
│  ├─ team-webpage/       #   카피+이미지 → 단일 HTML (팀 공통 디자인)
│  ├─ product-page/       #   브리프 하나로 한 번에 (오케스트레이터·구제 경로)
│  └─ _shared/            #   단계별 복붙 프롬프트(의미/본인업무/바꿔끼우는자리)
└─ instructor-skills/     # ★ 강사 시연용 (API 키·인증 필요, 자동 설치 안 함)
   ├─ competitor-content/ #   경쟁사 메시지·포지셔닝 비교표 (Tavily 검색 스크립트 포함)
   └─ notebooklm/         #   핵심 주장 근거 검증(팩트체크)
```

### 스킬 5종 한눈에

| 스킬 | 무엇을 | 구분 |
|---|---|---|
| `brand-voice` | 톤·금지어 고정 카피(헤드라인 3안·SNS·PR) | 학생 실습 |
| `team-webpage` | 카피+이미지를 배포 가능한 단일 HTML로 | 학생 실습 |
| `product-page` | 브리프 → 카피·이미지·페이지 한 번에 | 학생 실습 |
| `competitor-content` | 경쟁사/경쟁작 포지셔닝 비교표 + 갭 도출 | 강사 시연 |
| `notebooklm` | 핵심 주장이 출처상 사실인지 검증 | 강사 시연 |

학생 화면에 **3종만** 보이는 게 정상입니다 — 강사 시연 2종은 외부 API 키/구글 인증이 필요해 현장 마찰을 줄이려 `instructor-skills/` 로 분리했습니다.

---

## 강사용 — 시연 스킬 설치

```powershell
# 2종을 추가로 설치
Copy-Item ".\instructor-skills\*" "$env:USERPROFILE\.codex\skills" -Recurse -Force
# competitor-content 는 Tavily 검색 키가 필요
$env:TAVILY_API_KEY = "tvly-..."   # https://app.tavily.com 에서 발급
```

- `competitor-content` 는 키가 없거나 망이 막히면 `assets/cache/` 의 사전 캐시 JSON으로 폴백합니다. **D-1에 실데이터로 캐시를 갱신**해 두면 당일 API가 막혀도 시연됩니다(자세히는 `instructor-skills/competitor-content/assets/cache/README.md`).
- `notebooklm` 은 구글 인증이 필요하니 전용 데모 계정으로 사전 로그인하고, 15분 녹화본을 폴백으로 비치하세요.

---

## 카피 → 이미지 → 웹페이지 → 배포

1. **카피** — `brand-voice` 로 헤드라인 3안·서브·본문·CTA (톤·금지어는 브리프에서 고정).
2. **이미지** — 브리프의 이미지 방향대로 hero 1장. 막히면 `--accent` 색블록으로 즉시 성립.
3. **웹페이지** — `team-webpage` 로 단일 HTML(`index.html`). 바꾸는 건 내용 + `--accent` 한 색뿐(팀 일관성).
4. **배포** — `index.html` 파일 하나를 [app.netlify.com/drop](https://app.netlify.com/drop) 에 끌어놓으면 계정 없이 공개 URL.

단계별 복붙 프롬프트와 **복붙 3요소(의미 / 본인 업무 / 바꿔 끼우는 자리)** 는 `skills/_shared/references/prompts.md` 에 있습니다.

## 내 상품/작품으로 바꾸기

`sample/product-brief.md` 의 제품 정보·브랜드 보이스·금지어를 **내 것 한 줄씩** 갈아 끼우면 전 스킬이 그 톤을 그대로 씁니다.
IP 전이 예시는 `sample/product-brief-webtoon.md`(신작 웹툰 「달빛 용병단」) 참고 — 같은 흐름을 담당 작품·캐릭터 굿즈로 그대로 돌려볼 수 있습니다.

---

*워크숍 교육용 자료입니다. 등장하는 상품(MOOB Sparkle)·작품(「달빛 용병단」)은 실습용 가상 소재입니다.*
