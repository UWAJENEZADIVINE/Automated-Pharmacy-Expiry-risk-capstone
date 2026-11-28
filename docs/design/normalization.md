# DATABASE NORMALIZATION

## 1. Introduction

Database normalization is the process of organizing data into related tables to reduce unnecessary duplication and improve data consistency.

This project uses the MedStock pharmacy supply-chain dataset. The normalization process demonstrates Unnormalized Form (UNF), First Normal Form (1NF), Second Normal Form (2NF), and Third Normal Form (3NF).

The final design contains eight related tables.

## 2. Unnormalized Form (UNF)

The sales data contains transaction information and medicine details. A transaction can contain several medicine lines.

The following example groups the actual sales records for transaction TXN000002.

| transaction_id | transaction_date | branch_id | Sales lines |
|---|---|---|---|
| TXN000002 | 2025-01-01 | BR001 | (MED466, BAT000466, 1, 31.47), (MED075, BAT000075, 2, 37.15), (MED429, BAT000429, 2, 231.79), (MED459, BAT000459, 1, 44.10) |

The sales lines are grouped together in one transaction record in this UNF illustration.

**Problem:** Grouping multiple sales lines in one field makes it difficult to search, update, and analyze individual medicine sales.

## 3. First Normal Form (1NF)

A table is in First Normal Form when every field contains a single value and each row represents one record.

The grouped sales information is separated into individual sales lines.

### SALES DATA IN 1NF

| transaction_id | transaction_date | branch_id | medicine_id | batch_id | quantity | unit_selling_price | discount | total_amount |
|---|---|---|---|---|---:|---:|---:|---:|
| TXN000001 | 2025-01-01 | BR001 | MED254 | BAT000254 | 2 | 98.73 | 29.62 | 167.84 |
| TXN000002 | 2025-01-01 | BR001 | MED466 | BAT000466 | 1 | 31.47 | 0.00 | 31.47 |
| TXN000002 | 2025-01-01 | BR001 | MED075 | BAT000075 | 2 | 37.15 | 0.00 | 74.30 |
| TXN000002 | 2025-01-01 | BR001 | MED429 | BAT000429 | 2 | 231.79 | 0.00 | 463.58 |
| TXN000002 | 2025-01-01 | BR001 | MED459 | BAT000459 | 1 | 44.10 | 0.00 | 44.10 |

**Dependency removed:** The grouped sales lines are separated into individual records so that each field contains one value.

**Note:** The original sales CSV is already stored as individual sales-line rows. The UNF example above illustrates the grouping that is removed.

## 4. Second Normal Form (2NF)

A table is in Second Normal Form when it is already in 1NF and every non-key attribute depends on the whole primary key.

In the sales data, transaction date and branch information belong to the transaction, while quantity, price, discount, and batch information belong to individual sales lines.

The data is therefore divided into two tables.

### A. SALES_TRANSACTION

| transaction_id (PK) | transaction_date | branch_id (FK) |
|---|---|---|
| TXN000001 | 2025-01-01 | BR001 |
| TXN000002 | 2025-01-01 | BR001 |

### B. SALE_LINE

| sale_line_id (PK) | transaction_id (FK) | batch_id (FK) | quantity | unit_selling_price | discount | total_amount |
|---|---|---|---:|---:|---:|---:|
| SL001 | TXN000001 | BAT000254 | 2 | 98.73 | 29.62 | 167.84 |
| SL002 | TXN000002 | BAT000466 | 1 | 31.47 | 0.00 | 31.47 |
| SL003 | TXN000002 | BAT000075 | 2 | 37.15 | 0.00 | 74.30 |
| SL004 | TXN000002 | BAT000429 | 2 | 231.79 | 0.00 | 463.58 |
| SL005 | TXN000002 | BAT000459 | 1 | 44.10 | 0.00 | 44.10 |

**Dependency removed:** Transaction date and branch information are stored once in SALES_TRANSACTION instead of being repeated for every sales line.

**Note:** The original sales.csv file does not contain a sale_line_id. SL001 to SL005 are example identifiers that will be generated during database implementation.

## 5. Third Normal Form (3NF)

A table is in Third Normal Form when it is already in 2NF and non-key attributes depend only on the primary key, not on other non-key attributes.

In the medicine data, category information is represented by category_id. The category name belongs in a separate CATEGORY table instead of being repeated in the MEDICINE table.

### A. CATEGORY

| category_id (PK) | category_name |
|---|---|
| CAT001 | Analgesics |
| CAT002 | Antibiotics |
| CAT003 | Antipyretics |
| CAT004 | Antihistamines |
| CAT005 | Gastrointestinal |
| CAT006 | Cardiovascular |
| CAT007 | Antidiabetic |
| CAT008 | Respiratory |
| CAT009 | Vitamins |
| CAT010 | Dermatological |

### B. MEDICINE

| medicine_id (PK) | medicine_name | category_id (FK) | manufacturer | dosage_form | strength |
|---|---|---|---|---|---|
| MED001 | Paracetamol 500mg | CAT001 | MedNova Labs | Tablet | 500mg |
| MED002 | Diclofenac 50mg | CAT001 | PharmaCore India | Tablet | 50mg |
| MED003 | Amoxicillin 500mg | CAT002 | HealthAxis Pharma | Capsule | 500mg |
| MED004 | Azithromycin 500mg | CAT002 | NovaMed Laboratories | Tablet | 500mg |
| MED005 | Paracetamol 650mg | CAT003 | CureLine Healthcare | Tablet | 650mg |

