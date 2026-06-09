use database amazon_db;

describe table sales;

select * from sales;

create or replace schema amazon_db.raw;

create table raw_sales as select * from public.sales;

SELECT 
    discounted_price,
    actual_price,
    ROUND(TRY_TO_NUMBER(REGEXP_REPLACE(discounted_price, '[^0-9.]', '')) * 0.011, 2) AS discounted_price,
    ROUND(TRY_TO_NUMBER(REGEXP_REPLACE(actual_price, '[^0-9.]', '')) * 0.011, 2) AS actual_price,
    FROM RAW.RAW_SALES;

create or replace schema curated;



