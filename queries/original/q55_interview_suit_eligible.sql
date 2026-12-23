-- [55] 서울시 면접정장 대여 대상(18~39세) 고객
-- 분석 의도: 면접 정장 대여 가능 고객 조회
-- 출처: 최종보고서 100쪽 이미지에서 옮김 / Oracle 21c 실행 확인 (2026-12-23, 가상 데이터)
select u.*
from
    users u, v_users_lifecycle v,sido s, gugun g, dongli d
where
    u.user_no = v.user_no
    and u.dongli_no = d.dongli_no
    and d.gugun_no = g.gugun_no
    and g.sido_no = s.sido_no
    and s.sido_name = '서울특별시'
    and u.user_birth between '1986.01.01' and '2008.12.31'
;
