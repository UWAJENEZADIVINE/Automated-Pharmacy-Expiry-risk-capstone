/*
Name: Uwajeneza Divine
Student ID: 20251SEN234
Group: D Friday
Project: Automated Pharmacy Supply Chain and Expiry Risk Monitoring
Script: 01_rank_batches_by_expiry.sql
Business Question: Which batches should each branch monitor first?
*/

SELECT
    p.branch_id,
    p.batch_id,
    b.medicine_id,
    b.expiry_date,
    DENSE_RANK() OVER (
        PARTITION BY p.branch_id
        ORDER BY b.expiry_date ASC
    ) AS expiry_rank
FROM DIVINE_ADMIN.PURCHASES p
JOIN DIVINE_ADMIN.BATCHES b
    ON p.batch_id = b.batch_id
ORDER BY p.branch_id, expiry_rank;