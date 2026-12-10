
/*
Name: Uwajeneza Divine
Student ID: 20251SEN234
Group: D Friday
Project: Automated Pharmacy Supply Chain and Expiry Risk Monitoring
Script: 04_views.sql
Purpose: Create views for pharmacy inventory and supply chain monitoring.
*/

-- 1. Complete inventory information
CREATE OR REPLACE VIEW vw_pharmacy_inventory AS
SELECT
    b.batch_id,
    m.medicine_name,
    c.category_name,
    s.supplier_name,
    br.branch_name,
    b.manufacture_date,
    b.expiry_date,
    b.initial_quantity,
    b.expiry_risk_level
FROM batches b
JOIN medicines m ON b.medicine_id = m.medicine_id
JOIN categories c ON m.category_id = c.category_id
JOIN suppliers s ON b.supplier_id = s.supplier_id
JOIN purchases p ON b.batch_id = p.batch_id
JOIN branches br ON p.branch_id = br.branch_id;

-- 2. Near-expiry and expired batches
CREATE OR REPLACE VIEW vw_expiry_risk AS
SELECT
    b.batch_id,
    m.medicine_name,
    b.expiry_date,
    b.expiry_risk_level,
    b.initial_quantity,
    b.expiry_date - TRUNC(SYSDATE) AS days_to_expiry
FROM batches b
JOIN medicines m ON b.medicine_id = m.medicine_id
WHERE b.expiry_date <= TRUNC(SYSDATE) + 90;

-- 3. Purchase history
CREATE OR REPLACE VIEW vw_purchase_history AS
SELECT
    p.purchase_id,
    p.purchase_date,
    br.branch_name,
    s.supplier_name,
    m.medicine_name,
    p.quantity,
    p.unit_purchase_price,
    p.total_cost
FROM purchases p
JOIN branches br ON p.branch_id = br.branch_id
JOIN suppliers s ON p.supplier_id = s.supplier_id
JOIN medicines m ON p.medicine_id = m.medicine_id;

-- 4. Sales history
CREATE OR REPLACE VIEW vw_sales_history AS
SELECT
    sa.transaction_id,
    sa.transaction_date,
    br.branch_name,
    m.medicine_name,
    sa.batch_id,
    sa.quantity,
    sa.unit_selling_price,
    sa.discount,
    sa.total_amount
FROM sales sa
JOIN branches br ON sa.branch_id = br.branch_id
JOIN medicines m ON sa.medicine_id = m.medicine_id;

PROMPT Pharmacy monitoring views created successfully.
