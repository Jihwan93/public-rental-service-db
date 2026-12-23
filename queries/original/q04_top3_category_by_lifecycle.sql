-- [04] 생애주기별 대여 상위 3개 중분류
-- 분석 의도: 생애주기별 인기물품 조회
-- 출처: 최종보고서 34쪽 이미지에서 옮김 / Oracle 21c 실행 확인 (2026-12-23, 가상 데이터)
select *
from (
    select
        l.lifecycle_name as "생애주기명",
        sc.sub_category_name as "중분류명",
        count(rdrm.reser_detail_rental_mapping_no) as "대여횟수",
        rank() over(partition by l.lifecycle_name
        order by count(rdrm.reser_detail_rental_mapping_no) desc) as rank1
    from lifecycle l,
        sub_category sc,
        sub_lifecycle_mapping slm,
        item i,
        detail_category dc,
        reser_detail rd,
        reser_detail_rental_mapping rdrm
    where
        l.lifecycle_no = slm.lifecycle_no
        and slm.sub_category_no = sc.sub_category_no
        and sc.sub_category_no = dc.sub_category_no
        and dc.detail_category_no = i.detail_category_no
        and i.item_no = rd.item_no
        and rd.reser_detail_no = rdrm.reser_detail_no
    group by l.lifecycle_name, sc.sub_category_name
    order by 1, 3 desc
)
where rank1 <= 3;
