-- [53 수정본] 자녀가 없는 청년/장년기 고객의 캠핑 물품 대여비율
-- 수정 이유: docs/query_revisions.md
-- Oracle 21c 실행 확인 (2026-12-23, 가상 데이터)
with nochild_rentals as (
    select
        r.user_no, v.user_name, v.lifecycle_name, i.item_name, dc.sub_category_no
    from
        rental r, reser_detail_rental_mapping rdrm, reser_detail rd, item i, detail_category dc,
        v_users_lifecycle v, users u
    where
        r.rental_no = rdrm.rental_no
        and rdrm.reser_detail_no = rd.reser_detail_no
        and rd.item_no = i.item_no
        and i.detail_category_no = dc.detail_category_no
        and r.user_no = v.user_no
        and r.user_no = u.user_no
        and u.lastchild_birth is null
        and v.lifecycle_no in ('life_6', 'life_7')),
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
    c.user_name as "고객명", c.lifecycle_name as "생애주기명", c.item_name as "캠핑관련물품명",
    (select
        rental_rate from rate_calc) as "카테고리대여비율"
from
    camping_rentals c
order by c.user_name;
