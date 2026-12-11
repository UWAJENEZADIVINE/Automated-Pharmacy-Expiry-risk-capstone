/*
Name: Uwajeneza Divine
Student ID: 20251SEN234
Group: D Friday
Project: Automated Pharmacy Supply Chain and Expiry Risk Monitoring
Script: phase6_audit_log.sql
Purpose: Display and summarize Phase VI audit records.
*/

-- Display all audit records
SELECT
    AUDIT_ID,
    DB_USER,
    EVENT_TIME,
    TABLE_NAME,
    OPERATION,
    STATUS,
    DETAILS
FROM DIVINE_ADMIN.AUDIT_LOG
ORDER BY EVENT_TIME DESC;

-- Summarize allowed and denied operations
SELECT
    TABLE_NAME,
    OPERATION,
    STATUS,
    COUNT(*) AS TOTAL_ATTEMPTS
FROM DIVINE_ADMIN.AUDIT_LOG
GROUP BY TABLE_NAME, OPERATION, STATUS
ORDER BY TABLE_NAME, OPERATION, STATUS;