
/*
Name: Uwajeneza Divine
Student ID: 20251SEN234
Group: D Friday
Script: 10_validation.sql
Purpose: Validate tables, records, constraints and views.
*/

-- 1. Check table record counts
SELECT 'CATEGORIES' AS table_name, COUNT(*) AS total
FROM categories
UNION ALL
SELECT 'SUPPLIERS', COUNT(*) FROM suppliers
UNION ALL
SELECT 'BRANCHES', COUNT(*) FROM branches
UNION ALL
SELECT 'MEDICINES', COUNT(*) FROM medicines
UNION ALL
SELECT 'BATCHES', COUNT(*) FROM batches
UNION ALL
SELECT 'PURCHASES', COUNT(*) FROM purchases
UNION ALL
SELECT 'SALES', COUNT(*) FROM sales;

-- 2. Check constraints
SELECT table_name, constraint_name,
       constraint_type, status, validated
FROM user_constraints
WHERE table_name IN (
    'CATEGORIES', 'SUPPLIERS', 'BRANCHES',
    'MEDICINES', 'BATCHES', 'PURCHASES', 'SALES'
)
ORDER BY table_name;

-- 3. Check indexes
SELECT table_name, index_name, status
FROM user_indexes
ORDER BY table_name;

-- 4. Check views
SELECT view_name
FROM user_views
ORDER BY view_name;

-- 5. Check medicine and batch relationships
SELECT b.batch_id, m.name AS medicine_name,
       b.expiry_date
FROM batches b
JOIN medicines m
ON b.medicine_id = m.medicine_id
FETCH FIRST 20 ROWS ONLY;

-- 6. Check sales totals by branch
SELECT branch_id,
       COUNT(*) AS transactions,
       SUM(quantity) AS units_sold,
       SUM(total_amount) AS sales_amount
FROM sales
GROUP BY branch_id;
