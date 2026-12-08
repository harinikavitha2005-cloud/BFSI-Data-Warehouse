# BFSI Legacy Data Warehouse Project

## 1. Project Overview

The BFSI (Banking, Financial Services, and Insurance) Legacy Data Warehouse project focuses on building a structured data warehouse solution to consolidate, transform, and analyze banking-related data.

The project implements an end-to-end ETL pipeline using Python and MySQL, transforming raw CSV datasets into organized data warehouse layers and analytical data marts.

## 2. Business Objectives

- Consolidate data from multiple BFSI datasets.
- Clean and transform raw source data.
- Build a structured Operational Data Store (ODS).
- Develop Enterprise Data Warehouse (EDW) dimensions and fact tables.
- Create subject-oriented data marts for business analysis.
- Generate reports to support data-driven decision-making.

## 3. Technologies Used

| Technology | Purpose |
|---|---|
| Python | Loading CSV data into staging tables |
| MySQL | Data storage, transformation, and querying |
| SQL | ETL operations, joins, aggregations, and reporting |
| MySQL Workbench | Database development and execution |
| Mermaid | Data warehouse architecture visualization |

## 4. Data Warehouse Architecture

The project follows a layered data warehouse architecture:

1. **Source Layer:** BFSI CSV datasets.
2. **Staging Layer:** Temporary storage of raw source data.
3. **ODS Layer:** Cleaned and standardized operational data.
4. **EDW Layer:** Dimension and fact tables for integrated analysis.
5. **Data Mart Layer:** Business-specific analytical datasets.
6. **Reporting Layer:** SQL-based reports and business insights.

### Data Warehouse ER Diagram

The following diagram illustrates the relationships between the ODS, EDW, and Data Mart layers.

![BFSI Data Warehouse ER Diagram](diagrams/bfsi_architecture.svg)

[View Mermaid Source Code](diagrams/bfsi_er_diagram.mmd)

## 5. ETL Process

### Extract
- Loaded multiple BFSI CSV datasets using Python.
- Used SQLAlchemy to connect Python with MySQL.

### Transform
- Cleaned and standardized source data.
- Handled missing and invalid records.
- Converted data into appropriate SQL data types.
- Applied business rules and transformations.
- Implemented Slowly Changing Dimensions:
  - Customer Dimension – SCD Type 1
  - Branch Dimension – SCD Type 2

### Load
- Loaded transformed data into ODS tables.
- Created EDW dimension and fact tables.
- Populated business-specific data marts.
- Executed SQL reporting queries.

## 6. Data Warehouse Components

### Operational Data Store (ODS)
Contains standardized operational data for:
- Accounts
- Transactions
- Payments
- Credit Cards
- Customers
- Employees
- Branches
- Loans

### Enterprise Data Warehouse (EDW)

**Dimension Tables**
- dim_customers
- dim_branches
- dim_employees
- dim_loans

**Fact Tables**
- fact_loans
- fact_loan_summary

### Data Marts

| Data Mart | Purpose |
|---|---|
| High Value Loans | Analyze high-value loans and risk categories |
| Transactions | Analyze transaction activity and suspicious transactions |
| Branch Summary | Evaluate branch-level performance |
| Payments | Analyze payment types, fees, and converted amounts |
| Credit Cards | Analyze credit card balances and utilization |

## 7. Project Statistics

| Metric | Records |
|---|---:|
| Staging records | 323,202 |
| ODS records | 323,201 |
| EDW Loan Fact records | 10,000 |
| High Value Loan Mart | 2,083 |
| Transaction Mart | 100,000 |
| Branch Summary Mart | 200 |
| Payment Mart | 100,000 |
| Credit Card Mart | 10,000 |
| **Total Data Mart Records** | **212,283** |

Note: One staging account record was rejected because its AccountID was missing.

## 8. Reporting and Analysis

The reporting layer includes SQL queries for:

- High-value loan analysis by risk category.
- Branch-level customer, account, balance, and transaction analysis.
- Transaction analysis based on normal and flagged transactions.
- Payment analysis by payment type and currency.
- Credit card utilization analysis.

## 9. Key Concepts Implemented

- ETL Pipeline
- Data Warehouse Architecture
- Staging and ODS
- Dimension and Fact Modeling
- Slowly Changing Dimensions (SCD Type 1 and Type 2)
- Data Validation and Reconciliation
- SQL Joins and Aggregations
- Data Marts
- Analytical Reporting

## 10. Project Outcome

Successfully developed an end-to-end BFSI data warehouse pipeline that integrates multiple source datasets, organizes data into structured warehouse layers, and produces business-oriented analytical data marts and reports.

The project demonstrates practical implementation of data engineering concepts using Python and MySQL.

---

**Project Domain:** Banking, Financial Services and Insurance (BFSI)  
**Project Type:** End-to-End Data Warehouse / ETL Project  
**Tools:** Python, MySQL, SQLAlchemy, MySQL Workbench
