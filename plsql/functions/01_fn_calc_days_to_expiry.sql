```sql
/*
Name: Uwajeneza Divine
Student ID: 20251SEN234
Group: D Friday
Project: Automated Pharmacy Supply Chain and Expiry Risk Monitoring
Script: 01_fn_calc_days_to_expiry.sql
Purpose: Calculate the number of days remaining before a batch expires.
*/

CREATE OR REPLACE FUNCTION DIVINE_ADMIN.fn_calc_days_to_expiry (
    p_expiry_date IN DIVINE_ADMIN.BATCHES.EXPIRY_DATE%TYPE
)
RETURN NUMBER
IS
    v_days_remaining NUMBER;
BEGIN
    IF p_expiry_date IS NULL THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'Expiry date cannot be NULL.'
        );
    END IF;

    v_days_remaining := TRUNC(p_expiry_date - SYSDATE);

    RETURN v_days_remaining;

EXCEPTION
    WHEN VALUE_ERROR THEN
        RAISE_APPLICATION_ERROR(
            -20002,
            'Invalid expiry date value.'
        );

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20003,
            'Error calculating days to expiry: ' || SQLERRM
        );
END;
/

SHOW ERRORS FUNCTION DIVINE_ADMIN.FN_CALC_DAYS_TO_EXPIRY;
```