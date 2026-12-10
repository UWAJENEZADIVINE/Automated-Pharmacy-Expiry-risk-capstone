LOAD DATA
INFILE 'data/raw/sales.csv'
APPEND
INTO TABLE STG_SALES
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
TRAILING NULLCOLS
(
 transaction_id CHAR,
 transaction_date CHAR,
 branch_id CHAR,
 medicine_id CHAR,
 batch_id CHAR,
 quantity CHAR,
 unit_selling_price CHAR,
 discount CHAR,
 total_amount CHAR
)