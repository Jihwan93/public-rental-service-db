-- [03] 2개월 이상 장기 대여된 물품의 평균 대여기간
-- 분석 의도: 운영 효율성 향상
-- 출처: 최종보고서 33쪽 이미지에서 옮김 / Oracle 21c 실행 확인 (2026-12-23, 가상 데이터)
select
    i.item_no as "물품번호",
    i.item_name as "물품명",
    avg(to_date(ri.return_date,'yy/mm/dd') - to_date(rd.take_date,'yy/mm/dd'))
    as "평균대여기간"
from users u,
    item i,
    reservation r,
    reser_detail rd,
    reser_detail_rental_mapping rdrm,
    return_item ri
where i.item_no = rd.item_no
    and u.user_no = r.user_no
    and r.reser_no = rd.reser_no
    and rd.reser_detail_no = rdrm.reser_detail_no
    and rdrm.reser_detail_rental_mapping_no = ri.reser_detail_rental_mapping_no
    and months_between(to_date(ri.return_date,'yy/mm/dd'),
    to_date(rd.take_date,'yy/mm/dd')) >= 2
group by i.item_name, i.item_no
order by 3 desc;
