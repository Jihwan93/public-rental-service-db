-- [56] 등록일이 가장 오래된 물품의 변동유형
-- 분석 의도: 오래된 물품 관리 목적
-- 출처: 최종보고서 101~102쪽 이미지에서 옮김 / Oracle 21c 실행 확인 (2026-12-23, 가상 데이터)
select
    i.item_no as 물품번호, i.item_name as 물품명, t.change_type as 변동유형
from
    item i, item_change ic,(
        select
            item_no
        from (
            select
                item_no
            from
                item_provider_mapping order by reg_date_item asc)
        where
            rownum = 1)
    old_item,
    (
        select
            item_change_no,'입고' as change_type from item_change_get
            union all
        select
            item_change_no,'출고'
        from
            item_change_out
            union all
        select
            item_change_no,'분실'
        from
            item_change_lost
            union all
        select
            item_change_no,'수리'
        from
            item_change_fix
            union all
        select
            item_change_no,'폐기'
        from
            item_change_delete) t
where
    i.item_no = old_item.item_no
    and i.item_no = ic.item_no
    and ic.item_change_no = t.item_change_no
order by t.change_type;
