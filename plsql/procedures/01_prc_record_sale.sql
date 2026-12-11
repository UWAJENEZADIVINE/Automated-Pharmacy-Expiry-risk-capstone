/*
Name: Uwajeneza Divine
Student ID: 20251SEN234
Group: D Friday
Project: Automated Pharmacy Supply Chain and Expiry Risk Monitoring
Script: 01_prc_record_sale.sql
Purpose: Validate available branch stock and record a pharmacy sale.
*/

CREATE OR REPLACE PROCEDURE DIVINE_ADMIN.prc_record_sale (
    p_transaction_id       IN DIVINE_ADMIN.SALES.TRANSACTION_ID%TYPE,
    p_branch_id            IN DIVINE_ADMIN.SALES.BRANCH_ID%TYPE,
    p_medicine_id          IN DIVINE_ADMIN.SALES.MEDICINE_ID%TYPE,
    p_batch_id             IN DIVINE_ADMIN.SALES.BATCH_ID%TYPE,
    p_qty                  IN OUT DIVINE_ADMIN.SALES.QUANTITY%TYPE,
    p_unit_selling_price   IN DIVINE_ADMIN.SALES.UNIT_SELLING_PRICE%TYPE,
    p_discount             IN DIVINE_ADMIN.SALES.DISCOUNT%TYPE,
    p_total_amount         OUT DIVINE_ADMIN.SALES.TOTAL_AMOUNT%TYPE,
    p_status               OUT VARCHAR2
)
IS
    v_batch_medicine_id DIVINE_ADMIN.BATCHES.MEDICINE_ID%TYPE;
    v_expiry_date       DIVINE_ADMIN.BATCHES.EXPIRY_DATE%TYPE;
    v_purchased_qty     NUMBER := 0;
    v_sold_qty          NUMBER := 0;
    v_available_qty     NUMBER := 0;
BEGIN
    SAVEPOINT sale_start;

    IF p_transaction_id IS NULL
       OR p_branch_id IS NULL
       OR p_medicine_id IS NULL
       OR p_batch_id IS NULL THEN
        RAISE_APPLICATION_ERROR(-20031, 'Required sale information cannot be NULL.');
    END IF;

    IF p_qty IS NULL OR p_qty <= 0 THEN
        RAISE_APPLICATION_ERROR(-20032, 'Sale quantity must be greater than zero.');
    END IF;

    IF p_unit_selling_price IS NULL OR p_unit_selling_price <= 0 THEN
        RAISE_APPLICATION_ERROR(-20033, 'Selling price must be greater than zero.');
    END IF;

    IF p_discount IS NULL OR p_discount < 0 THEN
        RAISE_APPLICATION_ERROR(-20034, 'Discount cannot be NULL or negative.');
    END IF;

    SELECT medicine_id, expiry_date
    INTO v_batch_medicine_id, v_expiry_date
    FROM DIVINE_ADMIN.BATCHES
    WHERE batch_id = p_batch_id;

    IF v_batch_medicine_id <> p_medicine_id THEN
        RAISE_APPLICATION_ERROR(-20035, 'Medicine does not match the selected batch.');
    END IF;

    IF TRUNC(v_expiry_date) < TRUNC(SYSDATE) THEN
        RAISE_APPLICATION_ERROR(-20036, 'Expired batches cannot be sold.');
    END IF;

    SELECT NVL(SUM(quantity), 0)
    INTO v_purchased_qty
    FROM DIVINE_ADMIN.PURCHASES
    WHERE branch_id = p_branch_id
      AND batch_id = p_batch_id;

    SELECT NVL(SUM(quantity), 0)
    INTO v_sold_qty
    FROM DIVINE_ADMIN.SALES
    WHERE branch_id = p_branch_id
      AND batch_id = p_batch_id;

    v_available_qty := v_purchased_qty - v_sold_qty;

    IF p_qty > v_available_qty THEN
        RAISE_APPLICATION_ERROR(-20037, 'Insufficient stock at this branch.');
    END IF;

    p_total_amount :=
        ROUND((p_qty * p_unit_selling_price) - p_discount, 2);

    IF p_discount > p_qty * p_unit_selling_price
       OR p_total_amount <= 0 THEN
        RAISE_APPLICATION_ERROR(-20038, 'Discount must be less than the gross sale amount.');
    END IF;

    INSERT INTO DIVINE_ADMIN.SALES (
        transaction_id,
        transaction_date,
        branch_id,
        medicine_id,
        batch_id,
        quantity,
        unit_selling_price,
        discount,
        total_amount
    )
    VALUES (
        p_transaction_id,
        SYSDATE,
        p_branch_id,
        p_medicine_id,
        p_batch_id,
        p_qty,
        p_unit_selling_price,
        p_discount,
        p_total_amount
    );

    COMMIT;

    p_status := 'SUCCESS: Sale recorded successfully.';

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        ROLLBACK TO sale_start;
        p_status := 'ERROR: Batch does not exist.';
        RAISE_APPLICATION_ERROR(-20039, p_status);

    WHEN OTHERS THEN
        ROLLBACK TO sale_start;
        p_status := 'ERROR: ' || SQLERRM;
        RAISE;
END;
/

SHOW ERRORS PROCEDURE DIVINE_ADMIN.PRC_RECORD_SALE;