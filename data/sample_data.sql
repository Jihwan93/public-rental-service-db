-- 구조와 쿼리 확인용 가상 데이터. 실제 인물, 기관, 연락처와 무관함.
-- Oracle 21c 실행 확인 (2026-12-23). 실행 순서: ddl/01 -> 이 파일 -> ddl/02 -> ddl/03

-- 지역
INSERT INTO sido (sido_no, sido_name) VALUES ('sido_1', '서울특별시');
INSERT INTO sido (sido_no, sido_name) VALUES ('sido_2', '경상북도');
INSERT INTO gugun (gugun_no, gugun_name, sido_no) VALUES ('gugun_1', '가상구', 'sido_1');
INSERT INTO gugun (gugun_no, gugun_name, sido_no) VALUES ('gugun_2', '가상군', 'sido_2');
INSERT INTO dongli (dongli_no, dongli_name, gugun_no) VALUES ('dongli_1', '가상동', 'gugun_1');
INSERT INTO dongli (dongli_no, dongli_name, gugun_no) VALUES ('dongli_2', '가상리', 'gugun_2');

-- 생애주기
INSERT INTO lifecycle (lifecycle_no, min_year, min_month, max_year, max_month, lifecycle_name) VALUES ('life_3', 1, 0, 6, 0, '유아기');
INSERT INTO lifecycle (lifecycle_no, min_year, min_month, max_year, max_month, lifecycle_name) VALUES ('life_6', 19, 0, 34, 0, '청년기');
INSERT INTO lifecycle (lifecycle_no, min_year, min_month, max_year, max_month, lifecycle_name) VALUES ('life_7', 35, 0, 64, 0, '성인/장년기');

-- 분류와 물품
INSERT INTO main_category (main_category_no, main_category_name) VALUES ('main_1', '육아');
INSERT INTO main_category (main_category_no, main_category_name) VALUES ('main_2', '여가');
INSERT INTO sub_category (sub_category_no, main_category_no, sub_category_name) VALUES ('sub_1', 'main_1', '실내대형완구');
INSERT INTO sub_category (sub_category_no, main_category_no, sub_category_name) VALUES ('sub_55', 'main_2', '캠핑용품');
INSERT INTO detail_category (detail_category_no, sub_category_no, detail_category_name) VALUES ('detail_1', 'sub_1', '미끄럼틀');
INSERT INTO detail_category (detail_category_no, sub_category_no, detail_category_name) VALUES ('detail_2', 'sub_55', '텐트');
INSERT INTO sub_lifecycle_mapping (sub_lifecycle_mapping_no, sub_category_no, lifecycle_no) VALUES ('slm_1', 'sub_1', 'life_3');
INSERT INTO sub_lifecycle_mapping (sub_lifecycle_mapping_no, sub_category_no, lifecycle_no) VALUES ('slm_2', 'sub_55', 'life_7');
INSERT INTO item (item_no, item_name, item_quantity, standard_fee, extention_fee, detail_category_no, max_extension, standard_use_term) VALUES ('m_1', '가상 미끄럼틀', 2, 0, 0, 'detail_1', 1, 14);
INSERT INTO item (item_no, item_name, item_quantity, standard_fee, extention_fee, detail_category_no, max_extension, standard_use_term) VALUES ('m_2', '가상 텐트', 3, 5000, 1000, 'detail_2', 1, 7);

-- 제공기관
INSERT INTO provider (provider_no, provider_name, manager, provider_tel, parking, elevator, rest_date, use_time, use_weekday, dongli_no, detail_adr_provider) VALUES ('p_1', '가상대여소', '담당자A', '000-0000-0000', 'Y', 'N', '일요일', '09:00~18:00', '월요일~토요일', 'dongli_2', '가상로 1');
INSERT INTO item_provider_mapping (item_provider_mapping_no, reg_date_item, provider_item_quantity, item_no, provider_no) VALUES ('ipm_1', DATE '2025-01-01', 2, 'm_1', 'p_1');
INSERT INTO item_provider_mapping (item_provider_mapping_no, reg_date_item, provider_item_quantity, item_no, provider_no) VALUES ('ipm_2', DATE '2025-03-01', 3, 'm_2', 'p_1');

-- 고객: A 자녀 없음(장년기), B 자녀 있음(장년기), C 자녀 없음(청년기)
INSERT INTO users (user_no, user_name, user_birth, user_sex, user_tel, user_email, lastchild_birth, dongli_no, detail_adr, interested_keyword, signup_datetime) VALUES ('u_1', '가상고객A', DATE '1986-01-10', '여성', '000-0000-0001', 'a@example.com', NULL, 'dongli_1', '가상아파트', '캠핑', DATE '2025-01-01');
INSERT INTO users (user_no, user_name, user_birth, user_sex, user_tel, user_email, lastchild_birth, dongli_no, detail_adr, interested_keyword, signup_datetime) VALUES ('u_2', '가상고객B', DATE '1988-05-20', '남성', '000-0000-0002', 'b@example.com', DATE '2023-04-01', 'dongli_1', '가상아파트', '육아', DATE '2025-01-01');
INSERT INTO users (user_no, user_name, user_birth, user_sex, user_tel, user_email, lastchild_birth, dongli_no, detail_adr, interested_keyword, signup_datetime) VALUES ('u_3', '가상고객C', DATE '2000-08-15', '여성', '000-0000-0003', 'c@example.com', NULL, 'dongli_1', '가상빌라', '캠핑', DATE '2025-01-01');