**Dependency removed:** Category names are stored separately because they depend on category_id rather than directly on medicine_id. This removes the transitive dependency from the MEDICINE table.

## 6. Final Normalized Database Tables

The proposed database contains eight tables:

1. CATEGORY
2. MEDICINE
3. SUPPLIER
4. BATCH
5. BRANCH
6. PURCHASE
7. SALES_TRANSACTION
8. SALE_LINE

### Main Table Structure

| Table | Main Purpose |
|---|---|
| CATEGORY | Stores medicine categories |
| MEDICINE | Stores medicine details |
| SUPPLIER | Stores supplier information |
| BATCH | Stores medicine batch and expiry information |
| BRANCH | Stores pharmacy branch information |
| PURCHASE | Stores purchase records |
| SALES_TRANSACTION | Stores general sales transaction information |
| SALE_LINE | Stores individual medicine sales lines |

## 7. Raw Data Field Mapping

This section maps the original CSV fields to the proposed database tables.

| Raw File | Original Field | Target Table.Column |
|---|---|---|
| categories.csv | category_id | CATEGORY.category_id |
| categories.csv | category_name | CATEGORY.category_name |
| medicines.csv | medicine_id | MEDICINE.medicine_id |
| medicines.csv | medicine_name | MEDICINE.medicine_name |
| medicines.csv | category_id | MEDICINE.category_id |
| medicines.csv | manufacturer | MEDICINE.manufacturer |
| medicines.csv | dosage_form | MEDICINE.dosage_form |
| medicines.csv | strength | MEDICINE.strength |
| medicines.csv | base_price | MEDICINE.base_price |
| medicines.csv | demand_profile | MEDICINE.demand_profile |
| suppliers.csv | supplier_id | SUPPLIER.supplier_id |
| suppliers.csv | supplier_name | SUPPLIER.supplier_name |
| suppliers.csv | city | SUPPLIER.city |
| branches.csv | branch_id | BRANCH.branch_id |
| branches.csv | branch_name | BRANCH.branch_name |
| branches.csv | city | BRANCH.city |
| branches.csv | area | BRANCH.area |
| batches.csv | batch_id | BATCH.batch_id |
| batches.csv | medicine_id | BATCH.medicine_id |
| batches.csv | supplier_id | BATCH.supplier_id |
| batches.csv | manufacture_date | BATCH.manufacture_date |
| batches.csv | expiry_date | BATCH.expiry_date |
| batches.csv | initial_quantity | BATCH.initial_quantity |
| batches.csv | purchase_price | BATCH.purchase_price |
| purchases.csv | purchase_id | PURCHASE.purchase_id |
| purchases.csv | purchase_date | PURCHASE.purchase_date |
| purchases.csv | branch_id | PURCHASE.branch_id |
| purchases.csv | batch_id | PURCHASE.batch_id |
| purchases.csv | supplier_id | Obtained through BATCH.supplier_id |
| purchases.csv | medicine_id | Obtained through BATCH.medicine_id |
| purchases.csv | quantity | PURCHASE.quantity |
| purchases.csv | unit_purchase_price | PURCHASE.unit_purchase_price |
| purchases.csv | total_cost | PURCHASE.total_cost |
| sales.csv | transaction_id | SALES_TRANSACTION.transaction_id and SALE_LINE.transaction_id |
| sales.csv | transaction_date | SALES_TRANSACTION.transaction_date |
| sales.csv | branch_id | SALES_TRANSACTION.branch_id |
| sales.csv | medicine_id | Obtained through BATCH.medicine_id |
| sales.csv | batch_id | SALE_LINE.batch_id |
| sales.csv | quantity | SALE_LINE.quantity |
| sales.csv | unit_selling_price | SALE_LINE.unit_selling_price |
| sales.csv | discount | SALE_LINE.discount |
| sales.csv | total_amount | SALE_LINE.total_amount |

**Mapping explanation:** The purchase and sales files contain medicine_id and supplier_id information that can also be obtained through the related batch. The supplied data was checked, and these values matched the corresponding batch records. They are therefore not repeated in the proposed PURCHASE and SALE_LINE tables.

No original fields are intentionally discarded without explanation. The generated sale_line_id is an additional identifier created during database implementation.

## 8. Data Type Conversion for Phase IV

The original files are CSV files. During database implementation, fields will be converted into suitable database data types.

- Date fields such as transaction_date, purchase_date, manufacture_date, and expiry_date will be converted to DATE.
- Quantity fields such as quantity and initial_quantity will be converted to NUMBER.
- Price, discount, and total fields will be converted to NUMBER with suitable decimal precision.
- IDs and descriptive fields will be stored using suitable character data types.

## 9. Conclusion

The normalization process separates transaction details, sales lines, medicine information, and category information into related tables. The proposed design reduces unnecessary repetition and provides a clear structure for implementing the pharmacy supply-chain database.