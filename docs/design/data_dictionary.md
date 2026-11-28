# DATA DICTIONARY

## 1. Introduction

This data dictionary describes the tables, columns, and relationships in the proposed Automated Pharmacy Supply Chain and Expiry Risk Monitoring database.

It explains the meaning of each column and identifies primary keys, foreign keys, required fields, and unique fields.

## 2. CATEGORY

Stores the different categories of medicines.

| Column | Description | Key | Required | Unique |
|---|---|---|---|---|
| category_id | Identifies each medicine category | PK | Yes | Yes |
| category_name | Name of the medicine category | — | Yes | No |

## 3. MEDICINE

Stores information about the medicines available in the pharmacy supply chain.

| Column | Description | Key | Required | Unique |
|---|---|---|---|---|
| medicine_id | Identifies each medicine | PK | Yes | Yes |
| medicine_name | Name of the medicine | — | Yes | No |
| category_id | Category to which the medicine belongs | FK | Yes | No |
| manufacturer | Company that manufactures the medicine | — | Yes | No |
| dosage_form | Form of medicine, such as tablet or capsule | — | Yes | No |
| strength | Strength of the medicine | — | Yes | No |
| base_price | Standard base price of the medicine | — | Yes | No |
| demand_profile | Demand level of the medicine | — | Yes | No |

## 4. SUPPLIER

Stores information about medicine suppliers.

| Column | Description | Key | Required | Unique |
|---|---|---|---|---|
| supplier_id | Identifies each supplier | PK | Yes | Yes |
| supplier_name | Name of the supplier | — | Yes | No |
| city | City where the supplier is located | — | Yes | No |

## 5. BATCH

Stores medicine batch information, including manufacturing and expiry dates.

| Column | Description | Key | Required | Unique |
|---|---|---|---|---|
| batch_id | Identifies each medicine batch | PK | Yes | Yes |
| medicine_id | Medicine belonging to the batch | FK | Yes | No |
| supplier_id | Supplier providing the batch | FK | Yes | No |
| manufacture_date | Date the medicine was manufactured | — | Yes | No |
| expiry_date | Date the medicine expires | — | Yes | No |
| initial_quantity | Original quantity recorded for the batch | — | Yes | No |
| purchase_price | Purchase price recorded for the batch | — | Yes | No |

## 6. BRANCH

Stores information about pharmacy branches.

| Column | Description | Key | Required | Unique |
|---|---|---|---|---|
| branch_id | Identifies each pharmacy branch | PK | Yes | Yes |
| branch_name | Name of the pharmacy branch | — | Yes | No |
| city | City where the branch is located | — | Yes | No |
| area | Area where the branch is located | — | Yes | No |

## 7. PURCHASE

Stores medicine purchase records for each pharmacy branch.

| Column | Description | Key | Required | Unique |
|---|---|---|---|---|
| purchase_id | Identifies each purchase record | PK | Yes | Yes |
| purchase_date | Date the purchase was made | — | Yes | No |
| branch_id | Branch associated with the purchase | FK | Yes | No |
| batch_id | Batch involved in the purchase | FK | Yes | No |
| quantity | Quantity purchased | — | Yes | No |
| unit_purchase_price | Price for one unit purchased | — | Yes | No |
| total_cost | Total cost of the purchase | — | Yes | No |

**Note:** Supplier and medicine information can be obtained through the related batch using batch_id. These fields are therefore not repeated in the proposed PURCHASE table.

## 8. SALES_TRANSACTION

Stores general information about each sales transaction.

| Column | Description | Key | Required | Unique |
|---|---|---|---|---|
| transaction_id | Identifies each sales transaction | PK | Yes | Yes |
| transaction_date | Date of the sales transaction | — | Yes | No |
| branch_id | Branch where the transaction occurred | FK | Yes | No |

## 9. SALE_LINE

Stores individual medicine lines belonging to a sales transaction.

| Column | Description | Key | Required | Unique |
|---|---|---|---|---|
| sale_line_id | Generated identifier for each sales line | PK | Yes | Yes |
| transaction_id | Transaction to which the sales line belongs | FK | Yes | No |
| batch_id | Batch from which the medicine was sold | FK | Yes | No |
| quantity | Number of units sold | — | Yes | No |
| unit_selling_price | Selling price per unit | — | Yes | No |
| discount | Discount applied to the sales line | — | Yes | No |
| total_amount | Total amount for the sales line | — | Yes | No |

**Note:** The original sales.csv file does not contain sale_line_id. This identifier will be generated during database implementation to uniquely identify each sales line.

## 10. Database Relationships

| Parent Table | Child Table | Relationship |
|---|---|---|
| CATEGORY | MEDICINE | One-to-Many (1:N) |
| MEDICINE | BATCH | One-to-Many (1:N) |
| SUPPLIER | BATCH | One-to-Many (1:N) |
| BRANCH | PURCHASE | One-to-Many (1:N) |
| BATCH | PURCHASE | One-to-Many (1:N) |
| BRANCH | SALES_TRANSACTION | One-to-Many (1:N) |
| SALES_TRANSACTION | SALE_LINE | One-to-Many (1:N) |
| BATCH | SALE_LINE | One-to-Many (1:N) |

## 11. Relationship Optionality

- Each medicine belongs to one category. A category can have zero or many medicines.
- Each batch belongs to one medicine and one supplier. A medicine or supplier can have zero or many batches.
- Each purchase belongs to one branch and one batch. A branch or batch can be associated with zero or many purchase records.
- Each sales transaction belongs to one branch. A branch can have zero or many sales transactions.
- Each sales line belongs to one sales transaction and one batch. A transaction can contain one or many sales lines, while a batch can appear in zero or many sales lines.

## 12. Key Definitions

- **PK (Primary Key):** Uniquely identifies each record in a table.
- **FK (Foreign Key):** Connects a table to another table.
- **Required:** Indicates that a field must contain a value.
- **Unique:** Indicates that a value cannot be repeated in that column.

## 13. Implementation Notes

- The original dataset contains no blank fields in the seven reviewed CSV files.
- The sale_line_id will be generated during database implementation.
- Oracle data types and column sizes will be defined during Phase IV.
- Supplier and medicine information in purchase records can be obtained through BATCH because the supplied records were checked and matched.
- Medicine information in sales records can also be obtained through BATCH because the supplied records were checked and matched.

## 14. Conclusion

This data dictionary describes all eight proposed database tables and their relationships. It provides the information needed to understand the database structure and supports the logical ERD and future database implementation.