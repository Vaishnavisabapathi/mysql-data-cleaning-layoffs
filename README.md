# MySQL Data Cleaning Project – Layoffs Dataset

## 📌 Overview
This project demonstrates end-to-end data cleaning using MySQL on a real-world layoffs dataset.
The raw data contained duplicates, inconsistent text values, NULLs, and formatting issues.

## 🛠 Tools Used
- MySQL
- SQL (Window Functions, CTE-style logic)

## 🔧 Data Cleaning Steps
- Created staging tables to preserve raw data
- Removed duplicate records using ROW_NUMBER()
- Standardized company names using TRIM()
- Cleaned and unified industry categories (e.g., Crypto)
- Removed trailing characters from country names
- Handled NULL and blank values
- Ensured safe updates using SQL_SAFE_UPDATES

## ✅ Result
Produced a clean, structured, and analysis-ready dataset suitable for reporting and visualization.

## 🚀 Skills Demonstrated
- SQL data cleaning
- Window functions
- Data standardization
- Real-world dataset handling
