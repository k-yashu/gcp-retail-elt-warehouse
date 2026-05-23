# GCP Retail ELT Data Warehouse Project

## Overview

This project is an end-to-end ELT Data Warehouse pipeline built on Google Cloud Platform (GCP) for retail sales analytics.

The project uses raw retail sales CSV data, stores it in Google Cloud Storage, loads it into BigQuery, performs SQL-based ELT transformations, and creates analytical dashboards using Looker Studio.

The main objective of the project is to simulate a real-world enterprise data engineering workflow for sales reporting, customer analytics, and business intelligence.

---

# Project Architecture

CSV Retail Data  
↓  
Google Cloud Storage  
↓  
BigQuery Raw Table  
↓  
SQL ELT Transformations  
↓  
Fact & Dimension Tables  
↓  
Partitioning & Clustering  
↓  
Looker Studio Dashboard

---

# Workflow

## Step 1 — Data Ingestion

Retail sales CSV data is uploaded into Google Cloud Storage.

---

## Step 2 — Raw Data Loading

The raw data is loaded into BigQuery as:
- online_retail_raw

---

## Step 3 — ELT Transformations

SQL transformations are performed inside BigQuery to:
- clean invalid records
- remove null values
- calculate revenue
- format dates

---

## Step 4 — Warehouse Modeling

A Star Schema warehouse model is created using:

### Fact Table
- fact_sales

### Dimension Tables
- dim_customer
- dim_product
- dim_date

---

# Features Implemented

- ELT Pipeline
- Star Schema Modeling
- Partitioning
- Clustering
- Incremental Loading
- Audit Logging
- Dashboard Reporting

---

# Dashboard KPIs

The Looker Studio dashboard includes:
- Total Revenue
- Top Selling Products
- Revenue by Country
- Monthly Sales Trends

---

# Technologies Used

- Google Cloud Platform (GCP)
- Google Cloud Storage
- BigQuery
- SQL
- Looker Studio
- GitHub

---

# Business Use Cases

- Sales Reporting
- Customer Analytics
- Product Performance Analysis
- Revenue Tracking
- Executive Dashboard Reporting

---

# Conclusion

This project demonstrates a cloud-based ELT Data Warehouse pipeline using BigQuery and Looker Studio and showcases practical implementation of data warehousing, SQL transformations, optimization techniques, and dashboard reporting.