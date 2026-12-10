LOAD DATA
INFILE 'data/raw/batches.csv'
APPEND
INTO TABLE STG_BATCHES
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
TRAILING NULLCOLS
(
 batch_id CHAR,
 medicine_id CHAR,
 supplier_id CHAR,
 manufacture_date CHAR,
 expiry_date CHAR,
 initial_quantity CHAR,
 purchase_price CHAR
)