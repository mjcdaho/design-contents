# PRODUCT 01 · 독립 블루투스 비상 컨트롤 배지 (이다호 2024141055)

## 실행 (오프라인)
1. 가장 간단한 방법: index.html 더블클릭
   → 3D 뷰어는 내장 모델(assets/models/product-glb-embed.js)로 작동합니다.
2. 로컬 서버로 실행 (전체 프로젝트·조 페이지 링크까지 확인할 때)
   - Windows: start-local-server.cmd 더블클릭
   - macOS: start-local-server.command 더블클릭 (처음 한 번은 우클릭 → 열기)
   → 이 폴더의 두 단계 위(프로젝트 최상위)를 http://localhost:8000 으로 열고 이 페이지를 띄웁니다.
   → Python이 없으면 서버 없이 index.html을 엽니다.
   → 창을 닫으면 서버가 꺼집니다.
3. GitHub Pages / Netlify 배포: 그대로 업로드하면 원본 product.glb로 작동합니다.

외부 CDN·라이브러리·웹폰트 URL을 사용하지 않습니다. 3D 뷰어는 assets/js/viewer.js(자체 WebGL2 코드)로 동작합니다.

## 폴더
    PRODUCT01/
    ├── index.html
    └── assets/
        ├── css/style.css
        ├── js/viewer.js, main.js
        ├── fonts/ (PretendardVariable.woff2 넣기)
        ├── images/ product-hero(첫 화면 장면) / front / side / back / detail-01(경광등) / detail-02(아이소) .webp, scenario-01~05-poster.webp(영상 첫 장면), scenario-05.webp(사용 위치 사진), logo.webp(HEY GANGNAM 조 로고)
        ├── videos/ product-scenario-01~05.mp4 (H.264 · 소리 없음 · 자동 반복 재생)
        └── models/product.glb   (제공 STL → GLB 변환, STL 면 색상 기준 부품 분리)
                   product-glb-embed.js (같은 모델의 내장본 · 더블클릭 실행용)
    start-local-server.cmd / .command  (로컬 서버 실행)

## 링크
- 홈 아이콘 "전체 프로젝트" → ../../index.html
- 조 로고(HEY GANGNAM) → ../index.html
- 하단 이동 박스: TEAM 페이지 / 전체 프로젝트
- 이전/다음 제품 → 현재 숨김(hidden). 폴더명 확정 후 index.html 상단 바의 href를 맞추고 hidden을 지우면 표시됩니다.

## 확인 필요
- 조 번호(TEAM 01)·이전/다음 제품 폴더명 (제품 순서는 조 페이지 기준 01/04)
