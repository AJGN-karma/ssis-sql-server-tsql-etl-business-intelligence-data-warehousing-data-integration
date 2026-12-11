📌 Project Overview

This repository contains an end-to-end Business Intelligence (BI) and ETL (Extract, Transform, Load) solution developed using SQL Server Integration Services (SSIS) for HealthyYou.
The pipeline extracts data from multiple heterogeneous sources—SQL Server, Microsoft Excel, and Flat Files (.csv / .txt)—applies custom SQL queries and data cleansing rules, and loads the unified dataset into a centralized SQL Server Data Warehouse for reporting and decision-making.

🏗️ ETL Architecture Workflow

Show Code

🛠️ Tools & Technologies Used

• ETL Tool: SQL Server Integration Services (SSIS) / Visual Studio (SSDT)
• Database Engine: Microsoft SQL Server & SQL Server Management Studio (SSMS)
• Query Language: T-SQL (Joins, Aggregations, Filtering, Stored Procedures)
• Data Sources: Relational Tables (SQL Server), Excel Workbooks (.xlsx), Flat Files (.csv, .txt)

✨ Key Features

• Multi-Source Extraction: Connects seamlessly to SQL Server databases, Excel sheets, and delimited flat files using SSIS Connection Managers.
• Custom SQL Data Retrieval: Uses optimized T-SQL queries inside OLE DB Source and Execute SQL Task components to filter and join source records.
• Data Transformation & Standardization: Handles NULL values, converts data types (DT_WSTR, DT_I4, DT_DBDATE), removes duplicates, and enriches records using Lookup and Derived Column transformations.
• Error Handling & Auditing: Routes malformed or rejected records to dedicated error log tables/files using Conditional Split and error outputs.

📂 Repository Structure

Show Code

🚀 How to Run This Project

1. Clone the Repository:bash
git clone https://github.com/YOUR-USERNAME/HealthyYou-SSIS-ETL-Pipeline.git
Use code with caution.
2. Set Up the Database:
	• Open SQL Server Management Studio (SSMS) and run the scripts inside the SQL_Scripts/ folder to create the source and destination tables.
3. Configure Connection Managers:
	• Open the .sln file in Visual Studio (with SQL Server Integration Services extension).
	• Update the SQL Server, Excel, and Flat File Connection Managers to point to your local server and file paths.
4. Execute the Package:
	• Right-click the main .dtsx package and select Execute Package to run the ETL pipeline.
