-- [54] 대여 이력과 반납일, 대여 중이면 반납예정일
-- 분석 의도: 고객의 대여이력 조회
-- 출처: 최종보고서 99쪽 이미지에서 옮김 / Oracle 21c 실행 확인 (2026-12-23, 가상 데이터)
select
    i.item_name as "물품명", rdrm.rental_date as "대여시작날짜", p.provider_name as "제공기관명",
    ret.return_date as "반납일",
    case
    when ret.return_date is null then rd.return_due_date
    else null
    end as "반납예정일"
from
    item i, reser_detail_rental_mapping rdrm, provider p, item_provider_mapping ipm,
    return_item ret, reser_detail rd
where
    i.item_no = rd.item_no
    and ipm.item_no = i.item_no
    and ipm.provider_no = p.provider_no
    and rd.reser_detail_no = rdrm.reser_detail_no
    and rdrm.reser_detail_rental_mapping_no = ret.reser_detail_rental_mapping_no(+)
order by rdrm.rental_date desc
;
