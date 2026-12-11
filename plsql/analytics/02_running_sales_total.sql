/*
Name: Uwajeneza Divine
Student ID: 20251SEN234
Group: D Friday
Project: Automated Pharmacy Supply Chain and Expiry Risk Monitoring
Script: 02_running_sales_total.sql
Business Question: How does sales revenue accumulate over time in each branch?
*/

SELECT
    branch_id,
    transaction_date,
    transaction_id,
    total_amount,
    SUM(total_amount) OVER (
        PARTITION BY branch_id
        ORDER BY transaction_date, sale_line_id
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_sales_total
FROM DIVINE_ADMIN.SALES
ORDER BY branch_id, transaction_date, sale_line_id;