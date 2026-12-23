-- [01] 환불 대상 고객의 이름, 대여한 물품 번호, 환불 금액
-- 분석 의도: 환불 누락이나 행정 오류 점검
-- 출처: 최종보고서 31쪽 이미지에서 옮김 / Oracle 21c 실행 확인 (2026-12-23, 가상 데이터)
select
    u.user_name as "사용자명",
    i.item_no as "물품번호",
    ref.refund_pay as "환불금액"
from
    refund ref,
    reser_detail_rental_mapping rdrm,
    reser_detail rd,
    reservation res,
    item i,
    users u
where
    ref.reser_detail_rental_mapping_no = rdrm.reser_detail_rental_mapping_no
    and rdrm.reser_detail_no = rd.reser_detail_no
    and rd.item_no = i.item_no
    and rd.reser_no = res.reser_no
    and res.user_no = u.user_no
;
