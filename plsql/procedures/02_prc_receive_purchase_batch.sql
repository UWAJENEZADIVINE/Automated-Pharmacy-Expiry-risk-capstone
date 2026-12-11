/*
Name: Uwajeneza Divine
Student ID: 20251SEN234
Group: D Friday
Project: Automated Pharmacy Supply Chain and Expiry Risk Monitoring
Script: 02_prc_receive_purchase_batch.sql
Purpose: Record a new purchase received by a pharmacy branch.
*/

CREATE OR REPLACE PROCEDURE DIVINE_ADMIN.prc_receive_purchase_batch (
    p_purchase_id          IN DIVINE_ADMIN.PURCHASES.PURCHASE_ID%TYPE,
    p_branch_id            IN DIVINE_ADMIN.PURCHASES.BRANCH_ID%TYPE,
    p_supplier_id          IN DIVINE_ADMIN.PURCHASES.SUPPLIER_ID%TYPE,
    p_medicine_id          IN DIVINE_ADMIN.PURCHASES.MEDICINE_ID%TYPE,
    p_batch_id             IN DIVINE_ADMIN.PURCHASES.BATCH_ID%TYPE,
    p_qty                  IN DIVINE_ADMIN.PURCHASES.QUANTITY%TYPE,
    p_unit_purchase_price  IN DIVINE_ADMIN.PURCHASES.UNIT_PURCHASE_PRICE%TYPE,
    p_total_cost           OUT DIVINE_ADMIN.PURCHASES.TOTAL_COST%TYPE,
    p_status               OUT VARCHAR2
)
IS
    v_batch_medicine_id DIVINE_ADMIN.BATCHES.MEDICINE_ID%TYPE;
BEGIN
    SAVEPOINT purchase_start;

    IF p_purchase_id IS NULL
       OR p_branch_id IS NULL
       OR p_medicine_id IS NULL
       OR p_batch_id IS NULL THEN
        RAISE_APPLICATION_ERROR(-20041, 'Required purchase information cannot be NULL.');
    END IF;

    IF p_qty IS NULL OR p_qty <= 0 THEN
        RAISE_APPLICATION_ERROR(-20042, 'Purchase quantity must be greater than zero.');
    END IF;

    IF p_unit_purchase_price IS NULL OR p_unit_purchase_price <= 0 THEN
        RAISE_APPLICATION_ERROR(-20043, 'Purchase price must be greater than zero.');
    END IF;

    SELECT medicine_id
    INTO v_batch_medicine_id
    FROM DIVINE_ADMIN.BATCHES
    WHERE batch_id = p_batch_id;

    IF v_batch_medicine_id <> p_medicine_id THEN
        RAISE_APPLICATION_ERROR(-20044, 'Medicine does not match the selected batch.');
    END IF;

    p_total_cost := ROUND(p_qty * p_unit_purchase_price, 2);

    INSERT INTO DIVINE_ADMIN.PURCHASES (
        purchase_id,
        purchase_date,
        branch_id,
        supplier_id,
        medicine_id,
        batch_id,
        quantity,
        unit_purchase_price,
        total_cost
    )
    VALUES (
        p_purchase_id,
        SYSDATE,
        p_branch_id,
        p_supplier_id,
        p_medicine_id,
        p_batch_id,
        p_qty,
        p_unit_purchase_price,
        p_total_cost
    );

    COMMIT;

    p_status := 'SUCCESS: Purchase recorded successfully.';

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        ROLLBACK TO purchase_start;
        p_status := 'ERROR: Batch does not exist.';
        RAISE_APPLICATION_ERROR(-20045, p_status);

    WHEN OTHERS THEN
        ROLLBACK TO purchase_start;
        p_status := 'ERROR: ' || SQLERRM;
        RAISE;
END;
/

SHOW ERRORS PROCEDURE DIVINE_ADMIN.PRC_RECEIVE_PURCHASE_BATCH;