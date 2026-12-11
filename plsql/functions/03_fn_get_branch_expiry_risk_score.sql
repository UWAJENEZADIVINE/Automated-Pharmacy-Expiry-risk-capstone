/*
Name: Uwajeneza Divine
Student ID: 20251SEN234
Group: D Friday
Project: Automated Pharmacy Supply Chain and Expiry Risk Monitoring
Script: 03_fn_get_branch_expiry_risk_score.sql
Purpose: Calculate the percentage of remaining inventory value at expiry risk for a branch.
*/

CREATE OR REPLACE FUNCTION DIVINE_ADMIN.fn_get_branch_expiry_risk_score (
    p_branch_id IN DIVINE_ADMIN.BRANCHES.BRANCH_ID%TYPE
)
RETURN NUMBER
IS
    c_warning_days CONSTANT PLS_INTEGER := 90;
    v_branch_check NUMBER;
    v_risk_score   NUMBER;
BEGIN
    IF p_branch_id IS NULL THEN
        RAISE_APPLICATION_ERROR(-20021, 'Branch ID cannot be NULL.');
    END IF;

    SELECT 1
    INTO v_branch_check
    FROM DIVINE_ADMIN.BRANCHES
    WHERE branch_id = p_branch_id;

    SELECT NVL(
               ROUND(
                   100 * SUM(
                       CASE
                           WHEN expiry_date <= TRUNC(SYSDATE) + c_warning_days
                           THEN remaining_qty * average_price
                           ELSE 0
                       END
                   ) / NULLIF(SUM(remaining_qty * average_price), 0),
                   2
               ),
               0
           )
    INTO v_risk_score
    FROM (
        SELECT
            b.expiry_date,
            GREATEST(
                NVL(SUM(p.quantity), 0) -
                NVL((
                    SELECT SUM(s.quantity)
                    FROM DIVINE_ADMIN.SALES s
                    WHERE s.branch_id = p_branch_id
                      AND s.batch_id = p.batch_id
                ), 0),
                0
            ) AS remaining_qty,
            NVL(
                SUM(p.quantity * p.unit_purchase_price) /
                NULLIF(SUM(p.quantity), 0),
                0
            ) AS average_price
        FROM DIVINE_ADMIN.PURCHASES p
        JOIN DIVINE_ADMIN.BATCHES b
          ON b.batch_id = p.batch_id
        WHERE p.branch_id = p_branch_id
        GROUP BY b.expiry_date, p.batch_id
    );

    RETURN v_risk_score;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20022, 'The specified branch does not exist.');

    WHEN VALUE_ERROR THEN
        RAISE_APPLICATION_ERROR(-20023, 'Invalid value when calculating branch expiry risk.');

    WHEN OTHERS THEN
        IF SQLCODE BETWEEN -20999 AND -20000 THEN
            RAISE;
        ELSE
            RAISE_APPLICATION_ERROR(
                -20024,
                'Error calculating branch expiry risk: ' || SQLERRM
            );
        END IF;
END;
/

SHOW ERRORS FUNCTION DIVINE_ADMIN.FN_GET_BRANCH_EXPIRY_RISK_SCORE;