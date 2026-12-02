
/*
Name: Uwajeneza Divine
Student ID: 20251SEN234
Group: D Friday
Project: Automated Pharmacy Supply Chain and Expiry Risk Monitoring
Script: 03_indexes.sql
Purpose: Improve database search and join performance.
*/

-- Medicine category searches
CREATE INDEX idx_medicines_category
ON medicines(category_id);

-- Batch searches
CREATE INDEX idx_batches_medicine
ON batches(medicine_id);

CREATE INDEX idx_batches_supplier
ON batches(supplier_id);

CREATE INDEX idx_batches_expiry
ON batches(expiry_date);

-- Purchase searches
CREATE INDEX idx_purchases_branch
ON purchases(branch_id);

CREATE INDEX idx_purchases_batch
ON purchases(batch_id);

-- Sales searches
CREATE INDEX idx_sales_branch
ON sales(branch_id);

CREATE INDEX idx_sales_batch
ON sales(batch_id);

CREATE INDEX idx_sales_date
ON sales(transaction_date);
