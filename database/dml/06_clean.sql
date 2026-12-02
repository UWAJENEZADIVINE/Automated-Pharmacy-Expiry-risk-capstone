
/*
Name: Uwajeneza Divine
Student ID: 20251SEN234
Group: D Friday
Project: Automated Pharmacy Supply Chain and Expiry Risk Monitoring
Script: 06_clean.sql
Purpose: Trim whitespace and prepare imported staging data.
*/

UPDATE stg_categories
SET category_id = TRIM(category_id),
    name = TRIM(name);

UPDATE stg_suppliers
SET supplier_id = TRIM(supplier_id),
    name = TRIM(name),
    city = TRIM(city);

UPDATE stg_branches
SET branch_id = TRIM(branch_id),
    name = TRIM(name),
    city = TRIM(city),
    area = TRIM(area);

UPDATE stg_medicines
SET medicine_id = TRIM(medicine_id),
    name = TRIM(name),
    category_id = TRIM(category_id),
    manufacturer = TRIM(manufacturer),
    dosage_form = TRIM(dosage_form),
    strength = TRIM(strength),
    base_price = TRIM(base_price),
    demand_profile = TRIM(demand_profile);

UPDATE stg_batches
SET batch_id = TRIM(batch_id),
    medicine_id = TRIM(medicine_id),
    supplier_id = TRIM(supplier_id),
    manufacture_date = TRIM(manufacture_date),
    expiry_date = TRIM(expiry_date),
    initial_quantity = TRIM(initial_quantity),
    purchase_price = TRIM(purchase_price);

UPDATE stg_purchases
SET purchase_id = TRIM(purchase_id),
    date_text = TRIM(date_text),
    branch_id = TRIM(branch_id),
    supplier_id = TRIM(supplier_id),
    medicine_id = TRIM(medicine_id),
    batch_id = TRIM(batch_id),
    quantity = TRIM(quantity),
    unit_purchase_price = TRIM(unit_purchase_price),
    total_cost = TRIM(total_cost);

UPDATE stg_sales
SET transaction_id = TRIM(transaction_id),
    transaction_date = TRIM(transaction_date),
    branch_id = TRIM(branch_id),
    medicine_id = TRIM(medicine_id),
    batch_id = TRIM(batch_id),
    quantity = TRIM(quantity),
    unit_selling_price = TRIM(unit_selling_price),
    discount = TRIM(discount),
    total_amount = TRIM(total_amount);

COMMIT;

-- Check staging record counts
SELECT 'CATEGORIES' AS source_name, COUNT(*) AS total_records
FROM stg_categories
UNION ALL
SELECT 'SUPPLIERS', COUNT(*) FROM stg_suppliers
UNION ALL
SELECT 'BRANCHES', COUNT(*) FROM stg_branches
UNION ALL
SELECT 'MEDICINES', COUNT(*) FROM stg_medicines
UNION ALL
SELECT 'BATCHES', COUNT(*) FROM stg_batches
UNION ALL
SELECT 'PURCHASES', COUNT(*) FROM stg_purchases
UNION ALL
SELECT 'SALES', COUNT(*) FROM stg_sales;
