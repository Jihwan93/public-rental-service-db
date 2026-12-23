-- [02] 카카오페이로 평균 이상 금액을 결제한 고객과 전체 평균
-- 분석 의도: 결제 수단별 마케팅 전략에 활용
-- 출처: 최종보고서 32쪽 이미지에서 옮김 / Oracle 21c 실행 확인 (2026-12-23, 가상 데이터)
select
    u.user_name as "사용자명",
    u.user_birth as "사용자생일",
    pmd.price_digital as "지불금액",
    (select round(avg(fullpay),1) from rental) as "평균지불금액"
from
    users u,
    rental r,
    pay_method pm,
    pay_method_digital pmd
where
    u.user_no = r.user_no
    and r.rental_no = pm.rental_no
    and pm.pay_method_no = pmd.pay_method_no
    and pmd.platform_name = '카카오페이'
    and pmd.price_digital >= (select avg(fullpay) from rental);
