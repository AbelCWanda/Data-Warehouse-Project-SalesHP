# 📊 Data Warehouse Project (SalesHP)

## Building a Modern Data Warehouse with SQL Server, ETL Processes, Data Modeling & Analytics

## 📖 Project Overview

Welcome to the **Data Warehouse Project (SalesHP)** repository!

This project demonstrates the end-to-end implementation of a modern Data Warehouse solution using SQL Server, covering data ingestion, transformation, modeling, and analytical reporting.

The objective is to transform raw ERP and CRM data into business-ready information that supports reporting, data analysis, and decision-making.

### 🎯 Skills Demonstrated

- 🗄️ SQL Development
- ⚙️ Data Engineering
- 🔄 ETL Development
- 🏗️ Data Warehouse Architecture
- ⭐ Dimensional Modeling
- 📊 Data Analytics
- 📈 Business Intelligence
- 📑 Data Documentation

---

## 🏛️ Data Architecture

This project follows the **Medallion Architecture** approach with **Bronze**, **Silver**, and **Gold** layers.

<p align="center">
    <img src="docs/HighLevelArchitectureDWH_SalesProject.drawio.png" alt="Data Architecture" width="900">
</p>

### 🥉 Bronze Layer

Stores raw data exactly as received from source systems.

**Sources:**
- CRM System
- ERP System
- CSV Files

<p align="center">
    <img src="docs/dataflowbronzelayer.drawio.png" alt="Data Flow Bronze Layer" width="900">
</p>

### 🥈 Silver Layer

Responsible for:

- Data Cleansing
- Standardization
- Validation
- Normalization
- Business Rule Application

### 🥇 Gold Layer

Contains business-ready data structures optimized for:

- Reporting
- Dashboarding
- Ad-Hoc Analysis
- Business Intelligence

---

## 🔄 Data Flow

```text
ERP & CRM Sources
        │
        ▼
Bronze Layer
(Raw Data)
        │
        ▼
Silver Layer
(Cleansed Data)
        │
        ▼
Gold Layer
(Business Data Model)
        │
        ▼
Analytics & Reporting
```

---

## 🛠️ Technologies Used

| Technology | Purpose |
|------------|----------|
| 🗄️ SQL Server | Data Storage |
| 💻 SSMS | Database Management |
| 🔄 T-SQL | Data Transformation |
| 📊 Draw.io | Architecture & Data Modeling |
| 🌐 GitHub | Version Control |
| 📝 Notion | Project Documentation |

---

## 📚 Project Resources

| Resource | Description |
|-----------|-------------|
| 📂 datasets/ | Project datasets (CSV files) |
| 📖 docs/ | Documentation and diagrams |
| 📝 scripts/ | ETL and transformation scripts |
| ✅ tests/ | Data validation tests |

---

## 🔗 Useful Links

### 🗄️ SQL Server

https://www.microsoft.com/en-us/sql-server/sql-server-downloads

### 💻 SQL Server Management Studio (SSMS)

https://learn.microsoft.com/en-us/sql/ssms/download-sql-server-management-studio-ssms

### 🎨 Draw.io

