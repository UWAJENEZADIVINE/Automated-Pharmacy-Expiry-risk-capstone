# Automated Pharmacy Supply Chain and Expiry Risk Monitoring

## Project Description

This project focuses on improving the pharmacy supply chain process through batch intake, automated expiry risk monitoring, and prescription dispensing.

It describes how medicine shipments are received and inspected, how medicine batches are registered and monitored for expiry risks, and how valid medicines are dispensed to patients.

The main objective is to improve inventory tracking, reduce medicine wastage caused by expired products, and support safe and efficient medicine dispensing.

## Phase I – Business Process Modeling

**Selected Business Process:** Batch Intake, Automated Expiry Risk Monitoring, and Prescription Dispensing.

**Diagramming Tool:** diagrams.net (draw.io)

## Phase II – Data Understanding and Database Design

This phase focuses on examining the pharmacy supply chain dataset, identifying entities and relationships, normalizing the data up to Third Normal Form (3NF), and preparing the logical database design.

**Deliverables:**
- Raw pharmacy dataset in `data/raw/`
- Dataset documentation in `data/dataset_card.md`
- Database normalization in `docs/design/normalization.md`
- Logical Entity Relationship Diagram in `docs/design/erd.png`
- Data dictionary in `docs/design/data_dictionary.md`

## Project Documents

- **Business Process Diagram:** See the project diagram documentation.
- **Business Process Explanation:** See the Phase I project documentation.

## Main Actors

1. **Supplier / Distributor:** Prepares and delivers medicine shipments to the pharmacy.
2. **Pharmacy Inventory Manager:** Receives shipments, checks delivered stock, registers medicine batches, and monitors expiry risks.
3. **Dispensing Pharmacist:** Verifies prescriptions, checks medicine availability and validity, dispenses medicines, and updates stock quantities.

## Key Activities

- Receiving and inspecting medicine shipments.
- Registering medicine batches and recording stock quantities and expiry dates.
- Monitoring medicine batches for expiry risks.
- Generating alerts for batches approaching their expiry dates.
- Identifying and quarantining expired medicines.
- Verifying prescriptions and checking available stock.
- Dispensing valid medicines and updating remaining stock quantities.

## Expected Outcome

The project aims to improve inventory accuracy, reduce losses caused by expired medicines, support timely identification of expiry risks, and ensure that patients receive safe and valid medicines.

## Project Progress

- [x] Phase I – Business Process Modeling
- [x] Phase II – Data Understanding and Database Design