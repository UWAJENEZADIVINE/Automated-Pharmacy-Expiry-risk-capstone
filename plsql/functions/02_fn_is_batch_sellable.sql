```sql
/*
Name: Uwajeneza Divine
Student ID: 20251SEN234
Group: D Friday
Project: Automated Pharmacy Supply Chain and Expiry Risk Monitoring
Script: 02_fn_is_batch_sellable.sql
Purpose: Check whether a batch is valid and has enough remaining stock for a sale.
*/

CREATE OR REPLACE FUNCTION DIVINE_ADMIN.fn_is_batch_sellable (
    p_batch_id IN DIVINE_ADMIN.BATCHES.BATCH_ID%TYPE,
    p_qty      IN NUMBER
)
RETURN NUMBER
IS
    v_expiry_date     DIVINE_ADMIN.BATCHES.EXPIRY_DATE%TYPE;
    v_initial_qty     DIVINE_ADMIN.BATCHES.INITIAL_QUANTITY%TYPE;
    v_sold_qty        NUMBER := 0;
    v_available_qty   NUMBER;
BEGIN
    IF p_batch_id IS NULL THEN
        RAISE_APPLICATION_ERROR(-20011, 'Batch ID cannot be NULL.');
    END IF;

    IF p_qty IS NULL OR p_qty <= 0 THEN
        RAISE_APPLICATION_ERROR(-20012, 'Sale quantity must be greater than zero.');
    END IF;

    SELECT expiry_date, initial_quantity
    INTO v_expiry_date, v_initial_qty
    FROM DIVINE_ADMIN.BATCHES
    WHERE batch_id = p_batch_id;

    SELECT NVL(SUM(quantity), 0)
    INTO v_sold_qty
    FROM DIVINE_ADMIN.SALES
    WHERE batch_id = p_batch_id;

    v_available_qty := v_initial_qty - v_sold_qty;

    IF TRUNC(v_expiry_date) < TRUNC(SYSDATE) THEN
        RETURN 0;
    END IF;

    IF v_available_qty < p_qty THEN
        RETURN 0;
    END IF;

    RETURN 1;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20013, 'The specified batch does not exist.');

    WHEN VALUE_ERROR THEN
        RAISE_APPLICATION_ERROR(-20014, 'Invalid value supplied when checking batch stock.');

    WHEN OTHERS THEN
        IF SQLCODE BETWEEN -20999 AND -20000 THEN
            RAISE;
        ELSE
            RAISE_APPLICATION_ERROR(
                -20015,
                'Error checking batch sellability: ' || SQLERRM
            );
        END IF;
END;
/

SHOW ERRORS FUNCTION DIVINE_ADMIN.FN_IS_BATCH_SELLABLE;
```