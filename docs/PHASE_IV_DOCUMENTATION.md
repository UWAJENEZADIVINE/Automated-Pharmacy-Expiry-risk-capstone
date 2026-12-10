# PHASE IV: DATABASE IMPLEMENTATION AND VALIDATION

**Project:** Automated Pharmacy Supply Chain and Expiry Risk Monitoring  
**Student:** Uwajeneza Divine  
**Student ID:** 20251SEN234  
**Group:** D Friday  
**Course:** INSY 8311 – Database Development with PL/SQL  
**Database:** Oracle Database 21c XE  
**PDB:** FRI_20251SEN234_DIVINE_PEXP_DB  
**Schema Owner:** DIVINE_ADMIN  

## 1. Introduction

Phase IV focuses on implementing the pharmacy supply chain database using Oracle SQL and PL/SQL. The implementation provides a structured database for managing medicine categories, suppliers, pharmacy branches, medicine records, batches, purchases, and sales.

The database supports reliable storage, data integrity, expiry monitoring, and pharmacy supply chain reporting.

## 2. Database Tables

Seven main tables were implemented:

| Table | Purpose |
|---|---|
| CATEGORIES | Stores medicine categories. |
| SUPPLIERS | Stores supplier information. |
| BRANCHES | Stores pharmacy branch information. |
| MEDICINES | Stores medicine details and classifications. |
| BATCHES | Tracks medicine batches, manufacture dates, expiry dates, and quantities. |
| PURCHASES | Records medicine purchases and procurement costs. |
| SALES | Records medicine sales transactions and sales amounts. |

## 3. Database Relationships

The database uses primary keys and foreign keys to maintain relationships between tables.

- Categories have multiple medicines.
- Medicines can have multiple batches.
- Suppliers can supply multiple batches.
- Branches can record multiple purchases and sales.
- Medicines and batches are referenced by purchase and sales records.

The SALES table uses `SALE_LINE_ID` as its generated primary key because one transaction can contain multiple medicine line items. `TRANSACTION_ID` is therefore not treated as unique.

## 4. Data Loading and Staging

Seven staging tables were used to receive the source CSV data before transferring cleaned records into the normalized tables.

The loading process involved:
1. Loading source CSV records into staging tables.
2. Cleaning and trimming incoming values.
3. Converting date and numeric fields.
4. Transferring valid records into the final database tables.
5. Committing the completed data load.

## 5. Final Data Loading Results

The following records were successfully loaded and verified:

| Table | Records |
|---|---:|
| CATEGORIES | 10 |
| SUPPLIERS | 30 |
| BRANCHES | 5 |
| MEDICINES | 500 |
| BATCHES | 35,477 |
| PURCHASES | 80,363 |
| SALES | 1,022,346 |
| **TOTAL** | **1,138,731** |

## 6. Database Constraints and Indexes

Database integrity was implemented using primary keys, foreign keys, unique constraints, and check constraints where applicable.

A verification query returned 63 constraints across the seven main tables.

The database index verification returned 17 indexes, supporting efficient data retrieval and query performance.

## 7. Database Views

The following reporting views were implemented:

1. `VW_PHARMACY_INVENTORY` – Provides medicine batch, category, supplier, quantity, and expiry information.
2. `VW_EXPIRY_RISK` – Classifies batches as expired, near expiry, or safe based on expiry dates.
3. `VW_PURCHASE_HISTORY` – Provides purchase records with branch, supplier, and medicine information.
4. `VW_SALES_HISTORY` – Provides sales records with branch and medicine information.

These views support inventory monitoring, procurement review, expiry-risk monitoring, and sales reporting.

## 8. Data Validation and Testing

The following validation activities were performed:

- Verified the total records in all seven main tables.
- Checked required fields for missing values.
- Checked foreign-key relationships for orphan records.
- Verified database constraints.
- Verified database indexes.
- Verified the existence and status of database views.
- Checked database objects for invalid statuses.

The final database object validation returned no invalid objects.

## 9. Conclusion

Phase IV successfully implemented the Oracle database for the Automated Pharmacy Supply Chain and Expiry Risk Monitoring project.

The database contains seven main normalized tables, staging tables for data import, database constraints, indexes, and reporting views. All seven main tables were populated with the expected records, and the validation activities confirmed the integrity and availability of the implemented database objects.

The completed implementation provides the foundation for pharmacy inventory management, batch tracking, expiry-risk monitoring, purchase management, and sales analysis.