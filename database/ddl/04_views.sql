
/*
Name: Uwajeneza Divine
Student ID: 20251SEN234
Group: D Friday
Project: Automated Pharmacy Supply Chain and Expiry Risk Monitoring
Script: 04_views.sql
Purpose: Create pharmacy reporting views.
*/

-- View 1: Medicine category report
CREATE OR REPLACE VIEW vw_medicine_categories AS
SELECT
    m.medicine_id,
    m.name AS medicine_name,
    c.name AS category_name,
    m.manufacturer,
    m.dosage_form,
    m.strength
FROM medicines m
JOIN categories c
ON m.category_id = c.category_id;

-- View 2: Sales summary by branch
CREATE OR REPLACE VIEW vw_sales_summary AS
SELECT
    branch_id,
    COUNT(*) AS transaction_count,
    SUM(quantity) AS total_quantity,
    SUM(total_amount) AS total_sales
FROM sales
GROUP BY branch_id;

-- View 3: Read-only medicine report
CREATE OR REPLACE VIEW vw_medicine_readonly AS
SELECT
    medicine_id,
    name,
    manufacturer,
    dosage_form,
    strength
FROM medicines
WITH READ ONLY;
