<p align="center">
  <img src="assets/healthyyou-etl-banner.svg" alt="HealthyYou SSIS ETL and Business Intelligence" width="100%">
</p>

<h1 align="center">HealthyYou SSIS ETL &amp; Data Warehouse</h1>

<p align="center">
  An end-to-end Business Intelligence and ETL project concept built with SQL Server Integration Services.
</p>

<p align="center">
  <a href="https://github.com/AJGN-karma/ssis-sql-server-tsql-etl-business-intelligence-data-warehousing-data-integration">View this repository</a>
</p>

## Project overview

HealthyYou brings together data from SQL Server, Microsoft Excel workbooks, and CSV/TXT flat files. The SSIS workflow extracts and standardizes records, applies data cleansing and enrichment, and loads the results into a SQL Server data warehouse for reporting and analysis.

## ETL architecture

```mermaid
flowchart LR
    SQL[(SQL Server)] --> EX[Extract]
    XLS[Excel workbooks] --> EX
    CSV[CSV / TXT files] --> EX
    EX --> TR[Transform & standardize<br/>type conversion · NULL handling<br/>deduplication · lookup]
    TR -->|Valid rows| WH[(SQL Server data warehouse)]
    TR -->|Rejected rows| ERR[(Error logs / files)]
    WH --> BI[Reporting & business intelligence]
```

## Features

- **Multi-source extraction:** SQL Server, Excel, and delimited flat files through SSIS Connection Managers.
- **Custom retrieval:** T-SQL queries in OLE DB Source and Execute SQL Task components for filtering and joins.
- **Data standardization:** NULL handling, type conversion, duplicate removal, and enrichment with Lookup and Derived Column transformations.
- **Error handling and auditing:** Conditional Split and error outputs route malformed or rejected rows to dedicated logs or files.

## Tools and technologies

| Area | Technologies |
| --- | --- |
| ETL | SQL Server Integration Services (SSIS), Visual Studio / SSDT |
| Database | Microsoft SQL Server, SQL Server Management Studio (SSMS) |
| Query language | T-SQL: joins, aggregations, filters, stored procedures |
| Inputs | SQL Server tables, `.xlsx` workbooks, `.csv` / `.txt` files |

## Getting started

### 1. Clone the repository

```bash
git clone https://github.com/AJGN-karma/ssis-sql-server-tsql-etl-business-intelligence-data-warehousing-data-integration.git
cd ssis-sql-server-tsql-etl-business-intelligence-data-warehousing-data-integration
```

### 2. Prepare your environment

Install SQL Server and SSMS, plus Visual Studio with the SQL Server Integration Services Projects extension. Prepare the source files and database objects required by your ETL workflow.

### 3. Configure and run

Open the SSIS solution/package in Visual Studio, update its SQL Server, Excel, and Flat File Connection Managers for your environment, then execute the package. Run the project's SQL setup scripts first if they are present.

> **Repository contents:** At present, this repository contains this README and its banner image. Add the `.sln` / `.dtsx` package, SQL setup scripts, and any sample input files to make the ETL workflow runnable from a fresh clone.

## Repository

[AJGN-karma/ssis-sql-server-tsql-etl-business-intelligence-data-warehousing-data-integration](https://github.com/AJGN-karma/ssis-sql-server-tsql-etl-business-intelligence-data-warehousing-data-integration)
