-- 대여에 일조: 테이블 정의 (Oracle)
-- 원본 덤프에서 추출. 저장소 파라미터(STORAGE, TABLESPACE 등)는 제거함.
-- Oracle 21c 실행 확인 (2026-12-23)

CREATE TABLE detail_category (
    detail_category_no VARCHAR2(20),
    sub_category_no VARCHAR2(20),
    detail_category_name VARCHAR2(20),
    PRIMARY KEY (detail_category_no)
);

CREATE TABLE dongli (
    dongli_no VARCHAR2(20),
    dongli_name VARCHAR2(30),
    gugun_no VARCHAR2(20),
    PRIMARY KEY (dongli_no)
);

CREATE TABLE extension (
    extension_no VARCHAR2(20),
    extension_date DATE,
    last_return_date DATE,
    new_return_date DATE,
    extension_count NUMBER(10, 0),
    add_pay NUMBER(10, 0),
    reser_detail_rental_mapping_no VARCHAR2(20),
    PRIMARY KEY (extension_no)
);

CREATE TABLE gugun (
    gugun_no VARCHAR2(20),
    gugun_name VARCHAR2(30),
    sido_no VARCHAR2(20),
    PRIMARY KEY (gugun_no)
);

CREATE TABLE item (
    item_no VARCHAR2(20),
    item_name VARCHAR2(40),
    item_quantity NUMBER(10, 0),
    standard_fee NUMBER(10, 0),
    extention_fee NUMBER(10, 0),
    detail_category_no VARCHAR2(20),
    max_extension NUMBER(10, 0),
    standard_use_term NUMBER(10, 0),
    PRIMARY KEY (item_no)
);

CREATE TABLE item_change (
    item_change_no VARCHAR2(20),
    item_no VARCHAR2(20),
    PRIMARY KEY (item_change_no)
);

CREATE TABLE item_change_delete (
    delete_no VARCHAR2(20),
    delete_date DATE,
    item_change_no VARCHAR2(20),
    PRIMARY KEY (delete_no)
);

CREATE TABLE item_change_fix (
    fix_no VARCHAR2(20),
    fix_date DATE,
    item_change_no VARCHAR2(20),
    PRIMARY KEY (fix_no)
);

CREATE TABLE item_change_get (
    get_no VARCHAR2(20),
    get_date DATE,
    item_change_no VARCHAR2(20),
    PRIMARY KEY (get_no)
);

CREATE TABLE item_change_lost (
    lost_no VARCHAR2(20),
    lost_date DATE,
    item_change_no VARCHAR2(20),
    PRIMARY KEY (lost_no)
);

CREATE TABLE item_change_out (
    out_no VARCHAR2(20),
    out_date DATE,
    item_change_no VARCHAR2(20),
    PRIMARY KEY (out_no)
);

CREATE TABLE item_img (
    img_no VARCHAR2(20),
    img_url VARCHAR2(200),
    img_reg DATE,
    item_no VARCHAR2(20),
    PRIMARY KEY (img_no)
);

CREATE TABLE item_keyword (
    item_keyword_no VARCHAR2(20),
    item_keyword_name VARCHAR2(50),
    PRIMARY KEY (item_keyword_no)
);

CREATE TABLE item_keyword_mapping (
    item_keyword_mapping_no VARCHAR2(20),
    item_no VARCHAR2(20),
    item_keyword_no VARCHAR2(20),
    PRIMARY KEY (item_keyword_mapping_no)
);

CREATE TABLE item_lifecycle_mapping (
    item_lifecycle_mapping_no VARCHAR2(20),
    lifecycle_no VARCHAR2(20),
    item_no VARCHAR2(20),
    PRIMARY KEY (item_lifecycle_mapping_no)
);

CREATE TABLE item_provider_mapping (
    item_provider_mapping_no VARCHAR2(20),
    reg_date_item DATE,
    provider_item_quantity NUMBER(10, 0),
    item_no VARCHAR2(20),
    provider_no VARCHAR2(20),
    PRIMARY KEY (item_provider_mapping_no)
);

CREATE TABLE lifecycle (
    lifecycle_no VARCHAR2(20),
    min_year NUMBER(10, 0),
    min_month NUMBER(10, 0),
    max_year NUMBER(10, 0),
    max_month NUMBER(10, 0),
    lifecycle_name VARCHAR2(20),
    PRIMARY KEY (lifecycle_no)
);

CREATE TABLE main_category (
    main_category_no VARCHAR2(20),
    main_category_name VARCHAR2(20),
    PRIMARY KEY (main_category_no)
);

CREATE TABLE pay_method (
    pay_method_no VARCHAR2(20),
    pay_method_name VARCHAR2(20),
    rental_no VARCHAR2(20),
    PRIMARY KEY (pay_method_no)
);

CREATE TABLE pay_method_card (
    card_no VARCHAR2(20),
    price_card NUMBER(10, 0),
    date_card DATE,
    cvc NUMBER(10, 0),
    pay_method_no VARCHAR2(20),
    PRIMARY KEY (card_no)
);

