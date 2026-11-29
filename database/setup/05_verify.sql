SET SQLBLANKLINES ON
SET LINESIZE 140
SET PAGESIZE 100
CONNECT / AS SYSDBA
ALTER SESSION SET CONTAINER = CDB$ROOT;
SELECT name AS db_name, log_mode, open_mode FROM v$database;
SELECT name AS pdb_name, open_mode, restricted FROM v$pdbs WHERE name = 'FRI_20251SEN234_DIVINE_PEXP_DB';
ALTER SESSION SET CONTAINER = fri_20251sen234_divine_pexp_db;
SHOW CON_NAME;
SELECT username, account_status, default_tablespace FROM dba_users WHERE username = 'DIVINE_ADMIN';
SELECT tablespace_name, status, contents FROM dba_tablespaces WHERE tablespace_name IN ('PHARMACY_DATA_TS', 'PHARMACY_IDX_TS');
