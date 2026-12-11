# PHASE V — PL/SQL DEVELOPMENT

**Student:** Uwajeneza Divine  
**Student ID:** 20251SEN234  
**Group:** D Friday  
**Course:** INSY 8311 — Database Development with PL/SQL  
**Project:** Automated Pharmacy Supply Chain and Expiry Risk Monitoring

## 1. Project Overview

Phase V implements database business logic for the Automated Pharmacy Supply Chain and Expiry Risk Monitoring system.

The PL/SQL components will support pharmacy operations, including recording sales, receiving medicine batches, validating available stock, monitoring expiry risks and analyzing purchasing and sales activities.

The implementation uses the seven normalized Phase IV tables:

- CATEGORIES
- SUPPLIERS
- BRANCHES
- MEDICINES
- BATCHES
- PURCHASES
- SALES

## 2. Design Questions

### Question 1: Which business problem does each procedure and function solve, and why should that logic live in the database rather than in the application?

The functions and procedures solve important pharmacy supply-chain problems.

**Planned functions:**

1. `fn_calc_days_to_expiry` calculates the number of days remaining before a medicine batch expires. It supports early expiry-risk identification.
2. `fn_is_batch_sellable` checks whether a batch exists, is not expired and has enough calculated available quantity before a sale is recorded.
3. `fn_get_branch_expiry_risk_score` estimates the expiry exposure associated with a branch using its purchased batches and their remaining estimated value.
   
**Planned procedures:**

1. `prc_record_sale` validates and records medicine sales while preventing expired batches and insufficient stock from being sold.
2. `prc_receive_purchase_batch` records incoming medicine batches and their associated purchase information.
3. `prc_flag_expiring_batches` identifies batches approaching their expiry dates and records alerts for monitoring.

This logic belongs in the database because it centralizes business rules, protects data integrity and ensures that different applications or users follow the same validation rules.

### Question 2: How will your code keep working if the data type or size of a column changes later?

The implementation will use `%TYPE` and `%ROWTYPE` declarations to reference existing database column definitions.

For example:

- `DIVINE_ADMIN.BATCHES.EXPIRY_DATE%TYPE`
- `DIVINE_ADMIN.BATCHES.BATCH_ID%TYPE`
- `DIVINE_ADMIN.SALES.QUANTITY%TYPE`

Explicit column lists will be used in INSERT and SELECT statements instead of relying on `SELECT *`.

This reduces errors and makes the PL/SQL code easier to maintain when the database structure changes.

### Question 3: Which values in your code might change in the future, and how will you avoid writing them directly into the code?

Values that may change include:

- Expiry warning periods.
- Minimum acceptable stock quantities.
- Medicine selling-price rules.
- Stock validation thresholds.
- Alert priorities.

These values will be defined using package constants or a configuration table where appropriate.

For example, the initial expiry warning period will be 90 days. It will be defined centrally so it can be adjusted without changing multiple procedures.

### Question 4: Which Oracle errors can each subprogram raise, and how will you turn them into messages a user can understand?

The implementation will use predefined Oracle exceptions and custom application errors.

Examples include:

| Oracle error | Meaning |
|---|---|
| ORA-01403 | Requested record does not exist |
| ORA-01422 | Query returned more than one row |
| ORA-00001 | Duplicate primary key |
| ORA-02291 | Invalid foreign-key reference |
| ORA-02290 | Check constraint violation |
| ORA-01400 | Required value is missing |

Custom errors will use `RAISE_APPLICATION_ERROR` with error numbers between -20001 and -20999.

Every function and procedure will include appropriate exception handling and meaningful error messages.

### Question 5: Where should each COMMIT happen: inside the procedure or in the program that calls it? Why?

COMMIT and ROLLBACK will be handled by top-level transaction procedures where the operation must succeed or fail as one unit.

SAVEPOINT will be used before operations involving multiple database changes.

