# DATASET CARD

## 1. Dataset Information

**Project Title:** Automated Pharmacy Supply Chain and Expiry Risk Monitoring

**Dataset Name:** MedStock

**Source:** https://github.com/SujalTiwari1/medstock

**License:** Not specified in the repository.

**Format:** CSV

**Number of Files:** 7

**Total Uncompressed CSV Size:** Approximately 72.7 MB

**Date Collected:** 28 November 2026

**Data Period:** 1 January 2025 – 31 December 2026

**Dataset Type:** Synthetically generated pharmacy supply-chain data.

**One Record Represents:** One medicine, category, supplier, branch, batch, purchase record, or sales line, depending on the file.

## 2. Files and Record Counts

| File | Number of Records |
|---|---:|
| sales.csv | 1,022,346 |
| suppliers.csv | 30 |
| batches.csv | 35,477 |
| branches.csv | 5 |
| categories.csv | 10 |
| medicines.csv | 500 |
| purchases.csv | 80,363 |
| **Total** | **1,138,731** |

## 3. Data Quality Audit

The seven original CSV files were checked for missing values, duplicate records, inconsistent spellings, and invalid numeric values.

| Data Quality Check | Result |
|---|---:|
| Missing expiry dates in batches.csv | 0 |
| Duplicate batch IDs | 0 |
| Duplicate purchase IDs | 0 |
| Exact duplicate rows across all seven files | 0 |
| Blank fields across all seven files | 0 |
| Invalid values in checked numeric columns | 0 |
| Supplier names with case or spacing variations | 0 detected |
| Branch area names with case or spacing variations | 0 detected |

### Audit Explanation

- No missing expiry dates were found in batches.csv.
- No duplicate batch IDs or purchase IDs were found.
- No exact duplicate records were found in the seven CSV files.
- No blank fields were found.
- All checked numeric fields contained values that could be converted into numbers.
- Supplier names and branch area names did not show differences caused by capitalization or extra spaces.

**Important:** Repeated transaction IDs in sales.csv are expected because one transaction can contain multiple medicine lines. Repeated batch IDs in purchases.csv and sales.csv are also expected because one batch can appear in multiple purchase or sales records. These are repeated references, not duplicate records.

The spelling check covers capitalization and spacing variations; it does not establish that every name is free from all possible spelling errors.

## 4. Privacy and Anonymization

The supplied dataset was checked for personal names, phone numbers, and personal identification numbers. No such personal information was observed in the reviewed CSV files.

## 5. Dataset Limitations

The MedStock dataset is synthetically generated. It is useful for database design, normalization, and pharmacy supply-chain analysis, but it may not represent every situation found in a real pharmacy.

The repository does not specify a license. The original downloaded CSV files are preserved unchanged in the data/raw/ folder.

## 6. Conclusion

The MedStock dataset contains seven CSV files with 1,138,731 records. It provides information about medicines, categories, suppliers, branches, batches, purchases, and sales. The data will be used to design a normalized relational database for the pharmacy supply-chain project.