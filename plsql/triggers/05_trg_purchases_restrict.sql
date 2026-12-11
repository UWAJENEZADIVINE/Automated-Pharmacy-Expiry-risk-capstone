/*
Name: Uwajeneza Divine
Student ID: 20251SEN234
Group: D Friday
Project: Automated Pharmacy Supply Chain and Expiry Risk Monitoring
Script: 05_trg_purchases_restrict.sql
Purpose: Restrict and audit PURCHASES table operations.
*/

CREATE OR REPLACE TRIGGER DIVINE_ADMIN.TRG_PURCHASES_RESTRICT
BEFORE INSERT OR UPDATE OR DELETE ON DIVINE_ADMIN.PURCHASES
BEGIN
    IF DIVINE_ADMIN.FN_IS_RESTRICTED_DAY(SYSDATE)
       <> 'ALLOWED_DAY'
    THEN
        DIVINE_ADMIN.SP_LOG_AUDIT(
            'PURCHASES',
            CASE
                WHEN INSERTING THEN 'INSERT'
                WHEN UPDATING THEN 'UPDATE'
                WHEN DELETING THEN 'DELETE'
            END,
            'DENIED',
            'Operation blocked: restricted day.'
        );

        RAISE_APPLICATION_ERROR(
            -20063,
            'Operation denied: PURCHASES cannot be modified on restricted days.'
        );
    END IF;
END;
/

CREATE OR REPLACE TRIGGER DIVINE_ADMIN.TRG_PURCHASES_AUDIT
AFTER INSERT OR UPDATE OR DELETE ON DIVINE_ADMIN.PURCHASES
BEGIN
    DIVINE_ADMIN.SP_LOG_AUDIT(
        'PURCHASES',
        CASE
            WHEN INSERTING THEN 'INSERT'
            WHEN UPDATING THEN 'UPDATE'
            WHEN DELETING THEN 'DELETE'
        END,
        'ALLOWED',
        'Operation completed successfully.'
    );
END;
/