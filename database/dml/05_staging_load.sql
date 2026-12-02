
/*
Name: Uwajeneza Divine
Student ID: 20251SEN234
Group: D Friday
Project: Automated Pharmacy Supply Chain and Expiry Risk Monitoring
Script: 05_staging_load.sql
Purpose: Create staging tables for seven source CSV files.
*/

CREATE TABLE stg_categories (
    category_id VARCHAR2(100),
    name VARCHAR2(200)
);

CREATE TABLE stg_suppliers (
    supplier_id VARCHAR2(100),
    name VARCHAR2(200),
    city VARCHAR2(150)
);

CREATE TABLE stg_branches (
    branch_id VARCHAR2(100),
    name VARCHAR2(200),
    city VARCHAR2(150),
    area VARCHAR2(150)
);

CREATE TABLE stg_medicines (
    medicine_id VARCHAR2(100),
    name VARCHAR2(200),
    category_id VARCHAR2(100),
    manufacturer VARCHAR2(200),
    dosage_form VARCHAR2(100),
    strength VARCHAR2(100),
    base_price VARCHAR2(100),
    demand_profile VARCHAR2(100)
);

CREATE TABLE stg_batches (
    batch_id VARCHAR2(100),
    medicine_id VARCHAR2(100),
    supplier_id VARCHAR2(100),
    manufacture_date VARCHAR2(100),
    expiry_date VARCHAR2(100),
    initial_quantity VARCHAR2(100),
    purchase_price VARCHAR2(100)
);

CREATE TABLE stg_purchases (
    purchase_id VARCHAR2(100),
    date_text VARCHAR2(100),
    branch_id VARCHAR2(100),
    supplier_id VARCHAR2(100),
    medicine_id VARCHAR2(100),
    batch_id VARCHAR2(100),
    quantity VARCHAR2(100),
    unit_purchase_price VARCHAR2(100),
    total_cost VARCHAR2(100)
);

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
