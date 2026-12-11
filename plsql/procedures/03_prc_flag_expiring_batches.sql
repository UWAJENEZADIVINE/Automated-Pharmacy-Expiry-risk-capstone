/*
Name: Uwajeneza Divine
Student ID: 20251SEN234
Group: D Friday
Project: Automated Pharmacy Supply Chain and Expiry Risk Monitoring
Script: 03_prc_flag_expiring_batches.sql
Purpose: Identify and store expiry-risk alerts using bulk processing.
*/

CREATE OR REPLACE PROCEDURE DIVINE_ADMIN.prc_flag_expiring_batches (
    p_warning_days IN OUT NUMBER,
    p_flagged_count OUT NUMBER,
    p_status OUT VARCHAR2
)
IS
    CURSOR c_expiring_batches IS
        SELECT
            batch_id,
            expiry_date,
            TRUNC(expiry_date) - TRUNC(SYSDATE) AS days_remaining,
            CASE
                WHEN TRUNC(expiry_date) < TRUNC(SYSDATE)
                    THEN 'EXPIRED'
                WHEN TRUNC(expiry_date) <= TRUNC(SYSDATE) + 30
                    THEN 'CRITICAL'
                ELSE 'WARNING'
            END AS alert_level
        FROM DIVINE_ADMIN.BATCHES
        WHERE TRUNC(expiry_date) <= TRUNC(SYSDATE) + p_warning_days;

    TYPE t_alert_batch IS TABLE OF c_expiring_batches%ROWTYPE;
    v_alerts t_alert_batch;

    v_total_count NUMBER := 0;
BEGIN
    SAVEPOINT expiry_alert_start;

    IF p_warning_days IS NULL OR p_warning_days <= 0 THEN
        RAISE_APPLICATION_ERROR(-20051, 'Warning days must be greater than zero.');
    END IF;

    p_flagged_count := 0;

    OPEN c_expiring_batches;

    LOOP
        FETCH c_expiring_batches
        BULK COLLECT INTO v_alerts
        LIMIT 500;

        EXIT WHEN v_alerts.COUNT = 0;

        FORALL i IN 1 .. v_alerts.COUNT
            INSERT INTO DIVINE_ADMIN.BATCH_EXPIRY_ALERTS (
                batch_id,
                expiry_date,
                days_to_expiry,
                alert_level,
                alert_date
            )
            VALUES (
                v_alerts(i).batch_id,
                v_alerts(i).expiry_date,
                v_alerts(i).days_remaining,
                v_alerts(i).alert_level,
                SYSDATE
            );

        v_total_count := v_total_count + v_alerts.COUNT;
    END LOOP;

    CLOSE c_expiring_batches;

    p_flagged_count := v_total_count;

    COMMIT;

    p_status := 'SUCCESS: Expiry alerts recorded successfully.';

EXCEPTION
    WHEN OTHERS THEN
        IF c_expiring_batches%ISOPEN THEN
            CLOSE c_expiring_batches;
        END IF;

        ROLLBACK TO expiry_alert_start;

        p_flagged_count := 0;
        p_status := 'ERROR: ' || SQLERRM;

        RAISE;
END;
/

SHOW ERRORS PROCEDURE DIVINE_ADMIN.PRC_FLAG_EXPIRING_BATCHES;