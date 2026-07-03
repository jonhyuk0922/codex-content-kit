#!/usr/bin/env python3
"""
fetch_competitors.py — competitor-content 스킬의 근거 수집기 (강사 시연용)

경쟁 상품/경쟁작 쿼리를 Tavily Search API로 검색해, 제목·URL·스니펫을
JSON으로 표준출력에 뿌린다. 이 JSON이 비교표(references/positioning-frame.md)의
'출처' 칸을 채우는 근거가 된다.

────────────────────────────────────────────────────────────────
왜 스킬(스크립트)인가:
  챗봇에 자료를 업로드해 물어보면 매번 형식이 흔들린다. 이 스크립트는
  항상 같은 구조(title/url/snippet)로 근거를 뽑아 비교표에 그대로 얹는다.
  "업로드로는 이 분석이 안 됩니다."

⚠ 강사 시연용:
  외부 API 키(TAVILY_API_KEY)가 필요하다. 학습자 개별 실습이 아니라
  강사가 앞에서 한 번 돌려 보이는 용도다. 키가 없거나 네트워크가 막히면
  친절히 안내하고 종료한다 → assets/cache/ 의 사전 캐시 JSON이나
  녹화 영상으로 폴백한다(현장 마찰 회피).
────────────────────────────────────────────────────────────────

설치:
    pip install requests

키 발급 (무료 티어 있음):
    https://app.tavily.com  →  API Keys  →  키 복사
    export TAVILY_API_KEY=tvly-xxxxxxxxxxxxxxxx

실행 예시:
    python3 scripts/fetch_competitors.py "무가당 스파클링 경쟁 음료 메시지 포지셔닝"
    python3 scripts/fetch_competitors.py "다크 판타지 웹툰 경쟁작 홍보 문구" --max-results 6 --search-depth advanced
    mkdir -p assets/cache && python3 scripts/fetch_competitors.py "MOOB 경쟁 음료" > assets/cache/beverages.json   # 캐시 미리 받아두기

의존성: 표준 라이브러리 + requests 만 사용.
"""

import argparse
import json
import os
import sys

TAVILY_ENDPOINT = "https://api.tavily.com/search"


def load_requests():
    """requests 미설치 시 친절히 안내하고 종료."""
    try:
        import requests  # noqa: PLC0415 (지연 임포트로 안내 메시지 우선)
        return requests
    except ImportError:
        sys.stderr.write(
            "[competitor-content] 'requests' 가 필요합니다.\n"
            "  설치:  pip install requests\n"
        )
        sys.exit(1)


def search_tavily(requests, query, api_key, max_results, search_depth):
    """Tavily Search API 호출 → 원본 JSON(dict) 반환."""
    payload = {
        "api_key": api_key,
        "query": query,
        "search_depth": search_depth,
        "max_results": max_results,
        "include_answer": False,
    }
    resp = requests.post(TAVILY_ENDPOINT, json=payload, timeout=30)
    resp.raise_for_status()
    return resp.json()


def format_results(data, query):
    """비교표 근거로 쓰기 쉬운 형태로 슬림화."""
    items = []
    for r in data.get("results", []):
        items.append({
            "title": r.get("title", ""),
            "url": r.get("url", ""),
            "snippet": (r.get("content", "") or "").strip(),
        })
    return {
        "query": query,
        "count": len(items),
        "results": items,
        "note": "각 url 은 비교표(positioning-frame.md)의 '출처' 칸에 병기한다. "
                "스니펫은 초안일 뿐 — notebooklm 등으로 원문을 대조 검증한 뒤 표에 확정한다.",
    }


def missing_key_message():
    sys.stderr.write(
        "\n[competitor-content] TAVILY_API_KEY 환경변수가 없습니다. (강사 시연용 스킬)\n"
        "─────────────────────────────────────────────\n"
        "키 발급:  https://app.tavily.com  → API Keys\n"
        "설정:     export TAVILY_API_KEY=tvly-xxxxxxxx\n\n"
        "▶ 키를 지금 못 쓰면 폴백으로 진행하세요 (현장 마찰 회피):\n"
        "  1) assets/cache/ 의 사전 캐시 JSON 로드\n"
        "  2) 녹화 영상 재생\n"
        "  3) 강사가 화면에서 비교표를 직접 채우며 설명\n"
        "─────────────────────────────────────────────\n"
    )


def main():
    parser = argparse.ArgumentParser(
        description="경쟁 상품/경쟁작을 Tavily로 검색해 근거(title/url/snippet)를 JSON으로 출력한다. (강사 시연용)",
    )
    parser.add_argument(
        "query",
        nargs="+",
        help='검색 쿼리. 예: "무가당 스파클링 경쟁 음료 메시지 포지셔닝"',
    )
    parser.add_argument(
        "--max-results", type=int, default=5,
        help="가져올 결과 수 (기본 5)",
    )
    parser.add_argument(
        "--search-depth", choices=["basic", "advanced"], default="basic",
        help="검색 깊이 (기본 basic, 더 촘촘하게는 advanced)",
    )
    args = parser.parse_args()
    query = " ".join(args.query)

    api_key = os.environ.get("TAVILY_API_KEY")
    if not api_key:
        missing_key_message()
        sys.exit(1)

    requests = load_requests()
    try:
        data = search_tavily(requests, query, api_key, args.max_results, args.search_depth)
    except requests.exceptions.RequestException as exc:
        sys.stderr.write(
            "[competitor-content] 검색 요청이 실패했습니다: %s\n"
            "▶ 폴백: assets/cache/ 캐시 JSON 또는 녹화 영상으로 진행하세요.\n" % exc
        )
        sys.exit(1)

    print(json.dumps(format_results(data, query), ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