-- 예약, 대여
INSERT INTO reservation (reser_no, reser_date, user_no, reser_quantity) VALUES ('res_1', DATE '2025-05-01', 'u_1', 1);
INSERT INTO reservation (reser_no, reser_date, user_no, reser_quantity) VALUES ('res_2', DATE '2025-09-01', 'u_2', 1);
INSERT INTO reservation (reser_no, reser_date, user_no, reser_quantity) VALUES ('res_3', DATE '2026-01-05', 'u_3', 1);
INSERT INTO reser_detail (reser_detail_no, item_no, return_due_date, take_date, item_pay, reser_hope_date, reser_no, reser_reason) VALUES ('rd_1', 'm_2', DATE '2025-08-10', DATE '2025-05-02', 9000, DATE '2025-05-02', 'res_1', '예시');
INSERT INTO reser_detail (reser_detail_no, item_no, return_due_date, take_date, item_pay, reser_hope_date, reser_no, reser_reason) VALUES ('rd_2', 'm_1', DATE '2025-09-16', DATE '2025-09-02', 0, DATE '2025-09-02', 'res_2', '예시');
INSERT INTO reser_detail (reser_detail_no, item_no, return_due_date, take_date, item_pay, reser_hope_date, reser_no, reser_reason) VALUES ('rd_3', 'm_2', DATE '2026-01-13', DATE '2026-01-06', 5000, DATE '2026-01-06', 'res_3', '예시');
INSERT INTO rental (rental_no, pay_method, fullpay, full_rental_quantity, user_no, reser_no) VALUES ('ren_1', '간편결제', 9000, 1, 'u_1', 'res_1');
INSERT INTO rental (rental_no, pay_method, fullpay, full_rental_quantity, user_no, reser_no) VALUES ('ren_2', '무료', 0, 1, 'u_2', 'res_2');
INSERT INTO rental (rental_no, pay_method, fullpay, full_rental_quantity, user_no, reser_no) VALUES ('ren_3', '카드', 5000, 1, 'u_3', 'res_3');
INSERT INTO pay_method (pay_method_no, pay_method_name, rental_no) VALUES ('pay_1', '간편결제', 'ren_1');
INSERT INTO pay_method_digital (digital_no, platform_name, price_digital, date_digital, pay_method_no) VALUES ('dig_1', '카카오페이', 9000, DATE '2025-05-02', 'pay_1');

-- 물품 변동: 입고, 출고, 분실, 수리 (m_1은 수리 이력 없음)
INSERT INTO item_change (item_change_no, item_no) VALUES ('ic_1', 'm_1');
INSERT INTO item_change (item_change_no, item_no) VALUES ('ic_2', 'm_2');
INSERT INTO item_change (item_change_no, item_no) VALUES ('ic_3', 'm_2');
INSERT INTO item_change (item_change_no, item_no) VALUES ('ic_4', 'm_2');
INSERT INTO item_change_get (get_no, get_date, item_change_no) VALUES ('get_1', DATE '2025-01-01', 'ic_1');
INSERT INTO item_change_out (out_no, out_date, item_change_no) VALUES ('out_1', DATE '2025-05-02', 'ic_2');
INSERT INTO item_change_lost (lost_no, lost_date, item_change_no) VALUES ('lost_1', DATE '2026-01-10', 'ic_3');
INSERT INTO item_change_fix (fix_no, fix_date, item_change_no) VALUES ('fix_1', DATE '2025-12-01', 'ic_4');

-- 대여 내역과 반납, 환불 (rd_3은 대여 중)
INSERT INTO reser_detail_rental_mapping (reser_detail_rental_mapping_no, rental_no, reser_detail_no, rental_date, out_no) VALUES ('map_1', 'ren_1', 'rd_1', DATE '2025-05-02', 'out_1');
INSERT INTO reser_detail_rental_mapping (reser_detail_rental_mapping_no, rental_no, reser_detail_no, rental_date, out_no) VALUES ('map_2', 'ren_2', 'rd_2', DATE '2025-09-02', NULL);
INSERT INTO reser_detail_rental_mapping (reser_detail_rental_mapping_no, rental_no, reser_detail_no, rental_date, out_no) VALUES ('map_3', 'ren_3', 'rd_3', DATE '2026-01-06', NULL);
INSERT INTO return_item (return_no, return_check_result, return_date, reser_detail_rental_mapping_no) VALUES ('ret_1', '정상', DATE '2025-08-05', 'map_1');
INSERT INTO return_item (return_no, return_check_result, return_date, reser_detail_rental_mapping_no) VALUES ('ret_2', '정상', DATE '2025-09-15', 'map_2');
INSERT INTO refund (refund_no, refund_pay, refund_date, reser_detail_rental_mapping_no) VALUES ('ref_1', 1000, DATE '2025-05-03', 'map_1');

COMMIT;
