-- 생애주기 9단계 분류 뷰 (기준일 2026-02-19 고정, Oracle 21c 실행 확인 2026-12-23)
CREATE VIEW v_users_lifecycle
    (user_no, user_name, user_birth, user_sex, precise_age, lifecycle_no, lifecycle_name) AS
SELECT
    u.user_no,
    u.user_name,
    u.user_birth,
    u.user_sex,
    TRUNC(MONTHS_BETWEEN(TO_DATE('2026-02-19', 'YYYY-MM-DD'), u.user_birth) / 12, 1) AS precise_age,
    CASE
        WHEN u.user_birth BETWEEN TO_DATE('2026-01-01', 'YYYY-MM-DD') AND TO_DATE('2026-02-28', 'YYYY-MM-DD') THEN 'life_1'
        WHEN u.user_birth BETWEEN TO_DATE('2025-02-01', 'YYYY-MM-DD') AND TO_DATE('2025-12-31', 'YYYY-MM-DD') THEN 'life_2'
        WHEN u.user_birth BETWEEN TO_DATE('2020-01-01', 'YYYY-MM-DD') AND TO_DATE('2025-01-31', 'YYYY-MM-DD') THEN 'life_3'
        WHEN u.user_birth BETWEEN TO_DATE('2014-01-01', 'YYYY-MM-DD') AND TO_DATE('2019-12-31', 'YYYY-MM-DD') THEN 'life_4'
        WHEN u.user_birth BETWEEN TO_DATE('2008-01-01', 'YYYY-MM-DD') AND TO_DATE('2013-12-31', 'YYYY-MM-DD') THEN 'life_5'
        WHEN u.user_birth BETWEEN TO_DATE('1992-01-01', 'YYYY-MM-DD') AND TO_DATE('2007-12-31', 'YYYY-MM-DD') THEN 'life_6'
        WHEN u.user_birth BETWEEN TO_DATE('1962-01-01', 'YYYY-MM-DD') AND TO_DATE('1991-12-31', 'YYYY-MM-DD') THEN 'life_7'
        WHEN u.user_birth BETWEEN TO_DATE('1951-01-01', 'YYYY-MM-DD') AND TO_DATE('1961-12-31', 'YYYY-MM-DD') THEN 'life_8'
        WHEN u.user_birth <= TO_DATE('1950-12-31', 'YYYY-MM-DD') THEN 'life_9'
        ELSE '기타'
    END AS lifecycle_no,
    CASE
        WHEN u.user_birth BETWEEN TO_DATE('2026-01-01', 'YYYY-MM-DD') AND TO_DATE('2026-02-28', 'YYYY-MM-DD') THEN '신생아기'
        WHEN u.user_birth BETWEEN TO_DATE('2025-02-01', 'YYYY-MM-DD') AND TO_DATE('2025-12-31', 'YYYY-MM-DD') THEN '영아기'
        WHEN u.user_birth BETWEEN TO_DATE('2020-01-01', 'YYYY-MM-DD') AND TO_DATE('2025-01-31', 'YYYY-MM-DD') THEN '유아기'
        WHEN u.user_birth BETWEEN TO_DATE('2014-01-01', 'YYYY-MM-DD') AND TO_DATE('2019-12-31', 'YYYY-MM-DD') THEN '아동기'
        WHEN u.user_birth BETWEEN TO_DATE('2008-01-01', 'YYYY-MM-DD') AND TO_DATE('2013-12-31', 'YYYY-MM-DD') THEN '청소년기'
        WHEN u.user_birth BETWEEN TO_DATE('1992-01-01', 'YYYY-MM-DD') AND TO_DATE('2007-12-31', 'YYYY-MM-DD') THEN '청년기'
        WHEN u.user_birth BETWEEN TO_DATE('1962-01-01', 'YYYY-MM-DD') AND TO_DATE('1991-12-31', 'YYYY-MM-DD') THEN '성인/장년기'
        WHEN u.user_birth BETWEEN TO_DATE('1951-01-01', 'YYYY-MM-DD') AND TO_DATE('1961-12-31', 'YYYY-MM-DD') THEN '액티브시니어'
        WHEN u.user_birth <= TO_DATE('1950-12-31', 'YYYY-MM-DD') THEN '케어시니어'
        ELSE '기타'
    END AS lifecycle_name
FROM
    users u;
