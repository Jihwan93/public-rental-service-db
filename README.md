<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="docs/images/banner_mobile_dark.svg">
  <source media="(max-width: 600px)" srcset="docs/images/banner_mobile_light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/banner_wide_dark.svg">
  <img src="docs/images/banner_wide_light.svg" width="100%" alt="대여에 일조: 생애주기 기반 공공 대여 서비스 DB">
</picture>

# 대여에 일조: 생애주기 기반 공공 대여 서비스 DB

기관마다 흩어진 공공 대여 물품을 생애주기 기준으로 연결하고, 예약부터 반납까지 한곳에서 조회하는 Oracle DB

| | |
|---|---|
| **문제** | 공공 대여 물품 정보가 기관마다 흩어져 있어, 내 상황에 맞는 물품을 찾기 어려움 |
| **본인 역할** | 5인 팀 팀장, ERD 검토와 설명, 데이터 입력 자동화, 테이블 20개·컬럼 73개·쿼리 12개 작성 |
| **핵심 결과** | **테이블 37개, 컬럼 160개, 외래키 39개** 설계 / 분석 쿼리 **57개 설계, 대표 10개 공개** (팀 전체) |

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

**바로가기:** [배경](#1-배경과-문제-정의) · [데이터](#2-데이터) · [설계 과정](#3-설계-과정) · [내가 한 일](#4-내가-한-일) · [문제 해결](#5-문제-해결-사례) · [결과](#6-결과와-활용-방법) · [한계](#7-한계와-다음-단계) · [실행 방법](#8-폴더-구조와-실행-방법)

## 1. 배경과 문제 정의
- **배경:** 아기 용품, 면접 정장, 캠핑 용품처럼 필요한 물품은 나이와 가족 상황에 따라 달라지고, 쓰는 기간도 짧음
- **문제:** 대여 정보가 기관마다 흩어져 있어, 이용자가 여러 곳을 직접 찾아야 함
- **목표:** 생애주기 9단계를 기준으로 물품, 제공기관, 예약부터 반납까지를 한 DB에서 조회

| 누구를 돕는가 | 어떤 결정을 돕는가 |
|---|---|
| 이용자 | 내 생애주기에 맞는 물품을 어느 기관에서 빌릴지 |
| 운영자 | 어떤 물품을 늘리고, 점검하고, 안내할지 |

## 2. 데이터

| 구분 | 내용 |
|---|---|
| 프로젝트 데이터 | 이용자 정보는 실제 개인정보 대신 가상 데이터로 생성. 저장소에는 포함하지 않음 |
| 공개 데이터 | 실행 확인용으로 새로 만든 소량의 가상 데이터 ([sample_data.sql](data/sample_data.sql)) |
| 생애주기 기준 | 신생아기부터 케어시니어까지 9단계. 고객 나이로 구분 ([03_views.sql](ddl/03_views.sql)) |
| 나이 계산 기준일 | 프로젝트 시작일로 고정 ([03_views.sql](ddl/03_views.sql)) |

대여 기록은 프로젝트용으로 만든 것이므로, 쿼리 결과는 실제 대여 수요를 뜻하지 않습니다.

## 3. 설계 과정
팀 전체의 설계 흐름입니다. 본인이 맡은 부분은 [내가 한 일](#4-내가-한-일)에 따로 정리했습니다.

| 단계 | 무엇을 | 왜 그렇게 | 결과 |
|---|---|---|---|
| 1 | 요구사항을 8개 영역으로 구분 | 물품, 고객, 대여, 결제의 관계를 나눠 검토하기 위해 | 영역별 테이블 목록 |
| 2 | erwin으로 ERD 작성 | 중복과 빠진 관계를 구현 전에 찾기 위해 | 테이블 37개, 외래키 39개 |
| 3 | Oracle에 테이블과 뷰 생성 | 생애주기 계산을 쿼리마다 반복하지 않기 위해 | 생애주기 뷰 1개 |
| 4 | 프로젝트용 데이터 입력 | 쿼리 결과를 확인하기 위해 | 테이블별 데이터 |
| 5 | 고객, 물품, 운영 질문을 SQL로 작성 | 설계한 구조로 필요한 질문에 답할 수 있는지 확인하기 위해 | 쿼리 57개 |

### 테이블을 나눈 이유

| 나눈 구조 | 이유 |
|---|---|
| 물품 분류를 대·중·소 3단계로 구분 | 분류 이름을 한 곳에서 관리하고, 단계별로 집계하기 위해 |
| 지역을 시도·구군·동리 3단계로 구분 | 주소를 반복해 저장하지 않고, 원하는 지역 단위로 조회하기 위해 |
| 생애주기와 물품 사이에 매핑 테이블 추가 | 물품 하나가 여러 생애주기에 필요할 수 있음 |
| 예약, 예약 상세, 대여를 분리 | 예약 한 번에 여러 물품을 담고, 물품마다 연장·반납·환불을 따로 기록하기 위해 |
| 결제를 카드·현금·간편결제로 분리 | 결제수단마다 저장할 정보가 다름 |
| 물품 상태를 입고·출고·분실·수리·폐기로 분리 | 상태마다 기록할 정보가 다르고, 변동 이력을 남겨야 함 |

**대여 흐름:** 예약 → 예약 상세(물품별) → 대여 → 연장 · 반납 · 환불

<details>
<summary>전체 ERD 보기</summary>

![ERD](docs/erd.png)
</details>

## 4. 내가 한 일

| 항목 | 본인 | 팀 전체 |
|---|---:|---:|
| 테이블 작성 | 20개 | 37개 |
| 컬럼 작성 | 73개 | 160개 |
| 쿼리 작성 | 12개 | 57개 |

공개한 쿼리 10개에는 쿼리별 작성자 기록이 없어, 본인이 작성한 쿼리를 따로 표시하지 않았습니다.

### 팀장, ERD 검토와 설명
- **상황:** 영역별로 나눠 설계하면 테이블 사이의 연결이 빠지거나 내용이 겹치기 쉬움
- **판단:** 개별 테이블보다 예약부터 반납까지의 흐름이 이어지는지를 먼저 확인
- **실행:** 팀이 만든 ERD를 검토하고, 구조와 테이블을 나눈 이유를 강사에게 설명
- **결과:** 테이블 37개를 하나의 ERD로 정리
- **파일:** [전체 ERD](docs/erd.png), [01_tables.sql](ddl/01_tables.sql), [02_foreign_keys.sql](ddl/02_foreign_keys.sql)

### 데이터 입력 자동화
- **상황:** 쿼리를 확인하려면 여러 테이블에 많은 행이 필요하지만, 한 줄씩 입력하면 시간이 오래 걸림
- **판단:** 형식이 반복되는 데이터는 코드로 만들 수 있다고 판단
- **실행:** PL/SQL 익명 블록에서 FOR LOOP로 행을 반복 생성하고, DBMS_RANDOM으로 값을 다양하게 입력
- **결과:** INSERT 문을 하나씩 쓰지 않고 반복 데이터를 입력
- **코드:** 당시 입력 코드는 저장소에 없음. 공개한 [sample_data.sql](data/sample_data.sql)은 실행 확인용으로 따로 만든 파일

### 테이블과 쿼리 작성
- **상황:** 같은 데이터를 고객, 물품, 운영의 서로 다른 관점에서 조회해야 함
- **판단:** 쿼리를 쓰기 전에 "누가 어떤 결정을 하려는가"를 먼저 정함
- **실행:** 테이블 20개와 컬럼 73개를 작성하고, 업무 질문을 SQL로 옮긴 쿼리 12개 작성
- **결과:** 팀 전체 쿼리 57개 중 12개 담당

### 공개 전 쿼리 재검토 (프로젝트 후 개인 작업)
- **상황:** 저장소에 공개할 쿼리가 질문에 맞는 답을 내는지 다시 확인할 필요가 있었음
- **판단:** 오류 없이 실행되는 것과 질문에 맞게 답하는 것은 다르다고 보고 조건을 하나씩 대조
- **실행:** 대표 쿼리 10개를 Oracle 21c에서 실행하고, 문제가 있는 4개는 원본을 남긴 채 수정본 작성
- **결과:** 결과가 0건이던 쿼리와 대상이 잘못 집계되던 쿼리를 수정
- **기록:** [query_revisions.md](docs/query_revisions.md)

## 5. 문제 해결 사례

### 사례 1. 결과가 0건인 무료 물품 조회 (06번)

| | 내용 |
|---|---|
| **질문** | 경상북도에서 무료로 빌릴 수 있는 미끄럼틀은 어느 기관에 있는가 |
| **처음 방식** | 물품, 기관, 지역에 수리 이력 테이블까지 함께 조인 |
| **실패한 이유** | 내부 조인이라 **수리한 적이 있는 물품만 남음**. 수리 이력이 없는 미끄럼틀이 결과에서 빠짐 |
| **바꾼 방법** | 질문과 관계없는 수리 이력 조인을 제거하고, 수량이 1개 이상인 조건 추가 |
| **달라진 점** | 같은 가상 데이터에서 0건 → 1건 |

[원본](queries/original/q06_free_slide_providers.sql) · [수정본](queries/revised/q06_free_slide_providers.sql)

### 사례 2. 질문과 집계 대상이 달랐던 비율 계산 (53번)

| | 내용 |
|---|---|
| **질문** | 자녀가 없는 청년·장년 고객은 캠핑 물품을 얼마나 빌리는가 |
| **처음 방식** | 장년기 고객의 전체 대여 중 캠핑 물품 비율 계산 |
| **실패한 이유** | "자녀가 없는" 조건이 없고 청년기가 빠져, **비율의 분모가 질문과 다름** |
| **바꾼 방법** | 자녀 생일이 비어 있는 고객으로 한정하고 청년기 포함 |
| **달라진 점** | 같은 가상 데이터에서 1건, 50% → 2건, 100% |

비율은 소량의 가상 데이터로 조건의 차이를 확인한 값입니다. 자녀 생일이 단순히 입력되지 않은 고객은 구분할 수 없습니다.

[원본](queries/original/q53_camping_rental_rate.sql) · [수정본](queries/revised/q53_camping_rental_rate.sql)

## 6. 결과와 활용 방법

| 번호 | 비즈니스 질문과 활용 | 사용한 SQL | 결과 행 수 |
|---|---|---|---:|
| [01](queries/original/q01_refund_customers.sql) | **환불한 고객과 물품은?**<br>활용: 환불 누락, 처리 오류 점검 | 다중 조인 | 1 |
| [02](queries/original/q02_kakaopay_above_average.sql) | **카카오페이로 평균보다 많이 결제한 고객은?**<br>활용: 결제수단별 마케팅 | 서브쿼리 | 1 |
| [03](queries/original/q03_long_term_rentals.sql) * | **2개월 이상 대여된 물품의 평균 대여기간은?**<br>활용: 대여 기간과 재고 운영 | 날짜 함수, 집계 | 1 / 1 |
| [04](queries/original/q04_top3_category_by_lifecycle.sql) | **생애주기별 인기 중분류 상위 3개는?**<br>활용: 생애주기별 물품 구성 | 순위 함수 | 2 |
| [06](queries/original/q06_free_slide_providers.sql) * | **경상북도에서 무료로 빌릴 수 있는 미끄럼틀은?**<br>활용: 조건에 맞는 기관 안내 | 다중 조인 | **0** / 1 |
| [53](queries/original/q53_camping_rental_rate.sql) * | **자녀가 없는 고객의 캠핑 물품 대여비율은?**<br>활용: 고객 유형별 수요 분석 | WITH, 뷰 | 1 / 2 |
| [54](queries/original/q54_rental_history.sql) | **물품별 대여 이력은?**<br>활용: 고객 문의 대응 | 외부 조인 | 3 |
| [55](queries/original/q55_interview_suit_eligible.sql) * | **면접정장을 빌릴 수 있는 고객은?**<br>활용: 대상 고객 안내 | 날짜 함수 | 3 / 2 |
| [56](queries/original/q56_oldest_item_changes.sql) | **가장 오래된 물품의 변동 이력은?**<br>활용: 점검, 교체 대상 확인 | 인라인 뷰, ROWNUM | 1 |
| [57](queries/original/q57_lost_items_by_lifecycle.sql) | **분실이 잦은 생애주기는?**<br>활용: 분실 예방 안내 | 뷰, 집계 | 1 |

\* 수정본이 있는 쿼리이며, 행 수는 "원본 / 수정본" 순서입니다. 모두 저장소의 가상 데이터로 Oracle 21c에서 실행한 결과입니다.

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="docs/images/top_category_by_lifecycle_mobile_dark.svg">
  <source media="(max-width: 600px)" srcset="docs/images/top_category_by_lifecycle_mobile_light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/top_category_by_lifecycle_wide_dark.svg">
  <img src="docs/images/top_category_by_lifecycle_wide_light.svg" width="100%" alt="4번 쿼리 결과: 생애주기별 연결 중분류의 최다 대여 항목. 성인/장년기 공구/자재 294회 등">
</picture>

위 그림은 프로젝트 당시 입력한 데이터의 결과이며, 실제 대여 수요를 뜻하지 않습니다.

<details>
<summary>수정한 쿼리 4개의 문제와 바꾼 내용 보기</summary>

| 번호 | 문제 | 바꾼 내용 |
|---|---|---|
| [03](queries/revised/q03_long_term_rentals.sql) | 날짜 컬럼을 다시 날짜로 변환해, 접속 환경에 따라 결과가 달라질 수 있음 | 변환 제거, 날짜끼리 직접 계산 |
| [06](queries/revised/q06_free_slide_providers.sql) | 수리 이력이 있는 물품만 조회 | 관계없는 조인 제거, 수량 조건 추가 |
| [53](queries/revised/q53_camping_rental_rate.sql) | 자녀 조건과 청년기가 빠짐 | 두 조건 추가 |
| [55](queries/revised/q55_interview_suit_eligible.sql) | 날짜를 문자열과 비교하고, 만 40세가 포함됨 | 기준일의 만 나이로 계산 |

자세한 내용: [docs/query_revisions.md](docs/query_revisions.md)

</details>

## 7. 한계와 다음 단계

| 한계 | 다음 단계 |
|---|---|
| 생애주기 뷰의 생년월일 범위가 고정값이라 시간이 지나면 맞지 않음 | 현재 날짜 기준 나이 계산으로 변경 |
| 예약에 기관 정보가 없어 어느 기관에서 빌렸는지 특정하기 어려움 | 예약 상세에 기관별 물품 키 추가 |
| 04번은 고객이 아니라 물품에 연결된 생애주기로 집계 | 대여한 고객의 생애주기로 집계한 결과와 비교 |
| 소량의 가상 데이터로만 확인해 대용량 성능은 알 수 없음 | 데이터를 늘려 실행 계획과 인덱스 검토 |

## 8. 폴더 구조와 실행 방법
```
├── ddl/       테이블, 외래키, 뷰
├── data/      가상 데이터
├── queries/   original(원본 10개), revised(수정본 4개)
└── docs/      ERD, 쿼리 수정 기록, 그림
```

**실행 순서**
1. [ddl/01_tables.sql](ddl/01_tables.sql)
2. [data/sample_data.sql](data/sample_data.sql)
3. [ddl/02_foreign_keys.sql](ddl/02_foreign_keys.sql)
4. [ddl/03_views.sql](ddl/03_views.sql)
5. `queries/`

- **실행 확인 (Oracle 21c, 2026-12-23):** 테이블 37개, 컬럼 160개, 외래키 39개, 뷰 1개 생성. 쿼리 14개(원본 10, 수정본 4)를 오류 없이 실행
- 오류 없이 실행됐다는 뜻이며, 원본 03·06·53·55번의 논리 문제는 수정본에서 보완

**기술 스택:** Oracle, SQL, PL/SQL, erwin
