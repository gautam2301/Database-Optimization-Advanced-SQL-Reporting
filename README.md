# Database Optimization & Advanced SQL Reporting

## Business Problem

E-commerce businesses generate large volumes of transactional data containing information about orders, products, revenue, fulfillment status, and customer demand. While this data is valuable, it often remains underutilized without proper analysis and reporting.

The objective of this project was to transform raw Amazon sales data into meaningful business insights through data cleaning, SQL-based reporting, advanced analytical techniques, and interactive data visualization. In addition to business analysis, the project also focused on improving reporting efficiency by implementing database optimization strategies and evaluating query execution plans.

The analysis was designed to address the following business questions:

- Which product categories generate the highest revenue?
- Which geographic regions contribute the most to sales performance?
- Which products and product designs drive the highest sales volume?
- How does revenue vary over time?
- What are the primary order fulfillment outcomes?
- How can database indexing improve reporting query performance?

## Project Overview

This project presents an end-to-end analytical workflow using Python, MySQL, and Power BI. The workflow begins with data quality assessment and cleaning, followed by SQL-based business reporting, advanced analytical querying, database performance optimization, and dashboard development for business visualization.

The project demonstrates both analytical and technical skills by combining:

- Data Cleaning and Validation
- SQL Reporting
- Advanced SQL Analysis
- Business Insight Generation
- Query Performance Optimization
- Dashboard Development
- Data Visualization

## Dataset Information

**Dataset:** Amazon Sales Report

**Original Records:** 128,975

**Final Records Loaded into MySQL:** 128,942

**Analysis Period:** 31 March 2022 to 29 June 2022

The dataset contains transactional information including:

- Order Details
- Product Information
- Revenue Data
- Fulfillment Status
- Shipping Information
- Geographic Information

## Project Workflow

### 1. Data Quality Assessment

The dataset was examined to identify:

- Missing values
- Inconsistent records
- Redundant columns
- Incomplete shipping information
- Data integrity issues

### 2. Data Cleaning & Preparation

Data preprocessing was performed using Python and Pandas.

Key cleaning activities included:

- Missing value handling
- Column standardization
- Removal of redundant fields
- Validation of business rules
- Preparation of a clean analytical dataset

### 3. SQL Reporting

Business reporting queries were developed to analyze:

- Revenue by Category
- Revenue by State
- Product Performance
- Monthly Revenue Trends
- Order Status Distribution

### 4. Advanced SQL Analysis

Advanced SQL concepts implemented in this project include:

- Common Table Expressions (CTEs)
- Window Functions
- RANK()
- DENSE_RANK()
- ROW_NUMBER()
- LAG()
- Running Totals
- Revenue Contribution Analysis

### 5. Database Optimization

Query performance was analyzed using MySQL execution plans.

Optimization techniques included:

- Single-Column Indexing
- Composite Indexing
- Query Execution Plan Analysis
- Table Scan vs Index Lookup Comparison

### 6. Dashboard Development

A Power BI dashboard was developed to visualize the analytical findings and key performance indicators identified during the SQL analysis phase.

The dashboard includes:

- Total Revenue
- Total Orders
- Total Units Sold
- Cancellation Rate
- Revenue by Category
- Revenue by State
- Top Selling Product Designs
- Monthly Revenue Trend
- Order Status Distribution
- Interactive Filtering using Slicers

## Key Findings

The analysis revealed several important business patterns:

### Category Performance

Revenue generation was concentrated among a small number of product categories. The Set category generated the highest revenue, followed by Kurta and Western Dress, indicating that a limited number of product categories contributed the majority of sales revenue.

### Geographic Performance

Maharashtra and Karnataka emerged as the highest revenue-generating states. Revenue distribution was concentrated within a relatively small number of geographic markets, with several southern Indian states consistently ranking among the strongest performers.

### Product Performance

JNE3797 was identified as the highest-selling product design. Multiple JNE-series products appeared among the top-selling designs, indicating strong customer demand for this product family.

### Revenue Trends

Among the complete months available in the dataset, April 2022 generated the highest revenue, followed by May and June. A gradual decline in revenue was observed between April and June.

March 2022 contained only one day of transaction data and was therefore excluded from meaningful month-over-month trend interpretation.

### Order Fulfillment Performance

The majority of orders progressed successfully through the fulfillment process. While cancellations and returns represented the primary operational exceptions, severe fulfillment failures such as damaged shipments and lost-in-transit orders occurred relatively infrequently.

For additional documentation, refer to:

- [Data Quality Assessment](/insights/data_quality_assessment.md)
- [Business Insights](/insights/business_insight.md)
- [Optimization Findings](/insights/optimization_findings.md)

## Technologies Used

### Programming & Analysis

- Python
- Pandas
- Jupyter Notebook

### Database

- MySQL 9.7
- MySQL Workbench

### Visualization

- Power BI

### SQL Concepts

- Joins
- Aggregations
- Common Table Expressions (CTEs)
- Window Functions
- Ranking Functions
- Query Optimization
- Indexing
- Execution Plan Analysis

## Repository Contents

This repository contains:

- Cleaned Amazon sales dataset
- Data cleaning and preprocessing workflow
- Business reporting SQL queries
- Advanced SQL analytical queries
- Database optimization examples
- Power BI dashboard
- Business insights and findings
- Data quality assessment documentation
- Query optimization documentation

The project demonstrates a complete analytical workflow, beginning with raw transactional data and concluding with business reporting, insight generation, dashboard development, and database performance optimization.
