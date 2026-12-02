
/*
Name: Uwajeneza Divine
Student ID: 20251SEN234
Group: D Friday
Project: Automated Pharmacy Supply Chain and Expiry Risk Monitoring
Script: 07_load_tables.sql
Purpose: Load cleaned staging data into normalized tables.
*/

SET DEFINE OFF

-- 1. Load categories
INSERT INTO categories (category_id, name)
SELECT TRIM(category_id), TRIM(name)
FROM stg_categories;

-- 2. Load suppliers
INSERT INTO suppliers (supplier_id, name, city)
SELECT TRIM(supplier_id), TRIM(name), TRIM(city)
FROM stg_suppliers;

-- 3. Load branches
INSERT INTO branches (branch_id, name, city, area)
SELECT TRIM(branch_id), TRIM(name), TRIM(city), TRIM(area)
FROM stg_branches;

-- 4. Load medicines
INSERT INTO medicines (
    medicine_id, name, category_id, manufacturer,
    dosage_form, strength, base_price, demand_profile
)
SELECT
    TRIM(medicine_id),
    TRIM(name),
    TRIM(category_id),
    TRIM(manufacturer),
    TRIM(dosage_form),
    TRIM(strength),
    TO_NUMBER(TRIM(base_price)),
    TRIM(demand_profile)
FROM stg_medicines;

-- 5. Load batches
INSERT INTO batches (
    batch_id, medicine_id, supplier_id,
    manufacture_date, expiry_date,
    initial_quantity, purchase_price
)
SELECT
    TRIM(batch_id),
    TRIM(medicine_id),
    TRIM(supplier_id),
    TO_DATE(TRIM(manufacture_date), 'MM/DD/YYYY'),
    TO_DATE(TRIM(expiry_date), 'MM/DD/YYYY'),
    TO_NUMBER(TRIM(initial_quantity)),
    TO_NUMBER(TRIM(purchase_price))
FROM stg_batches;

-- 6. Load purchases
INSERT INTO purchases (
    purchase_id, purchase_date, branch_id,
    supplier_id, medicine_id, batch_id,
    quantity, unit_purchase_price, total_cost
)
SELECT
    TRIM(purchase_id),
    TO_DATE(TRIM(date_text), 'YYYY-MM-DD'),
    TRIM(branch_id),
    TRIM(supplier_id),
    TRIM(medicine_id),
    TRIM(batch_id),
    TO_NUMBER(TRIM(quantity)),
    TO_NUMBER(TRIM(unit_purchase_price)),
    TO_NUMBER(TRIM(total_cost))
FROM stg_purchases;

-- 7. Load sales
INSERT INTO sales (
    transaction_id, transaction_date, branch_id,
    medicine_id, batch_id, quantity,
    unit_selling_price, discount, total_amount
)
SELECT
    TRIM(transaction_id),
    TO_DATE(TRIM(transaction_date), 'YYYY-MM-DD'),
    TRIM(branch_id),
    TRIM(medicine_id),
    TRIM(batch_id),
    TO_NUMBER(TRIM(quantity)),
    TO_NUMBER(TRIM(unit_selling_price)),
    TO_NUMBER(TRIM(discount)),
    TO_NUMBER(TRIM(total_amount))
FROM stg_sales;

COMMIT;


