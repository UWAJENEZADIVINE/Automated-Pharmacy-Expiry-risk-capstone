LOAD DATA
INFILE 'data/raw/medicines.csv'
APPEND
INTO TABLE STG_MEDICINES
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
TRAILING NULLCOLS
(
 medicine_id CHAR,
 name CHAR,
 category_id CHAR,
 manufacturer CHAR,
 dosage_form CHAR,
 strength CHAR,
 base_price CHAR,
 demand_profile CHAR
)