CREATE TABLE pay_method_cash (
    cash_no VARCHAR2(20),
    price_cash NUMBER(10, 0),
    date_cash DATE,
    pay_method_no VARCHAR2(20),
    PRIMARY KEY (cash_no)
);

CREATE TABLE pay_method_digital (
    digital_no VARCHAR2(20),
    platform_name VARCHAR2(20),
    price_digital NUMBER(10, 0),
    date_digital DATE,
    pay_method_no VARCHAR2(20),
    PRIMARY KEY (digital_no)
);

CREATE TABLE provider (
    provider_no VARCHAR2(20),
    provider_name VARCHAR2(50),
    manager VARCHAR2(30),
    provider_tel VARCHAR2(20),
    parking CHAR(1),
    elevator CHAR(1),
    rest_date VARCHAR2(30),
    use_time VARCHAR2(30),
    use_weekday VARCHAR2(30),
    dongli_no VARCHAR2(20),
    detail_adr_provider VARCHAR2(100),
    PRIMARY KEY (provider_no)
);

CREATE TABLE provider_supplier (
    provider_supplier_no VARCHAR2(20),
    provider_no VARCHAR2(20),
    supplier_no VARCHAR2(20),
    PRIMARY KEY (provider_supplier_no)
);

CREATE TABLE refund (
    refund_no VARCHAR2(20),
    refund_pay NUMBER(10, 0),
    refund_date DATE,
    reser_detail_rental_mapping_no VARCHAR2(20),
    PRIMARY KEY (refund_no)
);

CREATE TABLE rental (
    rental_no VARCHAR2(20),
    pay_method VARCHAR2(20),
    fullpay NUMBER(10, 0),
    full_rental_quantity NUMBER(10, 0),
    user_no VARCHAR2(20),
    reser_no VARCHAR2(20),
    PRIMARY KEY (rental_no)
);

CREATE TABLE reservation (
    reser_no VARCHAR2(20),
    reser_date DATE,
    user_no VARCHAR2(20),
    reser_quantity NUMBER(10, 0),
    PRIMARY KEY (reser_no)
);

CREATE TABLE reser_detail (
    reser_detail_no VARCHAR2(20),
    item_no VARCHAR2(20),
    return_due_date DATE,
    take_date DATE,
    item_pay NUMBER(10, 0),
    reser_hope_date DATE,
    reser_no VARCHAR2(20),
    reser_reason VARCHAR2(50),
    PRIMARY KEY (reser_detail_no)
);

CREATE TABLE reser_detail_rental_mapping (
    reser_detail_rental_mapping_no VARCHAR2(20),
    rental_no VARCHAR2(20),
    reser_detail_no VARCHAR2(20),
    rental_date DATE,
    out_no VARCHAR2(20),
    PRIMARY KEY (reser_detail_rental_mapping_no)
);

CREATE TABLE return_item (
    return_no VARCHAR2(20),
    return_check_result VARCHAR2(20),
    return_date DATE,
    reser_detail_rental_mapping_no VARCHAR2(20),
    PRIMARY KEY (return_no)
);

CREATE TABLE sido (
    sido_no VARCHAR2(20),
    sido_name VARCHAR2(30),
    PRIMARY KEY (sido_no)
);

CREATE TABLE sub_category (
    sub_category_no VARCHAR2(20),
    main_category_no VARCHAR2(20),
    sub_category_name VARCHAR2(20),
    PRIMARY KEY (sub_category_no)
);

CREATE TABLE sub_keyword (
    sub_keyword_no VARCHAR2(20),
    sub_keyword_name VARCHAR2(50),
    PRIMARY KEY (sub_keyword_no)
);

CREATE TABLE sub_keyword_mapping (
    sub_keyword_mapping_no VARCHAR2(20),
    sub_category_no VARCHAR2(20),
    sub_keyword_no VARCHAR2(20),
    PRIMARY KEY (sub_keyword_mapping_no)
);

CREATE TABLE sub_lifecycle_mapping (
    sub_lifecycle_mapping_no VARCHAR2(20),
    sub_category_no VARCHAR2(20),
    lifecycle_no VARCHAR2(20),
    PRIMARY KEY (sub_lifecycle_mapping_no)
);

CREATE TABLE supplier (
    supplier_no VARCHAR2(10),
    supplier_name VARCHAR2(50),
    supplier_url VARCHAR2(1000),
    supplier_tel VARCHAR2(20),
    supplier_manager_name VARCHAR2(20),
    supplier_email VARCHAR2(100),
    operating_days VARCHAR2(30),
    operating_hours VARCHAR2(30),
    PRIMARY KEY (supplier_no)
);

CREATE TABLE users (
    user_no VARCHAR2(20),
    user_name VARCHAR2(20),
    user_birth DATE,
    user_sex VARCHAR2(20),
    user_tel VARCHAR2(20),
    user_email VARCHAR2(50),
    lastchild_birth DATE,
    dongli_no VARCHAR2(20),
    detail_adr VARCHAR2(50),
    interested_keyword VARCHAR2(20),
    signup_datetime DATE,
    PRIMARY KEY (user_no)
);
