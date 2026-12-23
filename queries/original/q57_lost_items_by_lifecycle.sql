-- [57] 생애주기별 물품 분실 고객 수
-- 분석 의도: 물품사고가 빈번하게 일어나는 생애주기 조회
-- 출처: 최종보고서 103쪽 이미지에서 옮김 / Oracle 21c 실행 확인 (2026-12-23, 가상 데이터)
select
    v.lifecycle_name as "생애주기명", count(distinct u.user_no) as "분실고객수"
from
    v_users_lifecycle v, users u, reservation re, reser_detail rd, item_change ic,
    item_change_lost icl
where
    v.user_no = u.user_no
    and u.user_no = re.user_no
    and re.reser_no = rd.reser_no
    and ic.item_change_no = icl.item_change_no
    and rd.item_no = ic.item_no
    and rd.take_date = (
        select
            max(rd2.take_date)
        from
            reser_detail rd2
        where
            rd2.item_no = rd.item_no
            and rd2.take_date <= icl.lost_date)
group by v.lifecycle_name
order by "분실고객수" desc;
