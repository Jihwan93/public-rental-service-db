-- [03 수정본] 2개월 이상 장기 대여된 물품의 평균 대여기간
-- 수정 이유: docs/query_revisions.md
-- Oracle 21c 실행 확인 (2026-12-23, 가상 데이터)
select
    i.item_no as "물품번호",
    i.item_name as "물품명",
    avg(ri.return_date - rd.take_date) as "평균대여기간"
from
    item i,
    reser_detail rd,
    reser_detail_rental_mapping rdrm,
    return_item ri
where
    i.item_no = rd.item_no
    and rd.reser_detail_no = rdrm.reser_detail_no
    and rdrm.reser_detail_rental_mapping_no = ri.reser_detail_rental_mapping_no
    and months_between(ri.return_date, rd.take_date) >= 2
group by i.item_name, i.item_no
order by 3 desc;
