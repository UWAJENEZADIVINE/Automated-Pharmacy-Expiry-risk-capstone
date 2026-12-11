/*
Name: Uwajeneza Divine
Student ID: 20251SEN234
Group: D Friday
Project: Automated Pharmacy Supply Chain and Expiry Risk Monitoring
Script: 04_ctrg_sales_restrict.sql
Purpose: Restrict and audit SALES operations using a compound trigger.
*/

CREATE OR REPLACE TRIGGER DIVINE_ADMIN.CTRG_SALES_RESTRICT
FOR INSERT OR UPDATE OR DELETE ON DIVINE_ADMIN.SALES
COMPOUND TRIGGER

    V_OPERATION VARCHAR2(10);
    V_ROW_COUNT NUMBER := 0;

    BEFORE STATEMENT IS
        V_RESTRICTION VARCHAR2(30);
    BEGIN
        IF INSERTING THEN
            V_OPERATION := 'INSERT';
        ELSIF UPDATING THEN
            V_OPERATION := 'UPDATE';
        ELSIF DELETING THEN
            V_OPERATION := 'DELETE';
        END IF;

        V_RESTRICTION :=
            DIVINE_ADMIN.FN_IS_RESTRICTED_DAY(SYSDATE);

        IF V_RESTRICTION <> 'ALLOWED_DAY' THEN

            DIVINE_ADMIN.SP_LOG_AUDIT(
                'SALES',
                V_OPERATION,
                'DENIED',
                'Operation blocked: ' || V_RESTRICTION
            );

            RAISE_APPLICATION_ERROR(
                -20062,
                'Operation denied: SALES cannot be modified on restricted days.'
            );
        END IF;
    END BEFORE STATEMENT;

    AFTER EACH ROW IS
    BEGIN
        V_ROW_COUNT := V_ROW_COUNT + 1;
    END AFTER EACH ROW;

    AFTER STATEMENT IS
    BEGIN
        DIVINE_ADMIN.SP_LOG_AUDIT(
            'SALES',
            V_OPERATION,
            'ALLOWED',
            'Operation completed. Rows affected: ' || V_ROW_COUNT
        );
    END AFTER STATEMENT;

END CTRG_SALES_RESTRICT;
/