-- 외래키 (원본 덤프에서 추출, Oracle 21c 실행 확인 2026-12-23)

ALTER TABLE detail_category ADD CONSTRAINT fk_detail_sub
    FOREIGN KEY (sub_category_no) REFERENCES sub_category (sub_category_no) ON DELETE SET NULL;
ALTER TABLE dongli ADD CONSTRAINT fk_dongli_gugun
    FOREIGN KEY (gugun_no) REFERENCES gugun (gugun_no);
ALTER TABLE gugun ADD CONSTRAINT fk_gugun_sido
    FOREIGN KEY (sido_no) REFERENCES sido (sido_no);
ALTER TABLE item ADD CONSTRAINT fk_item_detail
    FOREIGN KEY (detail_category_no) REFERENCES detail_category (detail_category_no) ON DELETE SET NULL;
ALTER TABLE item_change ADD CONSTRAINT fk_ic_item
    FOREIGN KEY (item_no) REFERENCES item (item_no) ON DELETE SET NULL;
ALTER TABLE item_change_delete ADD CONSTRAINT fk_icd_change
    FOREIGN KEY (item_change_no) REFERENCES item_change (item_change_no) ON DELETE SET NULL;
ALTER TABLE item_change_fix ADD CONSTRAINT fk_icf_change
    FOREIGN KEY (item_change_no) REFERENCES item_change (item_change_no) ON DELETE SET NULL;
ALTER TABLE item_change_get ADD CONSTRAINT fk_icg_change
    FOREIGN KEY (item_change_no) REFERENCES item_change (item_change_no) ON DELETE SET NULL;
ALTER TABLE item_change_lost ADD CONSTRAINT fk_icl_change
    FOREIGN KEY (item_change_no) REFERENCES item_change (item_change_no) ON DELETE SET NULL;
ALTER TABLE item_change_out ADD CONSTRAINT fk_ico_change
    FOREIGN KEY (item_change_no) REFERENCES item_change (item_change_no) ON DELETE SET NULL;
ALTER TABLE item_img ADD CONSTRAINT fk_img_item
    FOREIGN KEY (item_no) REFERENCES item (item_no) ON DELETE SET NULL;
ALTER TABLE item_keyword_mapping ADD CONSTRAINT fk_ikm_item
    FOREIGN KEY (item_no) REFERENCES item (item_no) ON DELETE SET NULL;
ALTER TABLE item_keyword_mapping ADD CONSTRAINT fk_ikm_keyword
    FOREIGN KEY (item_keyword_no) REFERENCES item_keyword (item_keyword_no) ON DELETE SET NULL;
ALTER TABLE item_lifecycle_mapping ADD CONSTRAINT fk_il_item
    FOREIGN KEY (item_no) REFERENCES item (item_no) ON DELETE SET NULL;
ALTER TABLE item_lifecycle_mapping ADD CONSTRAINT fk_il_lifecycle
    FOREIGN KEY (lifecycle_no) REFERENCES lifecycle (lifecycle_no) ON DELETE SET NULL;
ALTER TABLE item_provider_mapping ADD CONSTRAINT fk_ipm_item
    FOREIGN KEY (item_no) REFERENCES item (item_no) ON DELETE SET NULL;
ALTER TABLE item_provider_mapping ADD CONSTRAINT fk_ipm_provider
    FOREIGN KEY (provider_no) REFERENCES provider (provider_no) ON DELETE SET NULL;
ALTER TABLE pay_method ADD CONSTRAINT fk_pm_rental
    FOREIGN KEY (rental_no) REFERENCES rental (rental_no) ON DELETE SET NULL;
ALTER TABLE pay_method_card ADD CONSTRAINT fk_card_pm
    FOREIGN KEY (pay_method_no) REFERENCES pay_method (pay_method_no) ON DELETE SET NULL;
ALTER TABLE pay_method_cash ADD CONSTRAINT fk_cash_pm
    FOREIGN KEY (pay_method_no) REFERENCES pay_method (pay_method_no) ON DELETE SET NULL;