For example, recording a sale must validate the batch and available quantity before inserting the sales record. If the operation fails, its changes will be rolled back.

Functions will not perform COMMIT or ROLLBACK because they are intended to calculate or validate information rather than control transactions.

### Question 6: What does each window-function result tell you about your business, and what decision could someone make from it?

Four analytical queries will be implemented:

1. **Near-expiry batch ranking:** Uses `DENSE_RANK()` to prioritize batches approaching expiry. Pharmacy managers can identify which batches require attention first.

2. **Running sales totals:** Uses `SUM() OVER()` to calculate cumulative sales by branch. Managers can monitor sales performance over time.

3. **Purchase-price comparison:** Uses `LAG()` to compare current purchase prices with previous prices for the same medicine. This helps identify supplier price increases.

4. **Expiry-date comparison:** Uses `LEAD()` to compare consecutive batch expiry dates for the same medicine. This helps identify expiry patterns and plan stock rotation.

### Question 7: How will you prove that every object you created compiled without errors?

Compilation will be verified inside the project Pluggable Database:

`FRI_20251SEN234_DIVINE_PEXP_DB`

The following Oracle tools will be used:

- `SHOW ERRORS` after creating PL/SQL objects.
- `USER_OBJECTS` or `ALL_OBJECTS` to check object status.
- `USER_ERRORS` or `ALL_ERRORS` to identify compilation errors.

Screenshots will show the PDB name, object names and compilation status.

All successfully created PL/SQL objects must have a `VALID` status.

### Question 8: What naming convention will you use for procedures, functions, packages, cursors, exceptions, parameters and variables, and why does a convention matter?

A consistent naming convention will be followed:

| Object | Naming convention | Example |
|---|---|---|
| Functions | `fn_` | `fn_calc_days_to_expiry` |
| Procedures | `prc_` | `prc_record_sale` |
| Packages | `pkg_` | `pkg_pharmacy_expiry` |
| Cursors | `cur_` | `cur_expiring_batches` |
| Exceptions | `ex_` | `ex_invalid_batch` |
| Parameters | `p_` | `p_batch_id` |
| Local variables | `v_` | `v_available_qty` |
| Constants | `c_` | `c_warning_days` |

This naming convention improves readability, consistency, maintenance and identification of database objects.

## 3. Cursor and Bulk Processing Design

The expiry-monitoring process will use an explicit cursor to retrieve batches approaching their expiry dates.

Batches will be fetched using `BULK COLLECT` with a `LIMIT` clause and processed using `FORALL`.

This approach reduces repeated database context switching and improves efficiency when processing many batches.

## 4. Package Design

The package will be named `pkg_pharmacy_expiry`.

Its public specification will expose related expiry-calculation, batch-validation and monitoring subprograms.

A private helper procedure will remain inside the package body to support internal validation and error handling without exposing implementation details to external users.

## 5. Testing Strategy

Every function and procedure will be tested using:

1. Normal inputs that should succeed.
2. Boundary cases involving expiry dates and available quantities.
3. Invalid inputs that should be rejected.
4. Expected versus actual results.
5. Transaction rollback tests to prove that failed operations do not leave partial changes.

Test scripts and recorded results will be stored in the Phase V testing directory.

## 6. Transaction and Data Integrity Strategy

Transactions will protect operations that involve multiple related changes.

SAVEPOINT, COMMIT and ROLLBACK will be used where necessary.

The implementation will preserve the integrity of the Phase IV pharmacy database and will not reload or delete existing project records.

## 7. Phase V Deliverables

The following directories will contain the implementation:

- `plsql/functions/` — Function scripts.
- `plsql/procedures/` — Procedure scripts.
- `plsql/packages/` — Package specification and body.
- `plsql/analytics/` — Window-function queries.
- `tests/phase5/` — Test scripts and recorded results.
- `screenshots/` — Evidence of compilation and testing.

All scripts will include the student's name, student ID, group and project name in their headers.
