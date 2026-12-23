-- [06] 경상북도에서 무료 대여 가능한 미끄럼틀과 제공기관
-- 분석 의도: 특정 물품에 조건을 주고 알맞는 제공기관 조회
-- 출처: 최종보고서 36쪽 이미지에서 옮김 / Oracle 21c 실행 확인 (2026-12-23, 가상 데이터), 결과 0건
select
    p.provider_name as "제공기관명",
    i.item_name as "물품명",
    p.provider_tel as "제공기관연락처",
    p.detail_adr_provider as "제공기관주소",
    p.use_weekday as "운영요일",
    p.use_time as "운영시간",
    p.rest_date as "휴관일자",
    p.parking as "주차여부",
    ipm.provider_item_quantity as "대여가능수량"
from
    provider p,
    item_provider_mapping ipm,
    item i,
    item_change ic,
    item_change_fix icf,
    sido s,
    gugun g,
    dongli d
where
    p.provider_no = ipm.provider_no
    and ipm.item_no = i.item_no
    and s.sido_no = g.sido_no
    and g.gugun_no = d.gugun_no
    and d.dongli_no = p.dongli_no
    and i.item_no = ic.item_no
    and ic.item_change_no = icf.item_change_no
    and i.item_name like '%미끄럼틀%'
    and s.sido_name = '경상북도'
    and i.standard_fee = 0;