ALTER TABLE pay_method_digital ADD CONSTRAINT fk_digital_pm
    FOREIGN KEY (pay_method_no) REFERENCES pay_method (pay_method_no) ON DELETE SET NULL;
ALTER TABLE provider ADD CONSTRAINT fk_provider_dongli
    FOREIGN KEY (dongli_no) REFERENCES dongli (dongli_no);
ALTER TABLE provider_supplier ADD CONSTRAINT fk_ps_provider
    FOREIGN KEY (provider_no) REFERENCES provider (provider_no) ON DELETE SET NULL;
ALTER TABLE provider_supplier ADD CONSTRAINT fk_ps_supplier
    FOREIGN KEY (supplier_no) REFERENCES supplier (supplier_no) ON DELETE SET NULL;
ALTER TABLE refund ADD CONSTRAINT fk_refund_rdrm
    FOREIGN KEY (reser_detail_rental_mapping_no) REFERENCES reser_detail_rental_mapping (reser_detail_rental_mapping_no) ON DELETE SET NULL;
ALTER TABLE rental ADD CONSTRAINT fk_rental_reservation
    FOREIGN KEY (reser_no) REFERENCES reservation (reser_no);
ALTER TABLE rental ADD CONSTRAINT fk_rental_user
    FOREIGN KEY (user_no) REFERENCES users (user_no) ON DELETE SET NULL;
ALTER TABLE reservation ADD CONSTRAINT fk_res_user
    FOREIGN KEY (user_no) REFERENCES users (user_no) ON DELETE SET NULL;
ALTER TABLE reser_detail ADD CONSTRAINT fk_rd_item
    FOREIGN KEY (item_no) REFERENCES item (item_no);
ALTER TABLE reser_detail ADD CONSTRAINT fk_rd_res
    FOREIGN KEY (reser_no) REFERENCES reservation (reser_no) ON DELETE SET NULL;
ALTER TABLE reser_detail_rental_mapping ADD CONSTRAINT fk_rdrm_out
    FOREIGN KEY (out_no) REFERENCES item_change_out (out_no) ON DELETE SET NULL;
ALTER TABLE reser_detail_rental_mapping ADD CONSTRAINT fk_rdrm_rental
    FOREIGN KEY (rental_no) REFERENCES rental (rental_no) ON DELETE SET NULL;
ALTER TABLE reser_detail_rental_mapping ADD CONSTRAINT fk_rdrm_resdetail
    FOREIGN KEY (reser_detail_no) REFERENCES reser_detail (reser_detail_no) ON DELETE SET NULL;
ALTER TABLE return_item ADD CONSTRAINT fk_return_rdrm
    FOREIGN KEY (reser_detail_rental_mapping_no) REFERENCES reser_detail_rental_mapping (reser_detail_rental_mapping_no) ON DELETE SET NULL;
ALTER TABLE sub_category ADD CONSTRAINT fk_sub_main
    FOREIGN KEY (main_category_no) REFERENCES main_category (main_category_no) ON DELETE SET NULL;
ALTER TABLE sub_keyword_mapping ADD CONSTRAINT fk_skm_keyword
    FOREIGN KEY (sub_keyword_no) REFERENCES sub_keyword (sub_keyword_no) ON DELETE SET NULL;
ALTER TABLE sub_keyword_mapping ADD CONSTRAINT fk_skm_sub
    FOREIGN KEY (sub_category_no) REFERENCES sub_category (sub_category_no) ON DELETE SET NULL;
ALTER TABLE sub_lifecycle_mapping ADD CONSTRAINT fk_slm_lifecycle
    FOREIGN KEY (lifecycle_no) REFERENCES lifecycle (lifecycle_no) ON DELETE SET NULL;
ALTER TABLE sub_lifecycle_mapping ADD CONSTRAINT fk_slm_sub
    FOREIGN KEY (sub_category_no) REFERENCES sub_category (sub_category_no) ON DELETE SET NULL;
