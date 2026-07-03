# assets/cache/ — 강사 사전 캐시

`competitor-content` 는 **강사 시연용**이라 웹검색 API 키(TAVILY_API_KEY)가 필요하다.
현장에서 키·네트워크가 막히면 검색에 시간을 뺏기지 말고 **이 폴더의 사전 캐시 JSON을 로드**해 흐름을 잇는다.

## 어떻게 채우나 (강사, D-1)

```bash
export TAVILY_API_KEY=tvly-...
mkdir -p assets/cache
python3 ../scripts/fetch_competitors.py "무가당 스파클링 경쟁 음료 메시지 포지셔닝" > assets/cache/beverages.json
```

- 강의 전날 한 번 돌려 실제 검색 결과로 `beverages.json` 을 **덮어써** 두면 당일 API가 막혀도 그대로 시연된다.
- 형식은 `fetch_competitors.py` 출력(= `{query, count, results:[{title,url,snippet}], note}`)과 동일하다.

## 지금 들어 있는 것

- `beverages.json` — **형식 예시 겸 최후 폴백**. 강사가 실제 검색 결과로 교체하기 전에도 비교표 프레임을 시연할 수 있게 채워 둔 샘플이다. `note` 필드에 "샘플"임을 표시했으니, 당일엔 위 명령으로 실데이터로 갱신할 것.

> 폴백 순서: ① 이 캐시 JSON 로드 → ② 15분 녹화본 재생 → ③ 강사가 화면에서 비교표를 직접 채우며 설명.
