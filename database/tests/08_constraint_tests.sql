
/*
Name: Uwajeneza Divine
Student ID: 20251SEN234
Group: D Friday
Script: 08_constraint_tests.sql
Purpose: Test primary key, NOT NULL and foreign key constraints.
*/

-- TEST 1: Duplicate primary key
-- Expected: ORA-00001
INSERT INTO categories (category_id, name)
VALUES ('CAT001', 'Duplicate Category');

-- TEST 2: NOT NULL constraint
-- Expected: ORA-01400
INSERT INTO categories (category_id, name)
VALUES ('CAT_TEST', NULL);

-- TEST 3: Invalid foreign key
-- Expected: ORA-02291
INSERT INTO medicines (
    medicine_id, name, category_id, manufacturer,
    dosage_form, strength, base_price, demand_profile
)
VALUES (
    'MED_TEST', 'Test Medicine', 'INVALID_CAT',
    'Test Manufacturer', 'Tablet', '500mg', 20, 'HIGH'
);

-- TEST 4: Invalid check constraint
-- Expected: ORA-02290
INSERT INTO medicines (
    medicine_id, name, category_id, manufacturer,
    dosage_form, strength, base_price, demand_profile
)
VALUES (
    'MED_TEST2', 'Test Medicine', 'CAT001',
    'Test Manufacturer', 'Tablet', '500mg', -20, 'HIGH'
);
