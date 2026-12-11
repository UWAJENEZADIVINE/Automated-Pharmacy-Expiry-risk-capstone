/*
Name: Uwajeneza Divine
Student ID: 20251SEN234
Group: D Friday
Project: Automated Pharmacy Supply Chain and Expiry Risk Monitoring
Script: 04_next_batch_expiry.sql
Business Question: When is the next batch of the same medicine expected to expire?
*/

SELECT
    p.branch_id,
    p.medicine_id,
    p.batch_id,
    b.expiry_date,
    LEAD(b.expiry_date) OVER (
        PARTITION BY p.branch_id, p.medicine_id
        ORDER BY b.expiry_date, p.batch_id
    ) AS next_batch_expiry
FROM DIVINE_ADMIN.PURCHASES p
JOIN DIVINE_ADMIN.BATCHES b
    ON p.batch_id = b.batch_id
ORDER BY p.branch_id, p.medicine_id, b.expiry_date;