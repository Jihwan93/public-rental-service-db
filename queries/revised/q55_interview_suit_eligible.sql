-- [55 수정본] 서울시 면접정장 대여 대상(18~39세) 고객
-- 수정 이유: docs/query_revisions.md
-- Oracle 21c 실행 확인 (2026-12-23, 가상 데이터)
select
    u.user_no as "고객번호",
    u.user_name as "고객명",
    u.user_birth as "생년월일",
    g.gugun_name as "구군"
from
    users u, sido s, gugun g, dongli d
where
    u.dongli_no = d.dongli_no
    and d.gugun_no = g.gugun_no
    and g.sido_no = s.sido_no
    and s.sido_name = '서울특별시'
    and months_between(date '2026-02-19', u.user_birth) >= 18 * 12
    and months_between(date '2026-02-19', u.user_birth) < 40 * 12;
