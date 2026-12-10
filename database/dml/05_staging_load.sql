
/*
Name: Uwajeneza Divine
Student ID: 20251SEN234
Group: D Friday
Project: Automated Pharmacy Supply Chain and Expiry Risk Monitoring
Script: 05_staging_load.sql
Purpose: Create staging tables for seven source CSV files.
*/

-- 1. Categories
CREATE TABLE stg_categories (
    category_id VARCHAR2(100),
    category_name VARCHAR2(200)
);

-- 2. Medicines
CREATE TABLE stg_medicines (
    medicine_id VARCHAR2(100),
    medicine_name VARCHAR2(200),
    category_id VARCHAR2(100),
    manufacturer VARCHAR2(200),
    dosage_form VARCHAR2(100),
    strength VARCHAR2(100),
    base_price VARCHAR2(100),
    demand_profile VARCHAR2(100)
);

-- 3. Suppliers
CREATE TABLE stg_suppliers (
    supplier_id VARCHAR2(100),
    supplier_name VARCHAR2(200),
    city VARCHAR2(100)
);

-- 4. Branches
CREATE TABLE stg_branches (
    branch_id VARCHAR2(100),
    branch_name VARCHAR2(200),
    city VARCHAR2(100),
    area VARCHAR2(100)
);

-- 5. Batches
CREATE TABLE stg_batches (
    batch_id VARCHAR2(100),
    medicine_id VARCHAR2(100),
    supplier_id VARCHAR2(100),
    manufacture_date VARCHAR2(100),
    expiry_date VARCHAR2(100),
    initial_quantity VARCHAR2(100),
    purchase_price VARCHAR2(100)
);

-- 6. Purchases
CREATE TABLE stg_purchases (
    purchase_id VARCHAR2(100),
    purchase_date VARCHAR2(100),
    branch_id VARCHAR2(100),
    supplier_id VARCHAR2(100),
    medicine_id VARCHAR2(100),
    batch_id VARCHAR2(100),
    quantity VARCHAR2(100),
    unit_purchase_price VARCHAR2(100),
    total_cost VARCHAR2(100)
);

-- 7. Sales
CREATE TABLE stg_sales (
    transaction_id VARCHAR2(100),
    transaction_date VARCHAR2(100),
    branch_id VARCHAR2(100),
    medicine_id VARCHAR2(100),
    batch_id VARCHAR2(100),
    quantity VARCHAR2(100),
    unit_selling_price VARCHAR2(100),
    discount VARCHAR2(100),
    total_amount VARCHAR2(100)
);
