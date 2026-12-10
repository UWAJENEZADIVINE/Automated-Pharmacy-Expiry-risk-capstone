
/*
Name: Uwajeneza Divine
Student ID: 20251SEN234
Group: D Friday
Project: Automated Pharmacy Supply Chain and Expiry Risk Monitoring
Script: 01_create_tables.sql
Purpose: Create seven normalized pharmacy supply chain tables.
*/

SET SQLBLANKLINES ON
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK

-- 1. CATEGORIES
CREATE TABLE categories (
    category_id VARCHAR2(30),
    category_name VARCHAR2(100) NOT NULL,
    CONSTRAINT pk_categories PRIMARY KEY (category_id)
) TABLESPACE PHARMACY_DATA_TS;

-- 2. SUPPLIERS
CREATE TABLE suppliers (
    supplier_id VARCHAR2(30),
    supplier_name VARCHAR2(120) NOT NULL,
    city VARCHAR2(100),
    CONSTRAINT pk_suppliers PRIMARY KEY (supplier_id)
) TABLESPACE PHARMACY_DATA_TS;

-- 3. BRANCHES
CREATE TABLE branches (
    branch_id VARCHAR2(30),
    branch_name VARCHAR2(120) NOT NULL,
    city VARCHAR2(100),
    area VARCHAR2(100),
    CONSTRAINT pk_branches PRIMARY KEY (branch_id)
) TABLESPACE PHARMACY_DATA_TS;

-- 4. MEDICINES
CREATE TABLE medicines (
    medicine_id VARCHAR2(30),
    medicine_name VARCHAR2(200) NOT NULL,
    category_id VARCHAR2(30) NOT NULL,
    manufacturer VARCHAR2(200),
    dosage_form VARCHAR2(100),
    strength VARCHAR2(100),
    base_price NUMBER(12,2) NOT NULL,
    demand_profile VARCHAR2(100),
    CONSTRAINT pk_medicines PRIMARY KEY (medicine_id),
    CONSTRAINT fk_medicines_category
        FOREIGN KEY (category_id)
        REFERENCES categories(category_id),
    CONSTRAINT ck_medicines_price CHECK (base_price > 0)
) TABLESPACE PHARMACY_DATA_TS;

-- 5. BATCHES
CREATE TABLE batches (
    batch_id VARCHAR2(30),
    medicine_id VARCHAR2(30) NOT NULL,
    supplier_id VARCHAR2(30) NOT NULL,
    manufacture_date DATE NOT NULL,
    expiry_date DATE NOT NULL,
    initial_quantity NUMBER(10) NOT NULL,
    purchase_price NUMBER(12,2) NOT NULL,
    expiry_risk_level VARCHAR2(20) DEFAULT 'SAFE' NOT NULL,
    CONSTRAINT pk_batches PRIMARY KEY (batch_id),
    CONSTRAINT fk_batches_medicine
        FOREIGN KEY (medicine_id)
        REFERENCES medicines(medicine_id),
    CONSTRAINT fk_batches_supplier
        FOREIGN KEY (supplier_id)
        REFERENCES suppliers(supplier_id),
    CONSTRAINT ck_batches_dates
        CHECK (expiry_date > manufacture_date),
    CONSTRAINT ck_batches_quantity
        CHECK (initial_quantity > 0),
    CONSTRAINT ck_batches_price
        CHECK (purchase_price >= 0),
    CONSTRAINT ck_batches_expiry_risk
        CHECK (expiry_risk_level IN
        ('SAFE', 'NEAR_EXPIRY', 'CRITICAL', 'EXPIRED'))
) TABLESPACE PHARMACY_DATA_TS;

-- 6. PURCHASES
CREATE TABLE purchases (
    purchase_id VARCHAR2(30),
    purchase_date DATE NOT NULL,
    branch_id VARCHAR2(30) NOT NULL,
    supplier_id VARCHAR2(30) NOT NULL,
    medicine_id VARCHAR2(30) NOT NULL,
    batch_id VARCHAR2(30) NOT NULL,
    quantity NUMBER(10) NOT NULL,
    unit_purchase_price NUMBER(12,2) NOT NULL,
    total_cost NUMBER(14,2) NOT NULL,
    CONSTRAINT pk_purchases PRIMARY KEY (purchase_id),
    CONSTRAINT fk_purchases_branch
        FOREIGN KEY (branch_id)
        REFERENCES branches(branch_id),
    CONSTRAINT fk_purchases_supplier
        FOREIGN KEY (supplier_id)
        REFERENCES suppliers(supplier_id),
    CONSTRAINT fk_purchases_medicine
        FOREIGN KEY (medicine_id)
        REFERENCES medicines(medicine_id),
    CONSTRAINT fk_purchases_batch
        FOREIGN KEY (batch_id)
        REFERENCES batches(batch_id),
    CONSTRAINT ck_purchases_quantity CHECK (quantity > 0),
    CONSTRAINT ck_purchases_unit_price CHECK (unit_purchase_price >= 0),
    CONSTRAINT ck_purchases_total CHECK (total_cost >= 0)
) TABLESPACE PHARMACY_DATA_TS;

-- 7. SALES
CREATE TABLE sales (
    transaction_id VARCHAR2(30),
    transaction_date DATE NOT NULL,
    branch_id VARCHAR2(30) NOT NULL,
    medicine_id VARCHAR2(30) NOT NULL,
    batch_id VARCHAR2(30) NOT NULL,
    quantity NUMBER(10) NOT NULL,
    unit_selling_price NUMBER(12,2) NOT NULL,
    discount NUMBER(12,2) DEFAULT 0 NOT NULL,
    total_amount NUMBER(14,2) NOT NULL,
    CONSTRAINT pk_sales PRIMARY KEY (transaction_id),
    CONSTRAINT fk_sales_branch
        FOREIGN KEY (branch_id)
        REFERENCES branches(branch_id),
    CONSTRAINT fk_sales_medicine
        FOREIGN KEY (medicine_id)
        REFERENCES medicines(medicine_id),
    CONSTRAINT fk_sales_batch
        FOREIGN KEY (batch_id)
        REFERENCES batches(batch_id),
    CONSTRAINT ck_sales_quantity CHECK (quantity > 0),
    CONSTRAINT ck_sales_price CHECK (unit_selling_price >= 0),
    CONSTRAINT ck_sales_discount CHECK (discount >= 0),
    CONSTRAINT ck_sales_total CHECK (total_amount >= 0)
) TABLESPACE PHARMACY_DATA_TS;

PROMPT Seven pharmacy supply chain tables created successfully.
