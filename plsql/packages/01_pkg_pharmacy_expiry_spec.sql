/*
Name: Uwajeneza Divine
Student ID: 20251SEN234
Group: D Friday
Project: Automated Pharmacy Supply Chain and Expiry Risk Monitoring
Script: 01_pkg_pharmacy_expiry_spec.sql
Purpose: Declare public functions and procedures for pharmacy expiry management.
*/

CREATE OR REPLACE PACKAGE DIVINE_ADMIN.pkg_pharmacy_expiry
AS
    FUNCTION calculate_days_to_expiry (
        p_expiry_date IN DIVINE_ADMIN.BATCHES.EXPIRY_DATE%TYPE
    ) RETURN NUMBER;

    FUNCTION check_batch_sellable (
        p_batch_id IN DIVINE_ADMIN.BATCHES.BATCH_ID%TYPE,
        p_qty IN NUMBER
    ) RETURN NUMBER;

    FUNCTION branch_expiry_risk_score (
        p_branch_id IN DIVINE_ADMIN.BRANCHES.BRANCH_ID%TYPE
    ) RETURN NUMBER;

    PROCEDURE record_sale (
        p_transaction_id IN DIVINE_ADMIN.SALES.TRANSACTION_ID%TYPE,
        p_branch_id IN DIVINE_ADMIN.SALES.BRANCH_ID%TYPE,
        p_medicine_id IN DIVINE_ADMIN.SALES.MEDICINE_ID%TYPE,
        p_batch_id IN DIVINE_ADMIN.SALES.BATCH_ID%TYPE,
        p_qty IN OUT DIVINE_ADMIN.SALES.QUANTITY%TYPE,
        p_unit_selling_price IN DIVINE_ADMIN.SALES.UNIT_SELLING_PRICE%TYPE,
        p_discount IN DIVINE_ADMIN.SALES.DISCOUNT%TYPE,
        p_total_amount OUT DIVINE_ADMIN.SALES.TOTAL_AMOUNT%TYPE,
        p_status OUT VARCHAR2
    );

    PROCEDURE receive_purchase (
        p_purchase_id IN DIVINE_ADMIN.PURCHASES.PURCHASE_ID%TYPE,
        p_branch_id IN DIVINE_ADMIN.PURCHASES.BRANCH_ID%TYPE,
        p_supplier_id IN DIVINE_ADMIN.PURCHASES.SUPPLIER_ID%TYPE,
        p_medicine_id IN DIVINE_ADMIN.PURCHASES.MEDICINE_ID%TYPE,
        p_batch_id IN DIVINE_ADMIN.PURCHASES.BATCH_ID%TYPE,
        p_qty IN DIVINE_ADMIN.PURCHASES.QUANTITY%TYPE,
        p_unit_purchase_price IN DIVINE_ADMIN.PURCHASES.UNIT_PURCHASE_PRICE%TYPE,
        p_total_cost OUT DIVINE_ADMIN.PURCHASES.TOTAL_COST%TYPE,
        p_status OUT VARCHAR2
    );

    PROCEDURE flag_expiring_batches (
        p_warning_days IN OUT NUMBER,
        p_flagged_count OUT NUMBER,
        p_status OUT VARCHAR2
    );
END pkg_pharmacy_expiry;
/