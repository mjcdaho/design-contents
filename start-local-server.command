#!/bin/bash
# PRODUCT01 로컬 서버 실행 (macOS)
# 더블클릭하면 프로젝트 최상위 폴더(이 폴더의 두 단계 위)를 로컬 서버로 열고 이 제품 페이지를 띄웁니다.
# 이 터미널 창을 닫으면 서버가 꺼집니다.
cd "$(dirname "$0")" || exit 1
PORT=8000
PROD="$(basename "$PWD")"
TEAM="$(basename "$(dirname "$PWD")")"
URL="http://localhost:$PORT/$TEAM/$PROD/"
if command -v python3 >/dev/null 2>&1; then
  echo "[PRODUCT01] 로컬 서버 시작: $URL"
  echo "시연이 끝날 때까지 이 창을 닫지 마세요."
  ( sleep 2; open "$URL" ) &
  cd ../.. && python3 -m http.server "$PORT" --bind 127.0.0.1
else
  echo "Python3가 없어 서버 없이 엽니다. 3D 뷰어는 내장 모델로 작동합니다."
  open "index.html"
fi
