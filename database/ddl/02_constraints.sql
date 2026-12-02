
/*
Name: Uwajeneza Divine
Student ID: 20251SEN234
Group: D Friday
Project: Automated Pharmacy Supply Chain and Expiry Risk Monitoring
Script: 02_constraints.sql
Purpose: Verify database constraints.
*/

-- Check primary keys, foreign keys and other constraints
SELECT table_name,
       constraint_name,
       constraint_type,
       status,
       validated
FROM user_constraints
WHERE table_name IN (
    'CATEGORIES',
    'SUPPLIERS',
    'BRANCHES',
    'MEDICINES',
    'BATCHES',
    'PURCHASES',
    'SALES'
)
ORDER BY table_name, constraint_type;

-- Check constrained columns
SELECT table_name,
       constraint_name,
       column_name,
       position
FROM user_cons_columns
WHERE table_name IN (
    'CATEGORIES',
    'SUPPLIERS',
    'BRANCHES',
    'MEDICINES',
    'BATCHES',
    'PURCHASES',
    'SALES'
)
ORDER BY table_name, constraint_name, position;
