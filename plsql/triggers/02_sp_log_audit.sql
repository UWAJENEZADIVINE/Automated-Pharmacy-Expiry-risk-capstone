/*
Name: Uwajeneza Divine
Student ID: 20251SEN234
Group: D Friday
Project: Automated Pharmacy Supply Chain and Expiry Risk Monitoring
Script: 02_sp_log_audit.sql
Purpose: Record allowed and denied database operations independently.
*/

CREATE OR REPLACE PROCEDURE DIVINE_ADMIN.SP_LOG_AUDIT (
    P_TABLE_NAME IN VARCHAR2,
    P_OPERATION IN VARCHAR2,
    P_STATUS IN VARCHAR2,
    P_DETAILS IN VARCHAR2 DEFAULT NULL
)
AUTHID DEFINER
IS
    PRAGMA AUTONOMOUS_TRANSACTION;
BEGIN
    INSERT INTO DIVINE_ADMIN.AUDIT_LOG (
        DB_USER,
        EVENT_TIME,
        TABLE_NAME,
        OPERATION,
        STATUS,
        DETAILS
    )
    VALUES (
        SYS_CONTEXT('USERENV', 'SESSION_USER'),
        SYSTIMESTAMP,
        UPPER(P_TABLE_NAME),
        UPPER(P_OPERATION),
        UPPER(P_STATUS),
        P_DETAILS
    );

    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;
/