
/*
Name: Uwajeneza Divine
Student ID: 20251SEN234
Group: D Friday
Script: 09_cascade_tests.sql
Purpose: Examine foreign-key deletion behavior.
*/

-- Check foreign-key delete rules
SELECT
    table_name,
    constraint_name,
    r_constraint_name,
    delete_rule,
    status
FROM user_constraints
WHERE constraint_type = 'R'
AND table_name IN (
    'MEDICINES', 'BATCHES',
    'PURCHASES', 'SALES'
)
ORDER BY table_name;

-- Check whether supplier relationships use SET NULL
SELECT constraint_name, table_name, delete_rule
FROM user_constraints
WHERE constraint_type = 'R'
AND delete_rule = 'SET NULL';

-- Check whether any relationships use CASCADE
SELECT constraint_name, table_name, delete_rule
FROM user_constraints
WHERE constraint_type = 'R'
AND delete_rule = 'CASCADE';
