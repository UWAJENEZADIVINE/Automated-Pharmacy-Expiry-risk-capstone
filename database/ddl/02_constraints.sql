
/*
Name: Uwajeneza Divine
Student ID: 20251SEN234
Group: D Friday
Project: Automated Pharmacy Supply Chain and Expiry Risk Monitoring
Script: 02_constraints.sql
Purpose: Verify primary keys, foreign keys and check constraints.
*/

-- 1. Display all constraints on the seven tables
SELECT
    table_name,
    constraint_name,
    constraint_type,
    status
FROM user_constraints
WHERE table_name IN (
    'CATEGORIES',
    'MEDICINES',
    'SUPPLIERS',
    'BRANCHES',
    'BATCHES',
    'PURCHASES',
    'SALES'
)
ORDER BY table_name, constraint_type, constraint_name;

-- 2. Verify that no constraints are disabled
SELECT
    table_name,
    constraint_name,
    status
FROM user_constraints
WHERE table_name IN (
    'CATEGORIES',
    'MEDICINES',
    'SUPPLIERS',
    'BRANCHES',
    'BATCHES',
    'PURCHASES',
    'SALES'
)
AND status <> 'ENABLED';

-- 3. Count constraints by type
SELECT
    constraint_type,
    COUNT(*) AS total_constraints
FROM user_constraints
WHERE table_name IN (
    'CATEGORIES',
    'MEDICINES',
    'SUPPLIERS',
    'BRANCHES',
    'BATCHES',
    'PURCHASES',
    'SALES'
)
GROUP BY constraint_type
ORDER BY constraint_type;
