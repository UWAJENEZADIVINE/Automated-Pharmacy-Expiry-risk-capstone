/*
Name: Uwajeneza Divine
Student ID: 20251SEN234
Group: D Friday
Project: Automated Pharmacy Supply Chain and Expiry Risk Monitoring
Script: 01_procedure_validation_tests.sql
Purpose: Test procedure input validation and exception handling.
*/

SET SERVEROUTPUT ON;

DECLARE
    v_qty NUMBER := -1;
    v_total NUMBER;
    v_status VARCHAR2(200);
    v_purchase_total NUMBER;
    v_before NUMBER;
    v_after NUMBER;
    v_warning_days NUMBER := 0;
    v_flagged_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_before FROM DIVINE_ADMIN.SALES;

    -- Test 1: Negative sale quantity
    BEGIN
        DIVINE_ADMIN.prc_record_sale(
            'TEST_TXN_001', 'BR001', 'MED049', 'BAT000049',
            v_qty, 44.11, 0, v_total, v_status
        );
        DBMS_OUTPUT.PUT_LINE('FAIL: Negative sale quantity accepted.');
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('PASS: Negative sale quantity rejected.');
            DBMS_OUTPUT.PUT_LINE(SQLERRM);
    END;

    -- Test 2: Negative purchase quantity
    BEGIN
        DIVINE_ADMIN.prc_receive_purchase_batch(
            'TEST_PUR_001', 'BR001', NULL, 'MED049', 'BAT000049',
            -1, 20, v_purchase_total, v_status
        );
        DBMS_OUTPUT.PUT_LINE('FAIL: Negative purchase quantity accepted.');
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('PASS: Negative purchase quantity rejected.');
            DBMS_OUTPUT.PUT_LINE(SQLERRM);
    END;

    -- Test 3: Invalid warning period
    BEGIN
        DIVINE_ADMIN.prc_flag_expiring_batches(
            v_warning_days, v_flagged_count, v_status
        );
        DBMS_OUTPUT.PUT_LINE('FAIL: Invalid warning period accepted.');
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('PASS: Invalid warning period rejected.');
            DBMS_OUTPUT.PUT_LINE(SQLERRM);
    END;

    -- Test 4: Confirm sales table was not changed
    SELECT COUNT(*) INTO v_after FROM DIVINE_ADMIN.SALES;

    IF v_before = v_after THEN
        DBMS_OUTPUT.PUT_LINE('PASS: Sales table unchanged.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('FAIL: Sales table count changed.');
    END IF;

    DBMS_OUTPUT.PUT_LINE('Sales before: ' || v_before);
    DBMS_OUTPUT.PUT_LINE('Sales after: ' || v_after);
END;
/
