
/*
Name: Uwajeneza Divine
Student ID: 20251SEN234
Group: D Friday
Project: Automated Pharmacy Supply Chain and Expiry Risk Monitoring
Script: 06_clean.sql
Purpose: Clean whitespace in all seven staging tables.
*/

SET SERVEROUTPUT ON

-- 1. Clean categories
UPDATE DIVINE_ADMIN.STG_CATEGORIES
SET category_id = TRIM(category_id),
    name = TRIM(name);

-- 2. Clean medicines
UPDATE DIVINE_ADMIN.STG_MEDICINES
SET medicine_id = TRIM(medicine_id),
    name = TRIM(name),
    category_id = TRIM(category_id),
    manufacturer = TRIM(manufacturer),
    dosage_form = TRIM(dosage_form),
    strength = TRIM(strength),
    base_price = TRIM(base_price),
    demand_profile = TRIM(demand_profile);

-- 3. Clean suppliers
UPDATE DIVINE_ADMIN.STG_SUPPLIERS
SET supplier_id = TRIM(supplier_id),
    name = TRIM(name),
    city = TRIM(city);

-- 4. Clean branches
UPDATE DIVINE_ADMIN.STG_BRANCHES
SET branch_id = TRIM(branch_id),
    name = TRIM(name),
    city = TRIM(city),
    area = TRIM(area);

-- 5. Clean batches
UPDATE DIVINE_ADMIN.STG_BATCHES
SET batch_id = TRIM(batch_id),
    medicine_id = TRIM(medicine_id),
    supplier_id = TRIM(supplier_id),
    manufacture_date = TRIM(manufacture_date),
    expiry_date = TRIM(expiry_date),
    initial_quantity = TRIM(initial_quantity),
    purchase_price = TRIM(purchase_price);

-- 6. Clean purchases
UPDATE DIVINE_ADMIN.STG_PURCHASES
SET purchase_id = TRIM(purchase_id),
    date_text = TRIM(date_text),
    branch_id = TRIM(branch_id),
    supplier_id = TRIM(supplier_id),
    medicine_id = TRIM(medicine_id),
    batch_id = TRIM(batch_id),
    quantity = TRIM(quantity),
    unit_purchase_price = TRIM(unit_purchase_price),
    total_cost = TRIM(total_cost);

-- 7. Clean sales
UPDATE DIVINE_ADMIN.STG_SALES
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

PROMPT Staging data whitespace cleaning completed.