[https://www.drawio.com](https://app.diagrams.net/#G1fdCUBn2C6lQusC2bBWvlnj2KhcoDGKB0#%7B%22pageId%22%3A%22MIp3A1sMSinTxwcJSOSY%22%7D)

### 🌐 GitHub

[https://github.com](https://github.com/AbelCWanda/Data-Warehouse-Project-SalesHP)

### 📝 Notion

[https://www.notion.com](https://app.notion.com/p/Data-Warehouse-Sales-4340a9beb6408062b41cdc3d0918380d?source=copy_link)



### 🎥 Learning Resource

> This project was built by following and extending concepts presented in the YouTube series:
>
> **SQL Data Warehouse from Scratch | Full Hands-On Data Engineering Project**
>
> 👨‍🏫 Author: **Data With Baraa**
>
> 🔗 Watch the playlist:
> https://www.youtube.com/watch?v=9GVqKuTVANE&list=PLNcg_FV9n7qaUWeyUkPfiVtMbKlrfMqA8&index=1
>
> The project implementation has been adapted, documented, and enhanced as part of my personal Data Engineering portfolio.

---

# 🚀 Project Requirements

## 🎯 Objective

Develop a modern Data Warehouse using SQL Server that consolidates sales information from multiple systems into a single analytical platform.

---

## 📋 Specifications

### 📥 Data Sources

Import data from:

- ERP System
- CRM System

Source files are provided in CSV format.

### 🧹 Data Quality

Ensure:

- Missing value handling
- Duplicate removal
- Data consistency
- Data validation

### 🔗 Data Integration

Combine ERP and CRM data into one integrated analytical model.

### 📊 Analytics

Provide insights regarding:

- Customer Behavior
- Product Performance
- Sales Trends
- Revenue Analysis

### 📑 Documentation

Maintain detailed documentation for:

- Data Model
- Naming Conventions
- Data Flow
- ETL Logic

---

## ⭐ Data Model

The Gold Layer follows a dimensional model using a **Star Schema** design.

### Fact Tables

- FactSales

### Dimension Tables

- DimCustomer
- DimProduct
- DimDate
- DimLocation

Benefits:

- Faster analytical queries
- Simplified reporting
- Better scalability
- Improved business understanding

---

## 📂 Repository Structure

```text
data-warehouse-project/
│
├── datasets/
│
├── docs/
│   ├── etl.drawio
│   ├── data_architecture.drawio
│   ├── data_catalog.md
│   ├── data_flow.drawio
│   ├── data_models.drawio
│   └── naming_conventions.md
│
├── scripts/
│   ├── bronze/
│   ├── silver/
│   └── gold/
│
├── tests/
│
├── README.md
├── LICENSE
├── .gitignore
└── requirements.txt
```

---

## 📈 Expected Business Insights

The analytics developed in this project help answer questions such as:

### 👥 Customers

- Who are the top customers?
- Which customers generate the most revenue?
- What are the buying patterns?

### 📦 Products

- Best-selling products
- Underperforming products
- Product profitability

### 💰 Sales

- Monthly sales trends
- Revenue growth
- Seasonal patterns
- Sales performance analysis

---

## ✅ Best Practices Implemented

- Data Quality Validation
- Layered Architecture
- Naming Standards
- Reusable ETL Processes
- Dimensional Modeling
- Documentation-Driven Development
- Source Control with Git

---

## 🛡️ License

This project is licensed under the MIT License.

Feel free to use, modify, and distribute this project with proper attribution.

---

# 👨‍💻 About Me

## Abel Chimbua Wanda

**Telecommunications & Computer Networks Engineer**  
**Data and Analytics Engineer**

Currently building end-to-end Data Warehouse, Analytics, and Business Intelligence solutions focused on transforming raw data into business insights.

---

## 🎓 Microsoft Certifications

### 🏅 Earned Certifications

- 🔹 📊 **Microsoft Certified: Power BI Data Analyst Associate (PL-300)**
- 🔹 ☁️ **Microsoft Certified: Azure Data Fundamentals (DP-900)**
- 🔹 🏗️ **Microsoft Certified: Fabric Analytics Engineer Associate (DP-600)**
- 🔹 ⚙️ **Microsoft Certified: Fabric Data Engineer Associate (DP-700)**

<p align="left">
  🏆 4 Microsoft Certifications Earned
</p>

---

## 💡 Areas of Interest

- 📊 Data Analytics
- ⚙️ Data Engineering
- 🏗️ Data Science
- 📈 Business Intelligence
- 🗄️ Data Modeling
- 🔍 Analytics Engineering
- ☁️ Microsoft Fabric
- 🛢️ SQL Server(SSMS)
- 🛢️ Oracle Database
- 🚀 Modern Data Platforms

---

## 🛠️ Technical Skills

### Data & Analytics
- 📊 Power BI
- 📈 DAX
- 🔄 Power Query
- 🏗️ Data Modeling

### Data Engineering
- ⚙️ ETL / ELT
- 🗄️ SQL Server
- ☁️ Microsoft Fabric
- 🔗 Data Integration

### Programming & Databases
- 🐍 Python
- 🛢️ SQL
- 🏛️ Data Warehousing
- 📂 Database Design
---

## 🤝 Connect With Me

https://www.linkedin.com/in/abel-chimbua-wanda-473922194/

https://github.com/AbelCWanda


---

⭐ If you found this project useful, consider giving it a star!
