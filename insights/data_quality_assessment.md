# Data Quality Assessment

## Dataset Overview

The original dataset contained 128,975 records representing Amazon sales transactions. Following data cleaning and validation, 128,942 records were loaded into MySQL for analysis.

## Data Quality Assessment

Initial exploration revealed several data quality issues, including missing values, inconsistent records, and redundant fields. Missing values were primarily concentrated in the Courier Status, Currency, Amount, Promotion IDs, and Fulfilled By columns.

A review of the data showed that most missing Courier Status, Currency, and Amount values were associated with cancelled orders. Based on the observed business logic, missing Courier Status values for cancelled orders were standardized, and missing Amount values for cancelled transactions were replaced with 0 to ensure consistency during analysis.

The dataset also contained a redundant column (`Unnamed: 22`) that provided no analytical value and was therefore removed. Column names were standardized to snake_case naming conventions to improve readability and maintain consistency across SQL queries and Python scripts.

During the assessment process, 33 records were identified with missing shipping address information, including city, state, postal code, and country details. These records were removed from the final analytical dataset due to insufficient location information.

## Data Limitations

A total of 229 non-cancelled orders contained missing Amount values. These records could not be reliably imputed without introducing assumptions into the analysis. During MySQL import, blank numeric values generated warnings and were automatically converted to 0, which was documented as a known data quality limitation.

The dataset covers the period from 31 March 2022 to 29 June 2022. However, March 2022 contains only a single day of transaction data (31 March 2022). As a result, March was excluded from meaningful month-over-month trend interpretation and comparative revenue analysis.
