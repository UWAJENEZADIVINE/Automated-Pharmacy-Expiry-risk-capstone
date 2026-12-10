LOAD DATA
INFILE 'data/raw/purchases.csv'
APPEND
INTO TABLE STG_PURCHASES
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
TRAILING NULLCOLS
(
 purchase_id CHAR,
 date_text CHAR,
 branch_id CHAR,
 supplier_id CHAR,
 medicine_id CHAR,
 batch_id CHAR,
 quantity CHAR,
 unit_purchase_price CHAR,
 total_cost CHAR
)