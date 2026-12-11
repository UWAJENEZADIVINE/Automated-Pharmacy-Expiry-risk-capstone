/*
Name: Uwajeneza Divine
Student ID: 20251SEN234
Group: D Friday
Project: Automated Pharmacy Supply Chain and Expiry Risk Monitoring
Script: 03_trg_batches_restrict.sql
Purpose: Restrict and audit BATCHES table operations.
*/

CREATE OR REPLACE TRIGGER DIVINE_ADMIN.TRG_BATCHES_RESTRICT
BEFORE INSERT OR UPDATE OR DELETE ON DIVINE_ADMIN.BATCHES
BEGIN
    IF DIVINE_ADMIN.FN_IS_RESTRICTED_DAY(SYSDATE)
       <> 'ALLOWED_DAY'
    THEN
        DIVINE_ADMIN.SP_LOG_AUDIT(
            'BATCHES',
            CASE
                WHEN INSERTING THEN 'INSERT'
                WHEN UPDATING THEN 'UPDATE'
                WHEN DELETING THEN 'DELETE'
            END,
            'DENIED',
            'Operation blocked: restricted day.'
        );

        RAISE_APPLICATION_ERROR(
            -20061,
            'Operation denied: INSERT, UPDATE and DELETE are not allowed on restricted days.'
        );
    END IF;
END;
/

CREATE OR REPLACE TRIGGER DIVINE_ADMIN.TRG_BATCHES_AUDIT
AFTER INSERT OR UPDATE OR DELETE ON DIVINE_ADMIN.BATCHES
BEGIN
    DIVINE_ADMIN.SP_LOG_AUDIT(
        'BATCHES',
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