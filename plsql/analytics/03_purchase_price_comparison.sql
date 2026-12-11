/*
Name: Uwajeneza Divine
Student ID: 20251SEN234
Group: D Friday
Project: Automated Pharmacy Supply Chain and Expiry Risk Monitoring
Script: 03_purchase_price_comparison.sql
Business Question: How has the purchase price of each medicine changed?
*/

SELECT
    medicine_id,
    purchase_date,
    purchase_id,
    unit_purchase_price,
    LAG(unit_purchase_price) OVER (
        PARTITION BY medicine_id
        ORDER BY purchase_date, purchase_id
    ) AS previous_purchase_price,
    unit_purchase_price -
    LAG(unit_purchase_price) OVER (
        PARTITION BY medicine_id
        ORDER BY purchase_date, purchase_id
    ) AS price_difference
FROM DIVINE_ADMIN.PURCHASES
ORDER BY medicine_id, purchase_date, purchase_id;