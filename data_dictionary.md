# Data Dictionary – Bluestock MF Capstone

## Overview

This document describes the structure, columns, data types, and business meaning of all datasets used in the project.

---

##  1. fact_nav

| Column Name | Data Type | Description                                   |
| ----------- | --------- | --------------------------------------------- |
| scheme_code | TEXT      | Unique identifier for each mutual fund scheme |
| date        | DATE      | NAV recorded date                             |
| nav         | REAL      | Net Asset Value of the fund on given date     |

---

##  2. fact_transactions

| Column Name      | Data Type | Description                                      |
| ---------------- | --------- | ------------------------------------------------ |
| investor_id      | TEXT      | Unique ID of investor                            |
| scheme_code      | TEXT      | Fund identifier                                  |
| date             | DATE      | Transaction date                                 |
| amount           | REAL      | Investment amount in INR                         |
| transaction_type | TEXT      | Type of transaction (SIP / Lumpsum / Redemption) |
| kyc_status       | TEXT      | KYC verification status (Verified / Pending)     |

---

##  3. fact_performance

| Column Name   | Data Type | Description              |
| ------------- | --------- | ------------------------ |
| scheme_code   | TEXT      | Fund identifier          |
| return_1yr    | REAL      | 1-year return (%)        |
| return_3yr    | REAL      | 3-year return (%)        |
| return_5yr    | REAL      | 5-year return (%)        |
| expense_ratio | REAL      | Annual expense ratio (%) |

---

##  4. dim_date (Optional)

| Column Name | Data Type | Description |
| ----------- | --------- | ----------- |
| date        | DATE      | Full date   |
| year        | INTEGER   | Year        |
| month       | INTEGER   | Month       |
| day         | INTEGER   | Day         |

---

## 📌 Notes

* All datasets were cleaned before loading into SQLite database.
* Missing values were handled appropriately.
* Dates were standardized into proper datetime format.
* Invalid and duplicate records were removed.
* Numeric columns were validated and converted properly.

---

##  Data Source

* Raw CSV files provided in `data/raw/`
* Cleaned datasets stored in `data/processed/`
* Database stored as `bluestock_mf.db`

---
