# World Layoffs: SQL Data Cleaning and EDA

Cleaning a raw company layoffs dataset in MySQL so it can be analysed reliably.

**Tools:** MySQL 8, MySQL Workbench

# Data source
The dataset is uploaded in this repository

# Cleaning steps
Problem - Fix 

Risk of damaging raw data - so worked on staging dummy copies
Duplicate rows -`ROW_NUMBER()` across all columns windowfunction
Extra spaces in company names -`TRIM()` 
Several spellings of Crypto and United States -Standardised to one value 
Date  Converted to-`DATE` 
Missing industry - filled from the same company and location 
Rows with total and percentage_layoff figures - Removed 


# Files
- `sql/01_data_cleaning.sql`: cleaning script
- `sql/02_eda.sql`: analysis (in progress)

# How to run
1. Create a schema in MySQL and import the CSV as a table named `layoffs`. Keep `date` and `percentage_laid_off` as text.
2. Run `sql/01_data_cleaning.sql`.

# Key findings
_To be added after EDA._
