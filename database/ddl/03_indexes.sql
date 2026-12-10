
/*
Name: Uwajeneza Divine
Student ID: 20251SEN234
Group: D Friday
Project: Automated Pharmacy Supply Chain and Expiry Risk Monitoring
Script: 03_indexes.sql
Purpose: Create indexes for pharmacy supply chain query performance.
*/

-- 1. Medicines
CREATE INDEX idx_medicines_category
ON medicines(category_id)
TABLESPACE PHARMACY_IDX_TS;

-- 2. Batch indexes
CREATE INDEX idx_batches_medicine
ON batches(medicine_id)
TABLESPACE PHARMACY_IDX_TS;

CREATE INDEX idx_batches_supplier
ON batches(supplier_id)
TABLESPACE PHARMACY_IDX_TS;

CREATE INDEX idx_batches_expiry
ON batches(expiry_date)
TABLESPACE PHARMACY_IDX_TS;

CREATE INDEX idx_batches_risk
ON batches(expiry_risk_level)
TABLESPACE PHARMACY_IDX_TS;

-- 3. Purchase indexes
CREATE INDEX idx_purchases_branch
ON purchases(branch_id)
TABLESPACE PHARMACY_IDX_TS;

CREATE INDEX idx_purchases_supplier
ON purchases(supplier_id)
TABLESPACE PHARMACY_IDX_TS;

CREATE INDEX idx_purchases_batch
ON purchases(batch_id)
TABLESPACE PHARMACY_IDX_TS;

CREATE INDEX idx_purchases_date
ON purchases(purchase_date)
TABLESPACE PHARMACY_IDX_TS;

-- 4. Sales indexes
CREATE INDEX idx_sales_branch
ON sales(branch_id)
TABLESPACE PHARMACY_IDX_TS;

CREATE INDEX idx_sales_medicine
ON sales(medicine_id)
TABLESPACE PHARMACY_IDX_TS;

CREATE INDEX idx_sales_batch
ON sales(batch_id)
TABLESPACE PHARMACY_IDX_TS;

CREATE INDEX idx_sales_date
ON sales(transaction_date)
TABLESPACE PHARMACY_IDX_TS;

PROMPT Pharmacy supply chain indexes created successfully.
