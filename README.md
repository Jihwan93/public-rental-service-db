<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="docs/images/banner_mobile_dark.svg">
  <source media="(max-width: 600px)" srcset="docs/images/banner_mobile_light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/banner_wide_dark.svg">
  <img src="docs/images/banner_wide_light.svg" width="100%" alt="대여에 일조: 생애주기 기반 공공 대여 서비스 DB">
</picture>

# 대여에 일조: 생애주기 기반 공공 대여 서비스 DB

| | |
|---|---|
| **문제** | 공공 대여 물품 정보가 기관마다 흩어져 있어, 내 상황에 맞는 물품을 찾기 어려움 |
| **본인 역할** | 팀장, ERD·쿼리 설계 참여 (5인 팀), 15개 테이블 데이터 입력, 쿼리 보완, 최종 보고서의 쿼리 소개 작성 |
| **핵심 결과** | **테이블 37개, 컬럼 160개, 외래키 39개** 설계 / 분석 쿼리 **57개 설계, 대표 10개 공개** |

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="docs/images/kpi_mobile_dark.svg">
  <source media="(max-width: 600px)" srcset="docs/images/kpi_mobile_light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/kpi_wide_dark.svg">
  <img src="docs/images/kpi_wide_light.svg" width="100%" alt="핵심 결과. 테이블 설계: 37개 (컬럼 160개, 외래키 39개). 분석 쿼리 설계: 57개 (팀 공동, 대표 10개 공개). Oracle 21c 실행 확인: 14개 (원본 10, 수정본 4, 가상 데이터)">
</picture>

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="docs/images/schema_domains_mobile_dark.svg">
  <source media="(max-width: 600px)" srcset="docs/images/schema_domains_mobile_light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/schema_domains_wide_dark.svg">
  <img src="docs/images/schema_domains_wide_light.svg" width="100%" alt="도메인 구조: 37개 테이블을 생애주기, 물품, 고객·예약·대여 등 8개 영역으로 구성">
</picture>

## 문제 정의
- 필요한 물품은 나이와 가족 상황에 따라 달라짐
- 목표: 생애주기 9단계를 기준으로 물품, 제공기관, 예약부터 반납까지를 한 DB에서 조회

## 데이터와 분석 과정
1. **설계:** 요구사항을 8개 영역으로 나누고 erwin으로 ERD 작성
2. **구현:** Oracle에 테이블, 외래키, 생애주기 뷰 생성
3. **데이터:** 프로젝트용 데이터 입력. 저장소에는 새로 만든 가상 데이터만 공개
4. **쿼리:** 고객, 물품, 운영 관점의 질문 57개를 SQL로 작성
5. **재검토:** 공개할 10개를 다시 확인해 4개의 수정본 작성

<details>
<summary>전체 ERD 보기</summary>

![ERD](docs/erd.png)
</details>

## 주요 결과

| 번호 | 질문 | 사용한 SQL | 결과 행 수 (원본 / 수정본) |
|---|---|---|---:|
| 01 | 환불한 고객과 물품 | 다중 조인 | 1 |
| 02 | 카카오페이로 평균보다 많이 결제한 고객 | 서브쿼리 | 1 |
| 03 * | 2개월 이상 대여된 물품의 평균 대여기간 | 날짜 함수, 집계 | 1 / 1 |
| 04 | 생애주기별 인기 중분류 상위 3개 | 순위 함수 | 2 |
| 06 * | 경상북도에서 무료로 빌릴 수 있는 미끄럼틀 | 다중 조인 | **0** / 1 |
| 53 * | 자녀가 없는 고객의 캠핑 물품 대여비율 | WITH, 뷰 | 1 / 2 |
| 54 | 물품별 대여 이력 | 외부 조인 | 3 |
| 55 * | 면접정장 대여 대상 고객 | 날짜 함수 | 3 / 2 |
| 56 | 가장 오래된 물품의 변동 이력 | 인라인 뷰, ROWNUM | 1 |
| 57 | 분실이 잦은 생애주기 | 뷰, 집계 | 1 |

\* 수정본 있음. 문제와 수정 이유: [docs/query_revisions.md](docs/query_revisions.md)

- 행 수는 저장소의 가상 데이터로 Oracle 21c에서 실행한 결과
- **06번 원본은 결과 0건:** 수리 이력이 있는 물품만 찾는 조건이 들어 있어, 조건에 맞는 미끄럼틀이 빠짐

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="docs/images/top_category_by_lifecycle_mobile_dark.svg">
  <source media="(max-width: 600px)" srcset="docs/images/top_category_by_lifecycle_mobile_light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/top_category_by_lifecycle_wide_dark.svg">
  <img src="docs/images/top_category_by_lifecycle_wide_light.svg" width="100%" alt="4번 쿼리 결과: 생애주기별 연결 중분류의 최다 대여 항목. 성인/장년기 공구/자재 294회 등">
</picture>

위 그림은 프로젝트 당시 입력한 데이터의 결과이므로 실제 대여 수요를 뜻하지 않습니다.

## 담당 역할

| 본인 | 팀 공동 |
|---|---|
| 팀장 | 요구사항 정의, ERD 설계 |
| 분류·키워드, 예약·대여, 결제, 공급처 15개 테이블 데이터 입력 | 나머지 테이블 데이터 입력 |
| 쿼리 보완, 최종 보고서의 쿼리 소개 작성 | 쿼리 57개 작성 |

공개한 쿼리 원본은 공동 작업이며, 쿼리별 작성자 기록은 없습니다. 수정본은 포트폴리오를 정리하며 추가했습니다.

## 한계와 개선점
- **고정된 생애주기 기준:** 뷰의 생년월일 범위가 고정값이라 시간이 지나면 맞지 않음 → 현재 날짜 기준 나이 계산으로 변경
- **제공기관 추적:** 예약에 기관 정보가 없어 어느 기관에서 빌렸는지 특정하기 어려움 → 예약 상세에 기관별 물품 키 추가

### 실행 상태
- **Oracle 21c 실행 확인 (2026-12-23):** DDL, 가상 데이터, 쿼리 14개(원본 10, 수정본 4) 모두 오류 없이 실행
- 테이블 37개, 컬럼 160개, 외래키 39개, 뷰 1개 생성 확인
- 소량의 가상 데이터로 확인한 것이며, 대용량 성능은 확인하지 않음
- 실행 확인은 오류 없이 실행됐다는 뜻. 원본 03·06·53·55번의 논리 문제는 수정본에서 보완

## 폴더 구조와 기술 스택
```
├── ddl/       테이블, 외래키, 뷰
├── data/      가상 데이터
├── queries/   original(원본 10개), revised(수정본 4개)
└── docs/      ERD, 쿼리 수정 기록, 그림
```
실행 순서: `ddl/01_tables.sql` → `data/sample_data.sql` → `ddl/02_foreign_keys.sql` → `ddl/03_views.sql` → `queries/`

Oracle, SQL, erwin
