/*
Name: Uwajeneza Divine
Student ID: 20251SEN234
Group: D Friday
Project: Automated Pharmacy Supply Chain and Expiry Risk Monitoring
Script: 02_pkg_pharmacy_expiry_body.sql
Purpose: Implement package functions, procedures, and private validation helper.
*/

CREATE OR REPLACE PACKAGE BODY DIVINE_ADMIN.pkg_pharmacy_expiry
AS

    -- Private helper: validate expiry warning period.
    PROCEDURE validate_warning_days (
        p_days IN NUMBER
    )
    IS
    BEGIN
        IF p_days IS NULL OR p_days <= 0 THEN
            RAISE_APPLICATION_ERROR(
                -20061,
                'Warning days must be greater than zero.'
            );
        END IF;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE;
    END validate_warning_days;


    FUNCTION calculate_days_to_expiry (
        p_expiry_date IN DIVINE_ADMIN.BATCHES.EXPIRY_DATE%TYPE
    ) RETURN NUMBER
    IS
    BEGIN
        RETURN DIVINE_ADMIN.fn_calc_days_to_expiry(p_expiry_date);
    EXCEPTION
        WHEN OTHERS THEN
            RAISE;
    END calculate_days_to_expiry;


    FUNCTION check_batch_sellable (
        p_batch_id IN DIVINE_ADMIN.BATCHES.BATCH_ID%TYPE,
        p_qty IN NUMBER
    ) RETURN NUMBER
    IS
    BEGIN
        RETURN DIVINE_ADMIN.fn_is_batch_sellable(p_batch_id, p_qty);
    EXCEPTION
        WHEN OTHERS THEN
            RAISE;
    END check_batch_sellable;


    FUNCTION branch_expiry_risk_score (
        p_branch_id IN DIVINE_ADMIN.BRANCHES.BRANCH_ID%TYPE
    ) RETURN NUMBER
    IS
    BEGIN
        RETURN DIVINE_ADMIN.fn_get_branch_expiry_risk_score(p_branch_id);
    EXCEPTION
        WHEN OTHERS THEN
            RAISE;
    END branch_expiry_risk_score;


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
    )
    IS
    BEGIN
        DIVINE_ADMIN.prc_record_sale(
            p_transaction_id,
            p_branch_id,
            p_medicine_id,
            p_batch_id,
            p_qty,
            p_unit_selling_price,
            p_discount,
            p_total_amount,
            p_status
        );
    EXCEPTION
        WHEN OTHERS THEN
            RAISE;
    END record_sale;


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
    )
    IS
    BEGIN
        DIVINE_ADMIN.prc_receive_purchase_batch(
            p_purchase_id,
            p_branch_id,
            p_supplier_id,
            p_medicine_id,
            p_batch_id,
            p_qty,
            p_unit_purchase_price,
            p_total_cost,
            p_status
        );
    EXCEPTION
        WHEN OTHERS THEN
            RAISE;
    END receive_purchase;


    PROCEDURE flag_expiring_batches (
        p_warning_days IN OUT NUMBER,
        p_flagged_count OUT NUMBER,
        p_status OUT VARCHAR2
    )
    IS
    BEGIN
        validate_warning_days(p_warning_days);

        DIVINE_ADMIN.prc_flag_expiring_batches(
            p_warning_days,
            p_flagged_count,
            p_status
        );
    EXCEPTION
        WHEN OTHERS THEN
            RAISE;
    END flag_expiring_batches;

END pkg_pharmacy_expiry;
/

SHOW ERRORS PACKAGE BODY DIVINE_ADMIN.PKG_PHARMACY_EXPIRY;