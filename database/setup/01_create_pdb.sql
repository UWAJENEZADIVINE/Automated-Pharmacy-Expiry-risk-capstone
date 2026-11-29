SET SQLBLANKLINES ON
CONNECT / AS SYSDBA
ALTER SESSION SET CONTAINER = CDB$ROOT;

CREATE PLUGGABLE DATABASE fri_20251sen234_divine_pexp_db
  ADMIN USER divine_admin IDENTIFIED BY Divine
  ROLES = (DBA)
  FILE_NAME_CONVERT = (
    'C:\app\Divinesfr\product\21c\oradata\XE\pdbseed\',
    'C:\app\Divinesfr\product\21c\oradata\XE\fri_20251sen234_divine_pexp_db\'
  );

ALTER PLUGGABLE DATABASE fri_20251sen234_divine_pexp_db OPEN;
ALTER PLUGGABLE DATABASE fri_20251sen234_divine_pexp_db SAVE STATE;