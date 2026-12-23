-- [53] 자녀가 없는 청년/장년기 고객의 캠핑 물품 대여비율
-- 분석 의도: 미자녀 고객의 수요 분석
-- 출처: 최종보고서 97~98쪽 이미지에서 옮김 / Oracle 21c 실행 확인 (2026-12-23, 가상 데이터)
with nochild_rentals as (
    select
        r.user_no, v.user_name, i.item_name, dc.sub_category_no, (
            select
                lifecycle_name
            from
                lifecycle
            where
                lifecycle_no = 'life_7') as life_name
    from
        rental r, reser_detail_rental_mapping rdrm, reser_detail rd, item i, detail_category dc, v_users_lifecycle v
    where
        r.rental_no = rdrm.rental_no
        and rdrm.reser_detail_no = rd.reser_detail_no
        and rd.item_no = i.item_no
        and i.detail_category_no = dc.detail_category_no
        and r.user_no = v.user_no
        and v.lifecycle_no = 'life_7'),
camping_rentals as (
    select *
    from
        nochild_rentals
    where
        sub_category_no = 'sub_55'),
rate_calc as (
    select
        round(
        (select count(*) from camping_rentals) * 100.0 / nullif((select count(*)
        from nochild_rentals), 0), 2) || '%' as rental_rate from dual)
select
    c.user_name as "고객명", c.life_name as "생애주기명", c.item_name as "캠핑관련물품명",
    (select
        rental_rate from rate_calc) as "카테고리대여비율"
from
    camping_rentals c
order by c.user_name;
